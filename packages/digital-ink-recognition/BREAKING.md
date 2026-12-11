# Breaking Changes

This is a comprehensive list of the breaking changes introduced in the major version releases.

## Versions

- [Version 9.x.x](#version-9xx)

## Version 9.x.x

### Capacitor 9

This plugin now requires **Capacitor 9**. The minimum Android SDK version is **26** and the iOS deployment target is **16.0**. See the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) to update your app.

### Android Gradle variables

This plugin no longer reads the following variable from your app's `variables.gradle` file:

- `mlkitDigitalInkRecognitionVersion` (`com.google.mlkit:digital-ink-recognition`)

If you never set this variable, nothing changes for you. If you did, the plugin now ignores it and you can remove it, unless something else in your app still uses it.

If you need another version of the library, set it in your app's `android/app/build.gradle` file:

```groovy
dependencies {
    constraints {
        implementation('com.google.mlkit:digital-ink-recognition') {
            version {
                strictly '<version>'
            }
        }
    }
}
```

### Swift Package Manager

An app that uses Swift Package Manager (SPM) for its iOS project now includes this plugin on iOS. Before, the Capacitor CLI left the plugin out of such an app. Support for SPM is experimental. See the installation section of the README for what this means for your app.
