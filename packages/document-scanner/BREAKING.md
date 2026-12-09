# Breaking Changes

This is a comprehensive list of the breaking changes introduced in the major version releases.

## Versions

- [Version 9.x.x](#version-9xx)
- [Version 8.x.x](#version-8xx)

## Version 9.x.x

### Capacitor 9

This plugin now requires **Capacitor 9**. The minimum Android SDK version is **26**. See the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) to update your app.

### iOS support

This plugin is only available on Android and no longer ships any iOS code. On iOS, every method now rejects with the error code `UNIMPLEMENTED`.

Before, `scanDocument(...)`, `isGoogleDocumentScannerModuleAvailable()` and `installGoogleDocumentScannerModule()` already rejected with `UNIMPLEMENTED`. `addListener(...)` and `removeAllListeners()` resolved without doing anything. They now reject too, so call them only on Android.

The CocoaPods pod `CapacitorMlkitDocumentScanner` is gone. Run `npx cap sync` after the update to remove it from your iOS project.

### Android Gradle variables

This plugin no longer reads the following variable from your app's `variables.gradle` file:

- `mlkitDocumentScannerVersion` (`com.google.android.gms:play-services-mlkit-document-scanner`)

If you never set this variable, nothing changes for you. If you did, the plugin now ignores it and you can remove it, unless something else in your app still uses it.

If you need another version of the library, set it in your app's `android/app/build.gradle` file:

```groovy
dependencies {
    constraints {
        implementation('com.google.android.gms:play-services-mlkit-document-scanner') {
            version {
                strictly '<version>'
            }
        }
    }
}
```

### Error codes

On Android, `scanDocument(...)` now rejects with the error code `UNAVAILABLE` if the device has less than 1.7 GB of RAM. `installGoogleDocumentScannerModule()` rejects with `UNAVAILABLE` if Google Play services is missing, too old or turned off on the device. In this case, `isGoogleDocumentScannerModuleAvailable()` now resolves with `available: false`. Before, these methods rejected with the error message of Google Play services or ML Kit and no code. If your app handles these cases, check for the `UNAVAILABLE` error code.

## Version 8.x.x

### Capacitor 8

This plugin now supports **Capacitor 8**. The minimum Android SDK version is **24**. Ensure your project meets these requirements before upgrading.

### Error code

On **iOS**, the `scanDocument` method now throws an error with code `Unimplemented` instead of a generic error message.

### Variables

- On Android, the `mlkitDocumentScannerVersion` variable has been updated to `16.0.0`.
