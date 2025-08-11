
//
//  CircuitBreakerConfig.swift
//  KKCircuitBreaker
//
//  Created by Khushnidjon Keldiboev on 11/08/25.
//


import Foundation

public struct CircuitBreakerConfig {
    public let failureThreshold: Int
    public let recoveryTimeout: TimeInterval
    public let successThreshold: Int

    public init(
        failureThreshold: Int = 5,
        recoveryTimeout: TimeInterval = 30.0,
        successThreshold: Int = 2
    ) {
        self.failureThreshold = failureThreshold
        self.recoveryTimeout = recoveryTimeout
        self.successThreshold = successThreshold
    }
}
