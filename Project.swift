import ProjectDescription

let project = Project(
    name: "WidgetCraft",
    organizationName: "lazarevpavel",
    options: .options(
        defaultKnownRegions: ["en", "ru"],
        developmentRegion: "en"
    ),
    settings: .settings(
        base: [

            "MARKETING_VERSION": "1.0.0",
            "CURRENT_PROJECT_VERSION": "1"
        ],
        configurations: [
            .debug(name: "Debug"),
            .release(name: "Release")
        ]
    ),
    targets: [
        // MARK: - iOS App
        .target(
            name: "WidgetCraft",
            destinations: .iOS,
            product: .app,
            bundleId: "com.lazarevpavel.WidgetCraft",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .extendingDefault(with: [
                "UILaunchScreen": [:],
                "CFBundleDisplayName": "WidgetCraft",
                "NSHealthShareUsageDescription": "Для отображения шагов в виджете"
            ]),
            sources: ["Targets/WidgetCraft/Sources/**"],
            resources: ["Targets/WidgetCraft/Resources/**"],
            entitlements: .dictionary([
                "com.apple.security.application-groups": .array([.string("group.com.lazarevpavel.WidgetCraft")]),
                "com.apple.developer.healthkit": .boolean(true),
                "com.apple.developer.healthkit.access": .array([])
            ]),
            dependencies: [
                .target(name: "WidgetCraftWidgets"),
                .target(name: "WidgetCraftKit"),
                .external(name: "ComposableArchitecture")
            ]
        ),

        // MARK: - Widget Extension
        .target(
            name: "WidgetCraftWidgets",
            destinations: .iOS,
            product: .appExtension,
            bundleId: "com.lazarevpavel.WidgetCraft.Widgets",
            deploymentTargets: .iOS("17.0"),
            infoPlist: .extendingDefault(with: [
                "CFBundleDisplayName": "WidgetCraft",
                "NSExtension": [
                    "NSExtensionPointIdentifier": "com.apple.widgetkit-extension"
                ]
            ]),
            sources: ["Targets/WidgetCraftWidgets/Sources/**"],
            resources: ["Targets/WidgetCraftWidgets/Resources/**"],
            entitlements: .dictionary([
                "com.apple.security.application-groups": .array([.string("group.com.lazarevpavel.WidgetCraft")]),
                "com.apple.developer.healthkit": .boolean(true),
                "com.apple.developer.healthkit.access": .array([])
            ]),
            dependencies: [
                .target(name: "WidgetCraftKit"),
                .external(name: "ComposableArchitecture")
            ]
        ),

        // MARK: - Shared Kit
        .target(
            name: "WidgetCraftKit",
            destinations: .iOS,
            product: .framework,
            bundleId: "com.lazarevpavel.WidgetCraftKit",
            deploymentTargets: .iOS("17.0"),
            sources: ["Targets/WidgetCraftKit/Sources/**"],
            dependencies: [
                .external(name: "ComposableArchitecture")
            ]
        ),

        // MARK: - Tests
        .target(
            name: "WidgetCraftKitTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "com.lazarevpavel.WidgetCraftKitTests",
            deploymentTargets: .iOS("17.0"),
            sources: ["Targets/WidgetCraftKitTests/Sources/**"],
            dependencies: [
                .target(name: "WidgetCraftKit"),
                .external(name: "ComposableArchitecture")
            ]
        )
    ],
    schemes: [
        .scheme(
            name: "WidgetCraftKitTests",
            buildAction: .buildAction(targets: ["WidgetCraftKitTests"]),
            testAction: .targets(["WidgetCraftKitTests"])
        )
    ]
)
