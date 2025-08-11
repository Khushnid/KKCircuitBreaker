import Foundation

public final class CircuitBreaker {
    private let config: CircuitBreakerConfig
    private let lock = NSLock()
    
    private var state: CircuitBreakerState = .closed
    private var failureCount: Int = 0
    private var successCount: Int = 0
    private var lastFailureTime: Date?
    
    public init(config: CircuitBreakerConfig = CircuitBreakerConfig()) {
        self.config = config
    }
    
    public func shouldAllowRequest() -> Bool {
        lock.lock()
        defer { lock.unlock() }
        
        if state == .open,
           let lastFailure = lastFailureTime,
           Date().timeIntervalSince(lastFailure) >= config.recoveryTimeout {
            state = .halfOpen
            successCount = 0
        }
        return state != .open
    }
    
    public func recordSuccess() {
        lock.lock()
        defer { lock.unlock() }
        
        switch state {
        case .halfOpen:
            successCount += 1
            if successCount >= config.successThreshold {
                state = .closed
                failureCount = 0
            }
        case .closed:
            failureCount = 0
        case .open:
            break
        }
    }
    
    public func recordFailure() {
        lock.lock()
        defer { lock.unlock() }
        
        failureCount += 1
        lastFailureTime = Date()
        
        if failureCount >= config.failureThreshold {
            state = .open
        }
    }
    
    public var currentState: CircuitBreakerState {
        lock.lock()
        defer { lock.unlock() }
        return state
    }
}

