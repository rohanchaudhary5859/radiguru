import Foundation

public final class SocketManager {
    public static let shared = SocketManager()
    private var webSocketTask: URLSessionWebSocketTask?

    private init() {}

    public func connect(to url: URL) {
        disconnect()
        let request = URLRequest(url: url)
        webSocketTask = URLSession.shared.webSocketTask(with: request)
        webSocketTask?.resume()
        listen()
    }

    private func listen() {
        webSocketTask?.receive { [weak self] result in
            switch result {
            case .failure(let err):
                print("WebSocket receive error: \(err)")
            case .success(let message):
                switch message {
                case .string(let str):
                    print("WS msg: \(str)")
                case .data(let d):
                    print("WS data: \(d.count) bytes")
                @unknown default:
                    break
                }
                // continue listening
                self?.listen()
            }
        }
    }

    public func send(text: String) {
        webSocketTask?.send(.string(text)) { error in
            if let e = error { print("WS send error: \(e)") }
        }
    }

    public func disconnect() {
        webSocketTask?.cancel(with: .goingAway, reason: nil)
        webSocketTask = nil
    }
}
