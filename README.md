# Shortcut Browser (iOS 15)

A tiny full-screen web wrapper that turns one website into an "app" with a layout tuned for a 4-inch iPhone (5s / SE 1st gen) screen.

## Getting an installable file on your iPhone

I cannot build an IPA here because this machine is Windows and iOS apps can only be compiled on macOS with Xcode. The closest thing to "ready to go" is the automatic build included in this folder:

1. Create a GitHub account if you don't have one, and make a new repository.
2. Upload this whole folder to that repository (including the hidden `.github` folder).
3. Open the repository in a browser, go to **Actions**, and the **Build unsigned IPA** workflow will run automatically (or click **Run workflow**).
4. When it finishes, download the `ShortcutBrowser-unsigned-ipa` artifact. It contains `ShortcutBrowser.ipa`.
5. On a PC or Mac, install **Sideloadly** (free) or **AltStore**, connect your iPhone by USB, sign the IPA with your free Apple ID, and install it.

Notes:
- iOS does not allow tapping an IPA and installing directly like an Android APK. You need a computer for the first install (or TestFlight / App Store).
- A free Apple ID signing lasts 7 days; reconnect to your computer and re-sign weekly, or use a paid Apple Developer account for a year-long certificate.
- The IPA produced here is unsigned; Sideloadly/AltStore adds your signature.

If you have a Mac instead, just open `ShortcutBrowser/ShortcutBrowser.xcodeproj` in Xcode, pick your team, and Run - no workflow needed.

## What it does

- First launch asks for a URL and saves it as the home shortcut.
- Every later launch opens that site straight away.
- No address bar, no tabs, no browser chrome - only the website.
- Page zoom is locked at 80% (`WKWebView.pageZoom = 0.8`).
- Uses an iPhone iOS 15 mobile user agent so sites like YouTube Shorts behave like a native app.
- Cookies, localStorage, the last visited URL and scroll position are saved and restored.
- Shake the device (Simulator: Cmd+Ctrl+Z) to change website, go back/forward, reload, go home or clear data.
- Status bar is hidden and the view uses the full screen (safe-area ignored).

## Build

1. Open `ShortcutBrowser/ShortcutBrowser.xcodeproj` with Xcode 13 or newer on a Mac.
2. Select the target, open **Signing & Capabilities**, and pick your Apple ID team.
3. Choose an iPhone simulator or a real iPhone running iOS 15+ and press Run.

## Files

- `ShortcutBrowser/ShortcutBrowser/AppDelegate.swift` - app lifecycle
- `ShortcutBrowser/ShortcutBrowser/SceneDelegate.swift` - picks onboarding or web screen, saves state on background
- `ShortcutBrowser/ShortcutBrowser/OnboardingViewController.swift` - 4-inch friendly setup screen
- `ShortcutBrowser/ShortcutBrowser/WebViewController.swift` - full-screen WKWebView, zoom, persistence, shake menu
- `ShortcutBrowser/ShortcutBrowser/Storage.swift` - UserDefaults wrapper
- `ShortcutBrowser/ShortcutBrowser/Info.plist` - app manifest

## Tips

- To make a different site the home page, shake and choose **Change Website**.
- To use a desktop layout instead of mobile, change `preferredContentMode` to `.desktop` and the `customUserAgent` string in `WebViewController.swift`.
- The app is portrait-only by design (matching the 5s / SE 1st gen layout).
