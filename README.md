# Components Archive

SwiftUI components and their 4:3 close-ups, rendered on iOS.

![Voice note in Amber](Shots/Amber.png)

[View the Dusk detail](Shots/Dusk.png)

## Run Closeup

Open `Closeup.xcodeproj` in Xcode with Swift 6.3 or later. Run the Closeup scheme on iOS 17 or later.

- **Studio** — Pick a finish, adjust the zoom and toggle the sidebar. Tap the playback control or scrub the waveform to stage a voice note. Playback is simulated.
- **Export PNG** — Render the current composition at 1600 × 1200 with SwiftUI ImageRenderer. Tap Share PNG to save or share it.
- **Storybook** — Browse the SwiftUI previews with [swift-storybook](https://github.com/eure/swift-storybook). Add a named `#Preview` in the app target to include another component.

The Xcode project is checked in. After adding files under `App/`, run `xcodegen generate` from this directory to refresh the project.

## Design

[UI 設計原則と作例ごとの確認方法](DESIGN_SHEET.md)
