import SwiftUI
import AVFoundation
import PhotosUI


/* AI is used to detect errors and help in improving the structure of the code. It helps in analyzing the behavior of the app and suggests improvements that can make the app work better. */


struct QRScannerWithPhotosView: View {
    @Binding var isPresented: Bool
    @StateObject private var permissionManager = PermissionManager()
    @State private var selectedImage: PhotosPickerItem?
    @State private var scannedValue: String?
    @State private var showingAlert = false
    @State private var isURL = false
    @State private var showingError = false
    @State private var errorMessage = ""
    
    var body: some View {
        NavigationView {
            if permissionManager.cameraPermission == .authorized {
                ZStack {
                    QRCodeScannerRepresentable(
                        scannedValue: $scannedValue,
                        isURL: $isURL
                    )
                    
                    VStack {
                        HStack {
                            Button(action: {
                                isPresented = false
                            }) {
                                Image(systemName: "xmark")
                                    .font(.title2)
                                    .foregroundColor(.white)
                                    .padding()
                                    .background(Color.black.opacity(0.5))
                                    .clipShape(Circle())
                            }
                            Spacer()
                        }
                        .padding(.horizontal)
                        .padding(.top, 8)
                        Spacer()
                        HStack {
                            Spacer()
                            if permissionManager.photoPermission == .authorized {
                                PhotosPicker(selection: $selectedImage,
                                          matching: .images,
                                          photoLibrary: .shared()) {
                                    VStack(spacing: 4) {
                                        Image(systemName: "photo.fill")
                                            .font(.title2)
                                            .foregroundColor(.white)
                                        
                                        Text("Gallery")
                                            .font(.caption)
                                            .foregroundColor(.white)
                                    }
                                    .padding(12)
                                    .background(Color.black.opacity(0.6))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                                .onChange(of: selectedImage) { newItem in
                                    Task {
                                        await processSelectedImage(newItem)
                                    }
                                }
                            } else {
                                Button(action: {
                                    Task {
                                        _ = await permissionManager.requestPhotoPermission()
                                    }
                                }) {
                                    VStack(spacing: 4) {
                                        Image(systemName: "photo.fill")
                                            .font(.title2)
                                            .foregroundColor(.white)
                                        
                                        Text("Gallery")
                                            .font(.caption)
                                            .foregroundColor(.white)
                                    }
                                    .padding(12)
                                    .background(Color.black.opacity(0.6))
                                    .clipShape(RoundedRectangle(cornerRadius: 12))
                                }
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 20)
                    }
                    
                    RoundedRectangle(cornerRadius: 12)
                        .strokeBorder(Color.white, lineWidth: 2)
                        .frame(width: 250, height: 250)
                        .background(Color.black.opacity(0.15))
                        .overlay(
                            Image(systemName: "qrcode.viewfinder")
                                .font(.system(size: 50))
                                .foregroundColor(Color.white.opacity(0.8))
                        )
                }
                .edgesIgnoringSafeArea(.all)
                .navigationBarHidden(true)
            } else {
                VStack(spacing: 20) {
                    Image(systemName: "camera.fill")
                        .font(.largeTitle)
                    Text("Camera Access Required")
                        .font(.title2)
                    Text("We need camera access to scan QR codes.")
                        .multilineTextAlignment(.center)
                    Button("Allow Camera Access") {
                        Task {
                            if await permissionManager.requestCameraPermission() {
                                _ = await permissionManager.requestPhotoPermission()
                            }
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                .padding()
            }
        }
        .onChange(of: scannedValue) { newValue in
            if newValue != nil {
                showingAlert = true
            }
        }
        .alert("Error", isPresented: $showingError) {
            Button("OK", role: .cancel) { }
        } message: {
            Text(errorMessage)
        }
        .alert(isPresented: $showingAlert) {
            createAlert()
        }
        .onAppear {
            permissionManager.checkPermissions()
            Task {
                let cameraGranted = await permissionManager.requestCameraPermission()
                if cameraGranted {
                    _ = await permissionManager.requestPhotoPermission()
                }
            }
        }
    }
    private func createAlert() -> Alert {
        if isURL {
            guard let urlString = scannedValue,
                  let url = URL(string: urlString),
                  UIApplication.shared.canOpenURL(url) else {
                return Alert(
                    title: Text("Invalid Link"),
                    message: Text("The scanned QR code contains an invalid URL."),
                    dismissButton: .default(Text("OK")) {
                        isPresented = false
                    }
                )
            }
            return Alert(
                title: Text("Open Link?"),
                message: Text(url.absoluteString),
                primaryButton: .default(Text("Open")) {
                    UIApplication.shared.open(url)
                    isPresented = false
                },
                secondaryButton: .cancel(Text("Cancel")) {
                    isPresented = false
                }
            )
        } else {
            return Alert(
                title: Text("Text Found"),
                message: Text(scannedValue ?? ""),
                primaryButton: .default(Text("Copy Text")) {
                    if let text = scannedValue {
                        UIPasteboard.general.string = text
                    }
                    isPresented = false
                },
                secondaryButton: .cancel(Text("Cancel")) {
                    isPresented = false
                }
            )
        }
    }
    private func processSelectedImage(_ item: PhotosPickerItem?) async {
        do {
            guard let data = try await item?.loadTransferable(type: Data.self),
                  let uiImage = UIImage(data: data) else {
                throw NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Failed to load image"])
            }
            await scanQRCode(from: uiImage)
        } catch {
            await MainActor.run {
                errorMessage = error.localizedDescription
                showingError = true
            }
        }
    }
    private func scanQRCode(from image: UIImage) async {
        guard let detector = CIDetector(ofType: CIDetectorTypeQRCode,
                                      context: nil,
                                      options: [CIDetectorAccuracy: CIDetectorAccuracyHigh]),
              let ciImage = CIImage(image: image) else {
            await MainActor.run {
                errorMessage = "Failed to initialize QR code detector"
                showingError = true
            }
            return
        }
        let features = detector.features(in: ciImage)
        await MainActor.run {
            if let qrFeature = features.first as? CIQRCodeFeature,
               let value = qrFeature.messageString {
                isURL = value.lowercased().hasPrefix("http://") || value.lowercased().hasPrefix("https://")
                scannedValue = value
            } else {
                errorMessage = "No QR code found in the image"
                showingError = true
            }
        }
    }
}
