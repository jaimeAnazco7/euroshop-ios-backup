import OSLog

public protocol LoggerProtocol: Sendable {
    func debug(_ message: String)
    func info(_ message: String)
    func error(_ message: String)
}

public final class OSLogger: LoggerProtocol {
    private let logger: Logger

    public init(subsystem: String, category: String) {
        logger = Logger(subsystem: subsystem, category: category)
    }

    public func debug(_ message: String) {
        logger.debug("\(message)")
    }

    public func info(_ message: String) {
        logger.info("\(message)")
    }

    public func error(_ message: String) {
        logger.error("\(message)")
    }
}
