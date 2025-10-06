import SwiftUI
import CryptoKit

struct RecipeStepView: View {
    @Binding var step: RecipeStep
    let onDelete: () -> Void
    
    var body: some View {
        HStack {
            Image(systemName: step.tool.icon)
            Picker("Operation", selection: $step.tool) {
                ForEach(BakeCrypto.allCases) { tool in
                    Text(tool.rawValue).tag(tool)
                }
            }
            if step.tool == .caesar {
                Stepper("Shift: \(step.settings.caesarShift)",
                        value: $step.settings.caesarShift,
                        in: 0...25)
            }
            if step.tool == .xor {
                TextField("XOR Key", text: $step.settings.xorKey)
                    .textFieldStyle(.roundedBorder)
                    .frame(width: 100)
            }
            Button(action: onDelete) {
                Image(systemName: "xmark.circle.fill")
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(10)
    }
}

func bakeCrypto(tool: BakeCrypto, input: String, settings: RecipeSettings) -> String {
    switch tool {
    case .encodeBinary:
        return input.utf8.map { String($0, radix: 2).padding(toLength: 8, withPad: "0", startingAt: 0) }.joined(separator: " ")
    case .decodeBinary:
        return convertBinaryToText(input)
    case .encodeHex:
        return input.utf8.map { String(format: "%02X", $0) }.joined(separator: " ")
    case .decodeHex:
        return convertHexToText(input)
    case .encodeBase64:
        guard let data = input.data(using: .utf8) else { return "Invalid input" }
        return data.base64EncodedString()
    case .decodeBase64:
        guard let data = Data(base64Encoded: input) else { return "Invalid Base64" }
        return String(data: data, encoding: .utf8) ?? "Decoding failed"
    case .md5:
        guard let data = input.data(using: .utf8) else { return "Invalid input" }
        let digest = Insecure.MD5.hash(data: data)
        return digest.map { String(format: "%02hhx", $0) }.joined()
    case .sha256:
        guard let data = input.data(using: .utf8) else { return "Invalid input" }
        let digest = SHA256.hash(data: data)
        return digest.map { String(format: "%02hhx", $0) }.joined()
    case .ascii:
        return input.unicodeScalars.map { String($0.value) }.joined(separator: " ")
    case .xor:
        return performXOR(input, key: settings.xorKey)
    case .reverse:
        return String(input.reversed())
    case .caesar:
        return applyCaesarCipher(to: input, shift: settings.caesarShift)
    }
}
private func convertBinaryToText(_ binary: String) -> String {
    let components = binary.split(separator: " ")
    var result = ""
    for component in components {
        if let decimal = Int(component, radix: 2),
           let scalar = UnicodeScalar(decimal) {
            result.append(Character(scalar))
        } else {
            return "Invalid binary"
        }
    }
    return result
}
private func convertHexToText(_ hex: String) -> String {
    let components = hex.split(separator: " ")
    var result = ""
    for component in components {
        if let decimal = Int(component, radix: 16),
           let scalar = Unicode.Scalar.init(decimal) {
            result.append(Character(scalar))
        } else {
            return "Invalid hex"
        }
    }
    return result
}
private func performXOR(_ input: String, key: String) -> String {
    guard !key.isEmpty else { return "XOR key required" }
    let inputBytes = Array(input.utf8)
    let keyBytes = Array(key.utf8)
    var result = ""
    for (index, byte) in inputBytes.enumerated() {
        let keyByte = keyBytes[index % keyBytes.count]
        let xored = byte ^ keyByte
        if let scalar = UnicodeScalar(UInt32(xored)) {
            result.append(Character(scalar))
        } else {
            return "Invalid XOR result"
        }
    }
    return result
}
private func applyCaesarCipher(to text: String, shift: Int) -> String {
    let lowercase = Array("abcdefghijklmnopqrstuvwxyz")
    let uppercase = Array("ABCDEFGHIJKLMNOPQRSTUVWXYZ")
    return String(text.map { char in
        if let index = lowercase.firstIndex(of: char) {
            let shifted = (index + shift) % 26
            return lowercase[shifted]
        } else if let index = uppercase.firstIndex(of: char) {
            let shifted = (index + shift) % 26
            return uppercase[shifted]
        }
        return char
    })
}

enum BakeCrypto: String, CaseIterable, Identifiable{
    case decodeBinary = "Decode Binary"
    case encodeBinary = "Encode Binary"
    case decodeHex = "Decode Hex"
    case encodeHex = "Encode Hex"
    case encodeBase64 = "Encode Base64"
    case decodeBase64 = "Decode Base64"
    case md5 = "MD5 Hash"
    case sha256 = "SHA256 Hash"
    case ascii = "ASCII Values"
    case xor = "XOR Cipher"
    case reverse = "Reverse Text"
    case caesar = "Caesar Cipher"
    
    var id: String { rawValue }
    var icon: String{
        switch self {
        case .decodeBinary, .encodeBinary: return "binary"
        case .decodeHex, .encodeHex: return "number.square"
        case .encodeBase64, .decodeBase64: return "doc.plaintext"
        case .md5, .sha256: return "lock.shield"
        case .ascii: return "textformat"
        case .xor: return "function"
        case .reverse: return "arrow.left.arrow.right"
        case .caesar: return "shield"
        }
    }
}

