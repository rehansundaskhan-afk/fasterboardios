# Fasterboard for iPhone

A custom keyboard (Swift / UIKit) plus a small setup app (SwiftUI).

## Build (needs a Mac with Xcode 15+)

1. Install XcodeGen once: `brew install xcodegen`
2. In this folder run: `xcodegen generate`
3. Open `Fasterboard.xcodeproj`, and for BOTH targets (Fasterboard and FasterboardKeyboard)
   choose your Team under Signing & Capabilities. Change the bundle IDs if they are taken.
   The keyboard ID must stay "<app ID>.keyboard".
4. Run the Fasterboard scheme on your iPhone.
5. On the phone: Settings > Fasterboard > Keyboards > turn on Fasterboard.

No XcodeGen? Create an iOS App named Fasterboard, add a "Custom Keyboard Extension"
target named FasterboardKeyboard, replace its files with the ones in `Keyboard/`, replace the app
files with the ones in `App/`, and set the extension's `RequestsOpenAccess` to NO.

## Using it

Tap the ••• button above the keys:

- Auto Alpha: turn on, then pick the limit with the arrows. Every time that many letters are typed, Return is pressed.
- Auto Numbers: the same for digits.

## iPhone limitation

iOS does not let a keyboard tap another app's Send button (there is no accessibility-service equivalent).
Fasterboard presses Return instead. This sends the message in fields where Return means Send
(search fields, many chat apps, web forms). In apps where Return adds a new line,
turn on that app's "Enter is send" setting if it has one.
