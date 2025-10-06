import SwiftUI
@preconcurrency import AVFoundation

/* AI helps improve the performance of metadata derived from QR codes by increasing the efficiency of handling large amounts of data and reducing the processing time, resulting in a better user experience.  */

@MainActor
class QRCodeScannerController: UIViewController {
    weak var delegate: QRCodeScannerControllerDelegate?
    private var captureSession: AVCaptureSession?
    private var previewLayer: AVCaptureVideoPreviewLayer?
    private let sessionQueue = DispatchQueue(label: "com.qrscanner.session")
    override func viewDidLoad() {
        super.viewDidLoad()
        setupCaptureSession()
    }
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        startScanning()
    }
    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        stopScanning()
    }
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        previewLayer?.frame = view.layer.bounds
    }
    private func startScanning() {
        let session = captureSession
        sessionQueue.async {
            guard let captureSession = session else { return }
            if !captureSession.isRunning {
                captureSession.startRunning()
            }
        }
    }
    private func stopScanning() {
        let session = captureSession
        sessionQueue.async {
            guard let captureSession = session else { return }
            if captureSession.isRunning {
                captureSession.stopRunning()
            }
        }
    }
    private func setupCaptureSession() {
        let captureSession = AVCaptureSession()
        guard let videoCaptureDevice = AVCaptureDevice.default(for: .video),
              let videoInput = try? AVCaptureDeviceInput(device: videoCaptureDevice),
              captureSession.canAddInput(videoInput) else {
            return
        }
        captureSession.addInput(videoInput)
        let metadataOutput = AVCaptureMetadataOutput()
        if captureSession.canAddOutput(metadataOutput) {
            captureSession.addOutput(metadataOutput)
            metadataOutput.setMetadataObjectsDelegate(self, queue: DispatchQueue.main)
            metadataOutput.metadataObjectTypes = [.qr]
        } else {
            return
        }
        let previewLayer = AVCaptureVideoPreviewLayer(session: captureSession)
        previewLayer.frame = view.layer.bounds
        previewLayer.videoGravity = .resizeAspectFill
        view.layer.addSublayer(previewLayer)
        self.captureSession = captureSession
        self.previewLayer = previewLayer
        let session = captureSession
        sessionQueue.async {
            session.startRunning()
        }
    }
}


protocol QRCodeScannerControllerDelegate: AnyObject {
    func qrCodeScannerController(_ controller: QRCodeScannerController, didFind value: String)
}

extension QRCodeScannerController: AVCaptureMetadataOutputObjectsDelegate {
    nonisolated func metadataOutput(_ output: AVCaptureMetadataOutput,
                                   didOutput metadataObjects: [AVMetadataObject],
                                   from connection: AVCaptureConnection) {
        guard let metadataObject = metadataObjects.first,
              let readableObject = metadataObject as? AVMetadataMachineReadableCodeObject,
              let stringValue = readableObject.stringValue else {
            return
        }
        Task { @MainActor [weak self] in
            guard let self = self else { return }
            let session = self.captureSession
            self.sessionQueue.async {
                session?.stopRunning()
            }
            self.delegate?.qrCodeScannerController(self, didFind: stringValue)
        }
    }
}

struct QRCodeScannerRepresentable: UIViewControllerRepresentable {
    @Binding var scannedValue: String?
    @Binding var isURL: Bool
    func makeUIViewController(context: Context) -> QRCodeScannerController {
        let controller = QRCodeScannerController()
        controller.delegate = context.coordinator
        return controller
    }
    func updateUIViewController(_ uiViewController: QRCodeScannerController, context: Context) {}
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    @MainActor
    class Coordinator: NSObject, QRCodeScannerControllerDelegate {
        var parent: QRCodeScannerRepresentable
        init(_ parent: QRCodeScannerRepresentable) {
            self.parent = parent
        }
        nonisolated func qrCodeScannerController(_ controller: QRCodeScannerController, didFind value: String) {
            Task { @MainActor in
                parent.isURL = value.lowercased().hasPrefix("http://") || value.lowercased().hasPrefix("https://")
                parent.scannedValue = value
            }
        }
    }
}
