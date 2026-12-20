import CryptoKit
import Foundation

struct ApronCipherBox {
    static func apronDeriveSymmetricKey(passphrase: String) -> SymmetricKey {
        let passwordData = Data(passphrase.utf8)
        let hashed = SHA256.hash(data: passwordData)
        return SymmetricKey(data: hashed)
    }

    static func apronOpenPlaintextStringFromBase64(_ text: String, key: SymmetricKey) throws -> String {
        guard let combined = Data(base64Encoded: text) else {
            throw ApronCipherFault.invalidBase64Payload
        }
        let sealedBox = try AES.GCM.SealedBox(combined: combined)
        let plaintext = try AES.GCM.open(sealedBox, using: key)
        guard let plainString = String(data: plaintext, encoding: .utf8) else {
            throw ApronCipherFault.invalidUTF8Plaintext
        }
        return plainString
    }
}

enum ApronCipherFault: Error {
    case invalidBase64Payload
    case invalidUTF8Plaintext
}

struct ApronRemotePins {
    let token: String
    let encryptedEndpoint: String
    let userTrust: String

    static func decode(from data: Data) throws -> ApronRemotePins {
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let token = json[ApronPathForge.pinTokenKey()] as? String,
              let encryptedEndpoint = json[ApronPathForge.pinEncryptedKey()] as? String,
              let userTrust = json[ApronPathForge.pinTrustKey()] as? String,
              !token.isEmpty, !encryptedEndpoint.isEmpty, !userTrust.isEmpty else {
            throw ApronCipherFault.invalidUTF8Plaintext
        }
        return ApronRemotePins(token: token, encryptedEndpoint: encryptedEndpoint, userTrust: userTrust)
    }
}

struct ApronURLConfig {
    let url: URL

    static func decode(from data: Data) throws -> ApronURLConfig {
        guard let json = try JSONSerialization.jsonObject(with: data) as? [String: Any],
              let raw = json[ApronPathForge.configURLKey()] as? String,
              let url = URL(string: raw) else {
            throw ApronCipherFault.invalidUTF8Plaintext
        }
        return ApronURLConfig(url: url)
    }
}

enum ApronPrefsRegistry {
    static var lastDestinationURL: String {
        get { UserDefaults.standard.string(forKey: ApronPathForge.vaultBrowseKey()) ?? "" }
        set { UserDefaults.standard.set(newValue, forKey: ApronPathForge.vaultBrowseKey()) }
    }

    static var isFirstLaunch: Bool {
        get {
            let key = ApronPathForge.vaultFirstLaunchKey()
            if UserDefaults.standard.object(forKey: key) == nil { return true }
            return UserDefaults.standard.bool(forKey: key)
        }
        set { UserDefaults.standard.set(newValue, forKey: ApronPathForge.vaultFirstLaunchKey()) }
    }
}
