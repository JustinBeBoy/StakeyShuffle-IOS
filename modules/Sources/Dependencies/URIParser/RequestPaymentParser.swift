//
//  RequestPaymentParser.swift
//
//
//  Created by Lukáš Korba on 24.05.2024.
//

import Foundation
import Models
// DISABLED: zcash-swift-payment-uri conflicts with BigDecimal 3.0.2
// import ZcashPaymentURI
import ZcashLightClientKit

public struct RequestPaymentParser {
    let network: NetworkType

    public enum URIParserError: Error { }

    // DISABLED: ZcashPaymentURI dependency removed
    public func checkRP(_ dataStr: String) -> ParserResult? {
        // TODO: Re-enable when zcash-swift-payment-uri supports BigDecimal 3.x
        return nil
    }
}

