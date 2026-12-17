# Components Archive

SwiftUI components and their Instagram and Dribbble close-ups, rendered on iOS and macOS.

![Chat header in Amber](Shots/Instagram-Amber.png)

[View the Dusk detail](Shots/Instagram-Dusk.png)

## Run Closeup

This checkout depends on the adjacent local package `../swift-storybook` on `main` at `dc3ea9f` or later. Keep both repositories side by side. The released 3.5.0 package does not include this API.

Open `Closeup.xcodeproj` in Xcode with Swift 6.3 or later. Select the scheme for the platform.

- **iOS 17+** — Run `Closeup` on an iPhone or simulator.
- **Mac Catalyst** — Run `Closeup` on My Mac (Mac Catalyst). Studio uses a live UIKit header. Its labels adapt their content scale to the zoom and display. For export, the same header renders into a transparent image with CALayer before SwiftUI composes the PNG. The adjacent StorybookKit checkout must include the Catalyst availability fix in `PreviewRegistryWrapper.swift`.
- **macOS 14+** — Run `CloseupMac` on My Mac, or run `./script/build_and_run.sh` from the repository root. Use ⌘E to save a PNG and ⇧⌘B to open Storybook in a separate window.

- **Studio** — Pick a finish, adjust the zoom and toggle the sidebar. Tap the four dots to toggle the sidebar. Zoom is anchored at the upper-left corner.
- **Export PNG** — Render the current composition at 1080 × 1440 (Instagram, default) or 1600 × 1200 (Dribbble) with SwiftUI ImageRenderer. On iOS, tap Share PNG to save or share it.
- **Storybook** — Browse the SwiftUI previews with [swift-storybook](https://github.com/eure/swift-storybook). Add a named `#Preview` in the app target to include another component.

The Xcode project is checked in. After adding files under `App/` or `Mac/`, run `xcodegen generate` from this directory to refresh the project.

## Design

[UI 設計原則と作例ごとの確認方法](DESIGN_SHEET.md)

## Canvas

Open the Canvas tab on iOS or use the overlapping squares in the Mac Studio toolbar (⇧⌘K). Click + (⌘I) to search the sheet of SwiftUI previews discovered by StorybookKit. Select one to place it, then drag it on the canvas. Add more copies or select an overlapping item from the Layers menu. The slider adjusts the selected layer. Use Bring to Front or Remove to edit the stack.

The export button (⌘E) saves the composition without selection outlines. Changing aspect ratio preserves relative centers. The layout is held in memory for this session. Preview controls are inactive during placement. Use Storybook to interact with them.

StorybookKit owns the picker, layer editing, and PNG rendering. Closeup supplies its formats and backgrounds to `StorybookCanvas` in `App/Closeup.swift`. No separate registration is required.

## Adding a work

Create `App/Works/<Name>/<Name>.swift` for each work. Keep the view, private helpers, and named `#Preview` variants together. For example, `TeamRow/TeamRow.swift` contains both Fernwood Studio and the skeleton. Use a unique Swift filename across the target.

Keep shared backgrounds in `App/Shared/` and editor controls in `App/Studio/` or `Mac/`. Run `xcodegen generate` after adding or moving files. Both targets include the full `App/` tree.
