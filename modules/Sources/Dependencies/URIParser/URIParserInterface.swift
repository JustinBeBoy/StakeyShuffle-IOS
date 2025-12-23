//
//  URIParserClient.swift
//  Zashi
//
//  Created by Lukáš Korba on 17.05.2022.
//

import Foundation
import ComposableArchitecture
import ZcashLightClientKit
import Models
// DISABLED: zcash-swift-payment-uri conflicts with BigDecimal 3.0.2
// import ZcashPaymentURI

// MARK: - Stub types for ZcashPaymentURI (disabled dependency)

/// Stub for ZcashPaymentURI address wrapper
public struct StubZcashAddress: Equatable {
    public let value: String

    public init(_ value: String) {
        self.value = value
    }
}

/// Stub for MemoBytes from ZcashPaymentURI
public struct MemoBytes: Equatable {
    public let memoData: Data

    public init(utf8String: String) throws {
        self.memoData = utf8String.data(using: .utf8) ?? Data()
    }
}

/// Stub for Amount from ZcashPaymentURI
public struct Amount: Equatable {
    public let value: Double

    public init(value: Double) throws {
        self.value = value
    }

    public func toString() -> String {
        return String(value)
    }
}

/// Stub for RecipientAddress from ZcashPaymentURI
public struct RecipientAddress: Equatable {
    public let value: String

    public init?(value: String, context: ParserContext) {
        self.value = value
    }
}

/// Stub for Payment from ZcashPaymentURI
public struct Payment: Equatable {
    public let recipientAddress: RecipientAddress
    public let amount: Amount?
    public let memo: MemoBytes?
    public let label: String?
    public let message: String?
    public let otherParams: [String: String]?

    public init(
        recipientAddress: RecipientAddress,
        amount: Amount? = nil,
        memo: MemoBytes? = nil,
        label: String? = nil,
        message: String? = nil,
        otherParams: [String: String]? = nil
    ) throws {
        self.recipientAddress = recipientAddress
        self.amount = amount
        self.memo = memo
        self.label = label
        self.message = message
        self.otherParams = otherParams
    }
}

/// Stub for PaymentRequest from ZcashPaymentURI
public struct PaymentRequest: Equatable {
    public let payments: [Payment]

    public init(payments: [Payment]) {
        self.payments = payments
    }
}

/// ParserResult enum - matches ZcashPaymentURI structure
public enum ParserResult: Equatable {
    case legacy(StubZcashAddress)
    case request(PaymentRequest)
}

public enum ParserContext {
    case mainnet
    case testnet

    public static func from(networkType: NetworkType) -> ParserContext {
        switch networkType {
        case .mainnet:
            return .mainnet
        case .testnet:
            return .testnet
        }
    }
}

extension DependencyValues {
    public var uriParser: URIParserClient {
        get { self[URIParserClient.self] }
        set { self[URIParserClient.self] = newValue }
    }
}

@DependencyClient
public struct URIParserClient {
    public var isValidURI: (String, NetworkType) -> Bool = { _, _ in false }
    public var checkRP: (String, NetworkType) -> ParserResult? = { _, _ in nil }
}
