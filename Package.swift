// swift-tools-version:5.9
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "WebViewJavascriptBridge",
    platforms: [
        .iOS(.v15), .macOS(.v12)
    ],
    products: [
        .library(name: "WebViewJavascriptBridge", targets: ["WebViewJavascriptBridge"]),
    ],
    targets: [
        // 公开头通过 include/WebViewJavascriptBridge/ 下的相对符号链接平铺暴露，使
        // `#import <WebViewJavascriptBridge/xxx.h>` 在 SPM 下可用（与 CocoaPods 集成写法一致）。
        // 若直接以源码目录作为 publicHeadersPath（"."/），带模块前缀的导入不可解析，
        // 且私有头 WebViewJavascriptBridge_JS.h 会被公开并触发 -Wincomplete-umbrella 告警。
        // 新增公开头时需同步在 include/WebViewJavascriptBridge/ 中添加符号链接，
        // 并与 podspec 的 source_files / private_header_files 保持一致。
        .target(
            name: "WebViewJavascriptBridge",
            path: "WebViewJavascriptBridge",
            exclude: ["include"],
            publicHeadersPath: "include"
        ),
    ]
)
