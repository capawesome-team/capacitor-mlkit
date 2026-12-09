# Breaking Changes

This is a comprehensive list of the breaking changes introduced in the major version releases.

## Versions

- [Version 9.x.x](#version-9xx)

## Version 9.x.x

### Capacitor 9

This plugin now requires **Capacitor 9**. The minimum Android SDK version is **26**. See the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) to update your app.

### iOS support

This plugin is only available on Android and no longer ships any iOS code. On iOS, every method now rejects with the error code `UNIMPLEMENTED`.

Before, `checkFeatureStatus()`, `describeImage(...)` and `downloadFeature()` rejected with `UNAVAILABLE`. `addListener(...)` and `removeAllListeners()` resolved without doing anything. They now reject too, so call them only on Android. If your app checks for `UNAVAILABLE` on iOS, check for `UNIMPLEMENTED` instead.

The CocoaPods pod `CapacitorMlkitGenaiImageDescription` is gone. Run `npx cap sync` after the update to remove it from your iOS project.

### Android Gradle variables

This plugin no longer reads the following variable from your app's `variables.gradle` file:

- `mlkitGenaiImageDescriptionVersion` (`com.google.mlkit:genai-image-description`)

If you never set this variable, nothing changes for you. If you did, the plugin now ignores it and you can remove it, unless something else in your app still uses it.

If you need another version of the library, set it in your app's `android/app/build.gradle` file:

```groovy
dependencies {
    constraints {
        implementation('com.google.mlkit:genai-image-description') {
            version {
                strictly '<version>'
            }
        }
    }
}
```

### Error codes

On Android, `describeImage(...)` and `downloadFeature()` now reject with the error code `UNAVAILABLE` if the feature is not available on the device, which means that `checkFeatureStatus()` resolves with `UNAVAILABLE`. Before, they rejected with the error message of ML Kit and no code. If your app handles this case, check for the `UNAVAILABLE` error code.
