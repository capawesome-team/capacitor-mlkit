# Breaking Changes

This is a comprehensive list of the breaking changes introduced in the major version releases.

## Versions

- [Version 9.x.x](#version-9xx)
- [Version 8.x.x](#version-8xx)
- [Version 7.x.x](#version-7xx)
- [Version 6.x.x](#version-6xx)
- [Version 5.x.x](#version-5xx)

## Version 9.x.x

### Capacitor 9

This plugin now requires **Capacitor 9**. The minimum Android SDK version is **26** and the iOS deployment target is **16.0**. See the [Capacitor 9 update guide](https://capacitorjs.com/docs/updating/9-0) to update your app.

### Android Gradle variables

This plugin no longer reads the following variable from your app's `variables.gradle` file:

- `mlkitTranslateVersion` (`com.google.mlkit:translate`)

If you never set this variable, nothing changes for you. If you did, the plugin now ignores it and you can remove it, unless something else in your app still uses it.

If you need another version of the library, set it in your app's `android/app/build.gradle` file:

```groovy
dependencies {
    constraints {
        implementation('com.google.mlkit:translate') {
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

## Version 7.x.x

### Variables

- On Android, the `mlkitTranslateVersion` variable has been updated to `17.0.3`.

### Minimum Deployment Target

On **iOS**, make sure to set the deployment target in your `ios/App/Podfile` to at least `15.5`:

```ruby
platform :ios, '15.5'
```

## Version 6.x.x

### Variables

- On Android, the `mlkitTranslateVersion` variable has been updated to `17.0.2`.

## Version 5.x.x

### Capacitor 5

This plugin now supports Capacitor 5 only. Please run `npx cap sync` after updating this package.

If you want to use this plugin with Capacitor 4, please install version `0.0.3`:

```
npm i @capacitor-mlkit/translation@0.0.3
```
