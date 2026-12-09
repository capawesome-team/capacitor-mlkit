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

### Variables

- On Android, the `androidxCameraCamera2Version` variable has been updated to `1.7.0`.
- On Android, the `androidxCameraCoreVersion` variable has been updated to `1.7.0`.
- On Android, the `androidxCameraLifecycleVersion` variable has been updated to `1.7.0`.
- On Android, the `androidxCameraViewVersion` variable has been updated to `1.7.0`.

### Android Gradle variables

This plugin no longer reads the following variables from your app's `variables.gradle` file:

- `listenableFutureVersion` (`com.google.guava:listenablefuture`)
- `mlkitBarcodeScanningVersion` (`com.google.mlkit:barcode-scanning`)
- `playServicesCodeScannerVersion` (`com.google.android.gms:play-services-code-scanner`)

If you never set these variables, nothing changes for you. If you did, the plugin now ignores them and you can remove them, unless something else in your app still uses them.

If you need another version of one of the libraries, set it in your app's `android/app/build.gradle` file:

```groovy
dependencies {
    constraints {
        implementation('com.google.mlkit:barcode-scanning') {
            version {
                strictly '<version>'
            }
        }
    }
}
```

### Swift Package Manager

An app that uses Swift Package Manager (SPM) for its iOS project now includes this plugin on iOS. Before, the Capacitor CLI left the plugin out of such an app. Support for SPM is experimental. See the installation section of the README for what this means for your app.

### Error codes

More methods now reject with the error code `UNAVAILABLE` if the device cannot do the job:

- On Android and iOS, `startScan(...)`, `stopScan()`, `enableTorch()`, `disableTorch()`, `toggleTorch()`, `isTorchEnabled()`, `setZoomRatio(...)`, `getZoomRatio()`, `getMinZoomRatio()` and `getMaxZoomRatio()` reject on a device without a camera.
- On Android and iOS, `checkPermissions()` and `requestPermissions()` reject on a device without a camera, for example the iOS Simulator. Before, they resolved with a permission state.
- On Android and iOS, `startScan(...)` rejects if the device has no camera with the requested lens facing. On iOS, `scan(...)` does the same. Both no longer ask for the camera permission on such a device.
- On Android and iOS, `enableTorch()`, `disableTorch()`, `toggleTorch()` and `isTorchEnabled()` reject during a scan if the camera has no torch. Before, the first three resolved without doing anything. `isTorchEnabled()` resolved with `enabled: false` on iOS and with a value that did not match the torch on Android.
- On Android, `scan(...)` and `installGoogleBarcodeScannerModule()` reject if Google Play services is missing, too old or turned off on the device. In this case, `isGoogleBarcodeScannerModuleAvailable()` now resolves with `available: false`. Before, all three rejected with the error message of Google Play services and no code.
- On Android, `openSettings()` rejects if the device has no settings screen for apps.
- On Web, `startScan(...)` rejects if the browser has no `getUserMedia()` or finds no camera.

On Android, `isTorchAvailable()` now checks the camera of the active scan, as on iOS. Without an active scan, it resolves with `available: false`. Before, it told whether the device has a flash at all. Call it after `startScan(...)` has resolved.

Without an active scan, `enableTorch()`, `toggleTorch()` and `setZoomRatio(...)` now reject with the message "There is no active scan session." Before, they resolved without doing anything. On iOS, `getZoomRatio()`, `getMinZoomRatio()` and `getMaxZoomRatio()` now use the same message.

If your app handles these cases, check for the `UNAVAILABLE` error code.

## Version 8.x.x

### Capacitor 8

This plugin now supports **Capacitor 8**. The minimum Android SDK version is **24**. Ensure your project meets these requirements before upgrading.

### Error codes

On **Web**, unimplemented methods now throw an error with code `Unimplemented` instead of `Unavailable`.

On **iOS**, the `isGoogleBarcodeScannerModuleAvailable` and `installGoogleBarcodeScannerModule` methods now throw an error with code `Unimplemented` instead of a generic error message.

### Variables

- On Android, the `androidxCameraCamera2Version` variable has been updated to `1.5.2`.
- On Android, the `androidxCameraCoreVersion` variable has been updated to `1.5.2`.
- On Android, the `androidxCameraLifecycleVersion` variable has been updated to `1.5.2`.
- On Android, the `androidxCameraViewVersion` variable has been updated to `1.5.2`.

### `rawValue` property

The `rawValue` property in the `Barcode` interface is now optional since a raw value is only available if the barcode is encoded in the UTF-8 character set. Previously, if the barcode was encoded in a different character set, the `rawValue` property was an empty string.

## Version 7.x.x

### Variables

- On Android, the `mlkitBarcodeScanningVersion` variable has been updated to `17.3.0`.

### Minimum Deployment Target

On **iOS**, make sure to set the deployment target in your `ios/App/Podfile` to at least `15.5`:

```ruby
platform :ios, '15.5'
```

### Image Resolution

on **Android**, the image resolution used for barcode scanning has been increased to `1280x720` to improve the barcode scanning performance and be consistent with the iOS implementation. Previously, the resolution was `640x480`. You can change the resolution by setting the `resolution` option when calling the `startScan` method.

```typescript
import { BarcodeScanner, Resolution } from '@capacitor-mlkit/barcode-scanning';

const startScan = async () => {
  await BarcodeScanner.startScan({
    resolution: Resolution['640x480'],
  });
};
```

### Torch support

All the methods related to the torch have been moved into a separate [Torch](https://capawesome.io/docs/sdks/capacitor/torch/) plugin. If you want to use the torch, just install the `@capawesome/capacitor-torch` package:

```bash
npm install @capawesome/capacitor-torch
npx cap sync
```

### `barcodeScanned` event

The `barcodeScanned` event has been replaced by the `barcodesScanned` event. The event payload now contains an array of `Barcode` objects instead of a single `Barcode` object since multiple barcodes can be scanned at the same time.

## Version 6.x.x

### Variables

- On Android, the `mlkitBarcodeScanningVersion` variable has been updated to `17.2.0`.
- On Android, the `playServicesCodeScannerVersion` variable has been updated to `16.1.0`.

## Version 5.x.x

### Capacitor 5

This plugin now supports Capacitor 5 only. Please run `npx cap sync` after updating this package.

If you want to use this plugin with Capacitor 4, please install version `0.0.3`:

```
npm i @capacitor-mlkit/barcode-scanning@0.0.3
```

### Corner Points

The calculation of the corner points has been improved. The coordinates are now multiplied by the pixel ratio of the device.
