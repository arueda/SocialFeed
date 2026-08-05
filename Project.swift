import ProjectDescription

let project = Project(
    name: "SocialFeed",
    targets: [
        .target(
            name: "SocialFeed",
            destinations: .iOS,
            product: .app,
            bundleId: "dev.tuist.SocialFeed",
            infoPlist: .extendingDefault(
                with: [
                    "UILaunchScreen": [
                        "UIColorName": "",
                        "UIImageName": "",
                    ],
                ]
            ),
            buildableFolders: [
                "SocialFeed/Sources",
                "SocialFeed/Resources",
            ],
            dependencies: []
        ),
        .target(
            name: "SocialFeedTests",
            destinations: .iOS,
            product: .unitTests,
            bundleId: "dev.tuist.SocialFeedTests",
            infoPlist: .default,
            buildableFolders: [
                "SocialFeed/Tests"
            ],
            dependencies: [.target(name: "SocialFeed")]
        ),
    ]
)
