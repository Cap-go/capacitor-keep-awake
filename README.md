# capacitor-keep-awake

Keep the screen on while users watch, read, navigate or follow a recipe in your Capacitor app, then let it sleep again when they are done.

<a href="https://capgo.app/?ref=plugin_keep_awake"><img src="https://capgo.app/readme-banner.svg?repo=Cap-go/capacitor-keep-awake" alt="Capgo - Build Capacitor apps with AI, ship updates instantly" /></a>

<div align="center">
  <p><b>Capgo</b>: push fixes to your Capacitor users in minutes, build signed iOS and Android apps without a Mac, and roll back in one click.</p>
  <h2><a href="https://capgo.app/register/?ref=plugin_keep_awake">➡️ Get started for free</a></h2>
  <p>14-day unlimited free trial. No credit card required</p>
</div>

> 🤖 **Building with an AI coding agent?** Install [Capgo skills](https://capgo.app/skills/?ref=plugin_keep_awake) so Claude Code, Codex, Cursor, Copilot, or Gemini CLI know how to install and use `@capgo/capacitor-keep-awake` in your Capacitor app: `npx skills add Cap-go/capgo-skills`. Then ask your agent: *"Add @capgo/capacitor-keep-awake to my Capacitor app and wire it up."* [Agent setup guides](https://capgo.app/agents/?ref=plugin_keep_awake) · [Hosted MCP](https://capgo.app/docs/ai/mcp/?ref=plugin_keep_awake)

<p align="center">
  <img src="https://raw.githubusercontent.com/Cap-go/capacitor-keep-awake/main/assets/github-social-preview.png" alt="@capgo/capacitor-keep-awake for Capacitor apps" width="300" />
</p>

## Built and maintained with AI

We build, improve and fix our plugins with heavy use of AI, so issues usually get fixed in under a day and pull requests get feedback the same day. A human still reviews, tests and merges 50+ pull requests daily.

- Most plugin issues get a fix pull request the same day, often within a couple of hours, and are usually resolved in one to two days.
- Every pull request goes through our AI review system, usually within minutes.
- Our AI pre-checks tests, code review, conventions and security, then a human reviews, tests and merges.
- A human, Martin, reviews, tests and merges 50+ pull requests every day.
- In the last 90 days, 95% of plugin issues were resolved.

[Learn more about how we build with AI](https://capgo.app/docs/plugins/ai-engineering/)

## Key features

- **Keep awake**: `keepAwake()` stops the screen from dimming or locking.
- **Allow sleep**: `allowSleep()` restores the normal timeout.
- **State**: `isKeptAwake()` reports whether keep awake is active.
- **Support check**: `isSupported()` tells you if the current platform can do it.
- **Platforms**: iOS, Android and Web. Web uses the Screen Wake Lock API where the browser supports it.

## Why Capacitor Keep Awake?

A simple, **free**, and **lightweight** screen wake lock plugin:

- **Keep screen on** - Prevent device from dimming or sleeping
- **Status checking** - Query current wake lock state
- **Platform support** - Check if wake lock is available on current platform
- **Universal compatibility** - Works across iOS, Android, and web
- **Modern package management** - Supports both Swift Package Manager (SPM) and CocoaPods (SPM-ready for Capacitor 9)
- **Zero dependencies** - Minimal footprint, no bloat

Perfect for video players, navigation apps, games, presentations, and any app that needs the screen to stay on.

## Documentation

The most complete doc is available here: https://capgo.app/docs/plugins/keep-awake/

## Compatibility

| Plugin version | Capacitor compatibility | Maintained |
| -------------- | ----------------------- | ---------- |
| v9.\*.\* | v9.\*.\* | ✅ |
| v8.\*.\* | v8.\*.\* | On demand |
| v7.\*.\*       | v7.\*.\*                | On demand   |
| v6.\*.\*       | v6.\*.\*                | ❌          |
| v5.\*.\*       | v5.\*.\*                | ❌          |

> **Note:** The major version of this plugin follows the major version of Capacitor. Use the version that matches your Capacitor installation (e.g., plugin v9 for Capacitor 9). Only the latest major version is actively maintained.

## Migrating from v8 to v9

v9 of `@capgo/capacitor-keep-awake` targets Capacitor 9. Update Capacitor and this plugin together, then sync the native projects:

```bash
npm install @capacitor/core@^9.0.0 @capacitor/cli@^9.0.0 @capacitor/ios@^9.0.0 @capacitor/android@^9.0.0 @capgo/capacitor-keep-awake@^9.0.0
npx cap sync
```

Capacitor 9 needs Node.js 24+, iOS 16+ (Xcode 27) and Android minSdk 26 / compileSdk 37. Follow the official [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) for the app side changes.

No plugin API was removed: the JavaScript API of v9 is the same as v8.

## Install

You can use our AI-Assisted Setup to install the plugin. Add the Capgo skills to your AI tool using the following command:

```bash
npx skills add https://github.com/cap-go/capacitor-skills --skill capacitor-plugins
```

Then use the following prompt:

```text
Use the `capacitor-plugins` skill from `cap-go/capacitor-skills` to install the `@capgo/capacitor-keep-awake` plugin in my project.
```

If you prefer Manual Setup, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capgo/capacitor-keep-awake
npx cap sync
```

## iOS

Works out of the box. Uses `UIApplication.shared.isIdleTimerDisabled` to control screen sleep.

## Android

Works out of the box. Uses `WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON` flag. No permissions required.

## Web

Works in modern browsers that support the Screen Wake Lock API. Call `isSupported()` first to check if wake lock is available on the current browser.

## API

<docgen-index>

* [`keepAwake()`](#keepawake)
* [`allowSleep()`](#allowsleep)
* [`isSupported()`](#issupported)
* [`isKeptAwake()`](#iskeptawake)
* [`getPluginVersion()`](#getpluginversion)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

Capacitor Keep Awake Plugin for preventing the device screen from dimming/sleeping.

### keepAwake()

```typescript
keepAwake() => Promise<void>
```

Prevent the device from dimming the screen.

**Since:** 1.0.0

--------------------


### allowSleep()

```typescript
allowSleep() => Promise<void>
```

Allow the device to dim the screen (disable keep awake).

**Since:** 1.0.0

--------------------


### isSupported()

```typescript
isSupported() => Promise<IsSupportedResult>
```

Check if the keep awake feature is supported on the current platform.

**Returns:** <code>Promise&lt;<a href="#issupportedresult">IsSupportedResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### isKeptAwake()

```typescript
isKeptAwake() => Promise<IsKeptAwakeResult>
```

Check if the device is currently being kept awake.

**Returns:** <code>Promise&lt;<a href="#iskeptawakeresult">IsKeptAwakeResult</a>&gt;</code>

**Since:** 1.0.0

--------------------


### getPluginVersion()

```typescript
getPluginVersion() => Promise<{ version: string; }>
```

Get the native Capacitor plugin version.

**Returns:** <code>Promise&lt;{ version: string; }&gt;</code>

**Since:** 1.0.0

--------------------


### Interfaces


#### IsSupportedResult

Result of the isSupported() method.

| Prop              | Type                 | Description                                              | Since |
| ----------------- | -------------------- | -------------------------------------------------------- | ----- |
| **`isSupported`** | <code>boolean</code> | Whether keep awake is supported on the current platform. | 1.0.0 |


#### IsKeptAwakeResult

Result of the isKeptAwake() method.

| Prop              | Type                 | Description                                       | Since |
| ----------------- | -------------------- | ------------------------------------------------- | ----- |
| **`isKeptAwake`** | <code>boolean</code> | Whether the device is currently being kept awake. | 1.0.0 |

</docgen-api>
