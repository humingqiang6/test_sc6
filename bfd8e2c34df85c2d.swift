import Foundation

/// Protocolo que define los requisitos básicos para dispositivos conectables.
protocol ConnectableDevice: AnyObject {
    
    /// Identificador único del dispositivo.
    var deviceID: String { get }
    
    /// Nombre amigable del dispositivo.
    var name: String { get set }
    
    /// Indica si el dispositivo está actualmente conectado.
    var isConnected: Bool { get }
    
    /// Calidad de la señal (0.0 a 1.0).
    var signalStrength: Double { get }
    
    /// Estado de la batería (0.0 a 1.0, o nil si no aplica).
    var batteryLevel: Double? { get }
    
    /// Conecta el dispositivo.
    /// - Parameter timeout: Tiempo máximo de espera en segundos.
    /// - Returns: `true` si la conexión fue exitosa.
    func connect(timeout: TimeInterval) async throws -> Bool
    
    /// Desconecta el dispositivo.
    func disconnect() async
    
    /// Envía datos al dispositivo.
    /// - Parameter data: Los datos a enviar.
    func send(_ data: Data) async throws
    
    /// Recibe datos del dispositivo.
    /// - Returns: Los datos recibidos.
    func receive() async throws -> Data
    
    /// Ejecuta un diagnóstico del dispositivo.
    /// - Returns: Un diccionario con los resultados del diagnóstico.
    func runDiagnostics() async -> [String: Any]
}

/// Extensión con implementaciones por defecto opcionales.
extension ConnectableDevice {
    
    var signalStrength: Double {
        return isConnected ? 1.0 : 0.0
    }
    
    var batteryLevel: Double? {
        return nil
    }
    
    func runDiagnostics() async -> [String: Any] {
        return [
            "deviceID": deviceID,
            "name": name,
            "isConnected": isConnected,
            "timestamp": Date().timeIntervalSince1970
        ]
    }
}
