//
//  FeatureFlags.swift
//  Zashi
//
//  Created by Lukáš Korba on 10-15-2024.
//

public struct FeatureFlags: Equatable {
    public let addUAtoMemo: Bool
    public let appLaunchBiometric: Bool
    // REMOVED: Flexa feature flag (feature disabled)
    // public let flexa: Bool
    public let selectText: Bool
    public let sendingScreen: Bool

    public init(
        addUAtoMemo: Bool = false,
        appLaunchBiometric: Bool = true,
        // REMOVED: Flexa parameter
        // flexa: Bool = true,
        selectText: Bool = true,
        sendingScreen: Bool = true
    ) {
        self.addUAtoMemo = addUAtoMemo
        self.appLaunchBiometric = appLaunchBiometric
        // REMOVED: Flexa assignment
        // self.flexa = flexa
        self.selectText = selectText
        self.sendingScreen = sendingScreen
    }
}

public extension FeatureFlags {
    static let initial = FeatureFlags()
}
