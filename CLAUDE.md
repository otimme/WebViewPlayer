# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

WebViewPlayer is an iOS application built with UIKit for Blue Billywig. The project uses Xcode's standard iOS app template with Scene-based architecture (SceneDelegate).

**Platform**: iOS 18.0+
**Language**: Swift 5.0
**Bundle ID**: com.bluebillywig.WebViewPlayer
**Architecture**: UIKit with Storyboards, Scene-based lifecycle

## Build and Development Commands

### Building the Project
```bash
# Build for simulator (Debug)
xcodebuild -project WebViewPlayer.xcodeproj -scheme WebViewPlayer -destination 'platform=iOS Simulator,name=iPhone 15' build

# Build for device (Release)
xcodebuild -project WebViewPlayer.xcodeproj -scheme WebViewPlayer -configuration Release build

# Clean build folder
xcodebuild -project WebViewPlayer.xcodeproj -scheme WebViewPlayer clean
```

### Running Tests
```bash
# Run all tests
xcodebuild test -project WebViewPlayer.xcodeproj -scheme WebViewPlayer -destination 'platform=iOS Simulator,name=iPhone 15'
```

### Opening in Xcode
```bash
open WebViewPlayer.xcodeproj
```

## Project Structure

```
WebViewPlayer/
├── AppDelegate.swift          # Application lifecycle, scene session management
├── SceneDelegate.swift        # Scene lifecycle, window management
├── ViewController.swift       # Main view controller
├── Base.lproj/
│   ├── Main.storyboard       # Main UI storyboard
│   └── LaunchScreen.storyboard
├── Assets.xcassets/          # App icons and image assets
└── Info.plist                # App configuration
```

## Architecture

**App Lifecycle**: Uses modern scene-based architecture (iOS 13+)
- `AppDelegate`: Handles app-level events and scene session lifecycle
- `SceneDelegate`: Manages individual scene (window) lifecycle
- Entry point is marked with `@main` in AppDelegate

**UI**: Storyboard-based UI with Interface Builder
- Main interface defined in `Base.lproj/Main.storyboard`
- Initial view controller is `ViewController`
- Launch screen in `Base.lproj/LaunchScreen.storyboard`

**Scene Configuration**: Defined in Info.plist under UIApplicationSceneManifest
- Single scene configuration: "Default Configuration"
- Scene delegate: SceneDelegate
- Main storyboard: Main

## Development Notes

This is a minimal iOS project scaffold. When adding WebView functionality:
- Import `WebKit` framework for WKWebView
- Consider adding WKWebView to ViewController programmatically or via storyboard
- Handle WebView navigation delegates for URL loading and JavaScript interaction
- Configure App Transport Security settings in Info.plist if loading external content
