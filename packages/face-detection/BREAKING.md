# Breaking Changes

This is a comprehensive list of the breaking changes introduced in the major version releases.

## Versions

- [Version 9.x.x](#version-9xx)
- [Version 8.x.x](#version-8xx)
- [Version 7.x.x](#version-7xx)
- [Version 6.x.x](#version-6xx)

## Version 9.x.x

### Capacitor 9

This plugin now requires **Capacitor 9**. The minimum Android SDK version is **26** and the iOS deployment target is **16.0**. See the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) to update your app.

### Android Gradle variables

This plugin no longer reads the following variables from your app's `variables.gradle` file:

- `mlkitFaceDetectionVersion` (`com.google.mlkit:face-detection`)
- `playServicesMlkitFaceDetectionVersion` (`com.google.android.gms:play-services-mlkit-face-detection`)

If you never set these variables, nothing changes for you. If you did, the plugin now ignores them and you can remove them, unless something else in your app still uses them.

If you need another version of one of the libraries, set it in your app's `android/app/build.gradle` file:

```groovy
dependencies {
    constraints {
        implementation('com.google.mlkit:face-detection') {
            version {
                strictly '<version>'
            }
        }
    }
}
```

### Swift Package Manager

An app that uses Swift Package Manager (SPM) for its iOS project now includes this plugin on iOS. Before, the Capacitor CLI left the plugin out of such an app. Support for SPM is experimental. See the installation section of the README for what this means for your app.

## Version 8.x.x

### Capacitor 8

This plugin now supports **Capacitor 8**. The minimum Android SDK version is **24**. Ensure your project meets these requirements before upgrading.

### Error codes

On **Web**, unimplemented methods now throw an error with code `Unimplemented` instead of `Unavailable`.

## Version 7.x.x

### Variables

- On Android, the `mlkitFaceDetectionVersion` variable has been updated to `16.1.7`.

### Minimum Deployment Target

On **iOS**, make sure to set the deployment target in your `ios/App/Podfile` to at least `15.5`:

```ruby
platform :ios, '15.5'
```

## Version 6.x.x

### Variables

- On Android, the `mlkitFaceDetectionVersion` variable has been updated to `16.1.6`.
