# Breaking Changes

This is a comprehensive list of the breaking changes introduced in the major version releases.

## Versions

- [Version 9.x.x](#version-9xx)
- [Version 8.x.x](#version-8xx)
- [Version 6.x.x](#version-6xx)

## Version 9.x.x

### Capacitor 9

This plugin now requires **Capacitor 9**. The minimum Android SDK version is **26**. See the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) to update your app.

### iOS support

This plugin is only available on Android and no longer ships any iOS code. On iOS, every method now rejects with the error code `UNIMPLEMENTED`.

Before, `processImage(...)` already rejected with `UNIMPLEMENTED`.

The CocoaPods pod `CapacitorMlkitFaceMeshDetection` is gone. Run `npx cap sync` after the update to remove it from your iOS project.

### Android Gradle variables

This plugin no longer reads the following variable from your app's `variables.gradle` file:

- `mlkitFaceMeshDetectionVersion` (`com.google.mlkit:face-mesh-detection`)

If you never set this variable, nothing changes for you. If you did, the plugin now ignores it and you can remove it, unless something else in your app still uses it.

If you need another version of the library, set it in your app's `android/app/build.gradle` file:

```groovy
dependencies {
    constraints {
        implementation('com.google.mlkit:face-mesh-detection') {
            version {
                strictly '<version>'
            }
        }
    }
}
```

## Version 8.x.x

### Capacitor 8

This plugin now supports **Capacitor 8**. The minimum Android SDK version is **24**. Ensure your project meets these requirements before upgrading.

### Error codes

On **Web**, unimplemented methods now throw an error with code `Unimplemented` instead of `Unavailable`.

On **iOS**, the `processImage` method now throws an error with code `Unimplemented` instead of a generic error message.

## Version 6.x.x

### Variables

- On Android, the `mlkitFaceMeshDetectionVersion` variable has been updated to `16.0.0-beta2`.
