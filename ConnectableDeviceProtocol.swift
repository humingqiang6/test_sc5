import Foundation

/// Protocolo que define las capacidades de un dispositivo conectable
protocol ConnectableDevice {
    /// Indica si el dispositivo está actualmente conectado
    var isConnected: Bool { get }
    
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Dirección o identificador único del dispositivo
    var identifier: String { get }
    
    /// Intenta conectar al dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo es accesible
    /// - Returns: `true` si el dispositivo responde, `false` en caso contrario
    func ping() -> Bool
}

// Ejemplo de implementación
class BluetoothDevice: ConnectableDevice {
    let identifier: String
    let name: String
    var isConnected: Bool = false
    
    init(name: String, identifier: String) {
        self.name = name
        self.identifier = identifier
    }
    
    func connect() -> Bool {
        // Lógica de conexión simulada
        print("Conectando a \(name) (\(identifier))...")
        isConnected = true
        return true
    }
    
    func disconnect() -> Bool {
        // Lógica de desconexión simulada
        print("Desconectando de \(name) (\(identifier))...")
        isConnected = false
        return true
    }
    
    func ping() -> Bool {
        // Lógica de verificación simulada
        return isConnected
    }
}