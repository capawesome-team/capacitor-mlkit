# Changelog

## 9.0.0

### Major Changes

- [`5c6fdaec93f7454912ee6d3401b13cc675785f56`](https://github.com/capawesome-team/capacitor-mlkit/commit/5c6fdaec93f7454912ee6d3401b13cc675785f56) ([#375](https://github.com/capawesome-team/capacitor-mlkit/pull/375)): refactor(android)!: no longer read the Gradle version variables of the native SDKs (see `BREAKING.md`)

- [`5c6fdaec93f7454912ee6d3401b13cc675785f56`](https://github.com/capawesome-team/capacitor-mlkit/commit/5c6fdaec93f7454912ee6d3401b13cc675785f56) ([#375](https://github.com/capawesome-team/capacitor-mlkit/pull/375)): feat!: update to Capacitor 9 (see `BREAKING.md`)

- [`72aa638ae860d6f2752c18260411647610b42ffa`](https://github.com/capawesome-team/capacitor-mlkit/commit/72aa638ae860d6f2752c18260411647610b42ffa) ([#381](https://github.com/capawesome-team/capacitor-mlkit/pull/381)): feat(android)!: update the defaults of the `androidxCamera*Version` variables to `1.7.0` (see `BREAKING.md`)

- [`3260556da4fdc5159049fc6a05540488e3f0e2dc`](https://github.com/capawesome-team/capacitor-mlkit/commit/3260556da4fdc5159049fc6a05540488e3f0e2dc) ([#385](https://github.com/capawesome-team/capacitor-mlkit/pull/385)): fix!: reject with the `UNAVAILABLE` error code on devices that cannot run the feature (see `BREAKING.md`)

### Minor Changes

- [`2082e90296e81dea18c742d48790737e95b4bd68`](https://github.com/capawesome-team/capacitor-mlkit/commit/2082e90296e81dea18c742d48790737e95b4bd68) ([#388](https://github.com/capawesome-team/capacitor-mlkit/pull/388)): feat: add `isAvailable()` and deprecate `isSupported()`

- [`c06df7756076a7879ccaf51de0b1a3f0c0bdfc83`](https://github.com/capawesome-team/capacitor-mlkit/commit/c06df7756076a7879ccaf51de0b1a3f0c0bdfc83) ([#384](https://github.com/capawesome-team/capacitor-mlkit/pull/384)): feat(ios): support Swift Package Manager (experimental)

### Patch Changes

- [`f14e2ccd2dce1a428a3ca26d3780907fba5cf673`](https://github.com/capawesome-team/capacitor-mlkit/commit/f14e2ccd2dce1a428a3ca26d3780907fba5cf673) ([#387](https://github.com/capawesome-team/capacitor-mlkit/pull/387)): fix(android): keep ML Kit working in release builds with R8 and AGP 9

- [`72aa638ae860d6f2752c18260411647610b42ffa`](https://github.com/capawesome-team/capacitor-mlkit/commit/72aa638ae860d6f2752c18260411647610b42ffa) ([#381](https://github.com/capawesome-team/capacitor-mlkit/pull/381)): docs: `isTorchAvailable()` is available on Web

- [`72aa638ae860d6f2752c18260411647610b42ffa`](https://github.com/capawesome-team/capacitor-mlkit/commit/72aa638ae860d6f2752c18260411647610b42ffa) ([#381](https://github.com/capawesome-team/capacitor-mlkit/pull/381)): feat(ios): update the ML Kit SDK to `9.0.0`

- [`790731172054370ae275c140578666154388178d`](https://github.com/capawesome-team/capacitor-mlkit/commit/790731172054370ae275c140578666154388178d) ([#386](https://github.com/capawesome-team/capacitor-mlkit/pull/386)): refactor: change the messages of the `UNAVAILABLE` and `UNIMPLEMENTED` errors to "This method is not available on this device." and "This method is not implemented on this platform."

## 8.2.2

### Patch Changes

- [`0ca9fbc2d54b9d8cbcf8010e9a41ba2339496827`](https://github.com/capawesome-team/capacitor-mlkit/commit/0ca9fbc2d54b9d8cbcf8010e9a41ba2339496827) ([#362](https://github.com/capawesome-team/capacitor-mlkit/pull/362)): fix: restore the original WebView background after `stopScan()` instead of forcing a white background

## 8.2.1

### Patch Changes

- [`3e875a46bec7919e74004e7e657a84f155cdee10`](https://github.com/capawesome-team/capacitor-mlkit/commit/3e875a46bec7919e74004e7e657a84f155cdee10) ([#356](https://github.com/capawesome-team/capacitor-mlkit/pull/356)): fix(android): deliver the `scan(...)` result via the `appRestoredResult` event if the app was destroyed while the scanner was open

## 8.1.1

### Patch Changes

- [`40527f5925e141bf4bb41c9ca297016c1dd6b952`](https://github.com/capawesome-team/capacitor-mlkit/commit/40527f5925e141bf4bb41c9ca297016c1dd6b952) ([#349](https://github.com/capawesome-team/capacitor-mlkit/pull/349)): fix(ios): resolve the interface orientation from the view's own window scene

- [`bf90a10393ad1dcf7993f2e972731e8e298ccce8`](https://github.com/capawesome-team/capacitor-mlkit/commit/bf90a10393ad1dcf7993f2e972731e8e298ccce8) ([#347](https://github.com/capawesome-team/capacitor-mlkit/pull/347)): fix(ios): stop the capture session when scanning stops, fixing a black screen when switching cameras mid-scan

## 8.1.0

### Minor Changes

- [`dc954e2aaa8e129d868c04383ce19db2642617ca`](https://github.com/capawesome-team/capacitor-mlkit/commit/dc954e2aaa8e129d868c04383ce19db2642617ca) ([#329](https://github.com/capawesome-team/capacitor-mlkit/pull/329)): feat(web): support `readBarcodesFromImage(...)` method

### Patch Changes

- [`b98ddc8dfe57bd9ff805bb48fd1bc5afdef95106`](https://github.com/capawesome-team/capacitor-mlkit/commit/b98ddc8dfe57bd9ff805bb48fd1bc5afdef95106) ([#332](https://github.com/capawesome-team/capacitor-mlkit/pull/332)): fix(barcode-scanning): add missing `listenablefuture` dependency

## 8.0.1

### Patch Changes

- [`98affd15ab9879702ff277e4487f40af14253e91`](https://github.com/capawesome-team/capacitor-mlkit/commit/98affd15ab9879702ff277e4487f40af14253e91) ([#321](https://github.com/capawesome-team/capacitor-mlkit/pull/321)): fix(android): AGP 9.0 no longer supports `proguard-android.txt`

## 8.0.0

### Major Changes

- [`e8ec64384fa5d01104be4d4cb61bc2e7c037e9e1`](https://github.com/capawesome-team/capacitor-mlkit/commit/e8ec64384fa5d01104be4d4cb61bc2e7c037e9e1) ([#316](https://github.com/capawesome-team/capacitor-mlkit/pull/316)): fix: throw correct error code for unimplemented methods (see `BREAKING.md`)

- [`36dc42aeee4af509e84d2904d4be1a6a87f78fac`](https://github.com/capawesome-team/capacitor-mlkit/commit/36dc42aeee4af509e84d2904d4be1a6a87f78fac) ([#313](https://github.com/capawesome-team/capacitor-mlkit/pull/313)): feat!: update dependencies to the latest versions (see `BREAKING.md`)

- [`e39ac78b6dafa79e8bc972dcf7291fce14fcdce0`](https://github.com/capawesome-team/capacitor-mlkit/commit/e39ac78b6dafa79e8bc972dcf7291fce14fcdce0) ([#315](https://github.com/capawesome-team/capacitor-mlkit/pull/315)): fix!: `rawValue` can be undefined (see `BREAKING.md`)

- [`7c34e5f74f0339aa0b1a210f0060ccb31d0720bd`](https://github.com/capawesome-team/capacitor-mlkit/commit/7c34e5f74f0339aa0b1a210f0060ccb31d0720bd): fix!: throw correct error code (see `BREAKING.md`)

- [`e5a827f63dd47ae190a189760a484f7f5403fca3`](https://github.com/capawesome-team/capacitor-mlkit/commit/e5a827f63dd47ae190a189760a484f7f5403fca3) ([#311](https://github.com/capawesome-team/capacitor-mlkit/pull/311)): feat!: update to Capacitor 8 (see `BREAKING.md`)

### Patch Changes

- [`5005b3faddb92611bfd69339696ec94de99e0f28`](https://github.com/capawesome-team/capacitor-mlkit/commit/5005b3faddb92611bfd69339696ec94de99e0f28) ([#314](https://github.com/capawesome-team/capacitor-mlkit/pull/314)): fix(android): corner points were calculated somewhat inaccurately

## 7.5.0

### Minor Changes

- [`5c71c6b2192bbce7b40433db575a2dad14b2593e`](https://github.com/capawesome-team/capacitor-mlkit/commit/5c71c6b2192bbce7b40433db575a2dad14b2593e) ([#307](https://github.com/capawesome-team/capacitor-mlkit/pull/307)): feat: add `enableMultitaskingCameraAccess` option

## 7.4.0

### Minor Changes

- [`953540837c2f1b5c38dde23e5bd6e03b64e168fa`](https://github.com/capawesome-team/capacitor-mlkit/commit/953540837c2f1b5c38dde23e5bd6e03b64e168fa) ([#305](https://github.com/capawesome-team/capacitor-mlkit/pull/305)): feat(android): add `autoZoom` option

### Patch Changes

- [`07036e32e74aad71a05337ba4ca572dc6ef1853a`](https://github.com/capawesome-team/capacitor-mlkit/commit/07036e32e74aad71a05337ba4ca572dc6ef1853a): fix(web): `isTorchAvailable()` method no longer throws an error on web

## 7.3.0

### Patch Changes

- [`b9ed103471993568e8a53cf33759386f520fe7d6`](https://github.com/capawesome-team/capacitor-mlkit/commit/b9ed103471993568e8a53cf33759386f520fe7d6) ([#270](https://github.com/capawesome-team/capacitor-mlkit/pull/270)): fix(ios): 3840x2160 resolution not supported on older iOS devices

## 7.2.1

### Patch Changes

- [`772932311a6f6e55214d5fe58970fd66a79ce8ff`](https://github.com/capawesome-team/capacitor-mlkit/commit/772932311a6f6e55214d5fe58970fd66a79ce8ff) ([#265](https://github.com/capawesome-team/capacitor-mlkit/pull/265)): fix(ios): prevent crash due to a race condition at the start of the scan

## 7.2.0

### Minor Changes

- [`fe565604ca6a73f5a1eac47490e7760f3844f9c2`](https://github.com/capawesome-team/capacitor-mlkit/commit/fe565604ca6a73f5a1eac47490e7760f3844f9c2) ([#261](https://github.com/capawesome-team/capacitor-mlkit/pull/261)): feat: add `3840x2160` resolution

- [`b5fdd4067573dd4ae077fd4cfb8e4678396c22c6`](https://github.com/capawesome-team/capacitor-mlkit/commit/b5fdd4067573dd4ae077fd4cfb8e4678396c22c6) ([#263](https://github.com/capawesome-team/capacitor-mlkit/pull/263)): feat: add torch support

### Patch Changes

- [`df6f50151b41dfac56b93f8c7b64ffa470a566cb`](https://github.com/capawesome-team/capacitor-mlkit/commit/df6f50151b41dfac56b93f8c7b64ffa470a566cb) ([#255](https://github.com/capawesome-team/capacitor-mlkit/pull/255)): fix(barcode-scanning): opening and closing repeatedly occasionally results in a black screen

## 7.1.0

### Minor Changes

- [`5c144d97ae7adefb2cc7633c0d2e3b02e44ef561`](https://github.com/capawesome-team/capacitor-mlkit/commit/5c144d97ae7adefb2cc7633c0d2e3b02e44ef561) ([#251](https://github.com/capawesome-team/capacitor-mlkit/pull/251)): feat(ios): support auto focus

- [`29ee50aa15a1a853ca558e1764b880370c3d304d`](https://github.com/capawesome-team/capacitor-mlkit/commit/29ee50aa15a1a853ca558e1764b880370c3d304d) ([#238](https://github.com/capawesome-team/capacitor-mlkit/pull/238)): feat: add web support

### Patch Changes

- [`d7e805e0a234d495cc2392d1de830437895d1213`](https://github.com/capawesome-team/capacitor-mlkit/commit/d7e805e0a234d495cc2392d1de830437895d1213) ([#248](https://github.com/capawesome-team/capacitor-mlkit/pull/248)): fix(ios): resize the barcode scanner view when the device orientation changes

- [`958dfeda1bfea6116804d9fc3d921c811ec3c6eb`](https://github.com/capawesome-team/capacitor-mlkit/commit/958dfeda1bfea6116804d9fc3d921c811ec3c6eb) ([#240](https://github.com/capawesome-team/capacitor-mlkit/pull/240)): fix(ios): `resolution` option was ignored

## 7.0.0

### Major Changes

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): fix(ios): update `GoogleMLKit` pods to version `7.0.0`

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): refactor: remove deprecated code (see `BREAKING.md`)

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): feat: update to Capacitor 7

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): feat: add option for image resolution

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): chore(deps): update the ML Kit SDK to the latest version

### Minor Changes

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): feat(barcode-scanning): support `cornerPoints` in `readBarcodesFromImage(...)`

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): feat: support all barcode types

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): feat: add compatibility for the Torch plugin

### Patch Changes

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): fix(ios): resize the barcode scanner view when the device orientation changes

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): fix(ios): update `GoogleMLKit` pods to version `6.0.0`

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): fix(ios): use queue for synchronizing the session configuration and start operations of the `scan(...)` method

- [`744d4572de0561992ddff7e0f52742b31efb7ec4`](https://github.com/capawesome-team/capacitor-mlkit/commit/744d4572de0561992ddff7e0f52742b31efb7ec4) ([#233](https://github.com/capawesome-team/capacitor-mlkit/pull/233)): fix(ios): destroy the preview view when the scan stops

## 7.0.0-next.3

### Major Changes

- [`e392fb7`](https://github.com/capawesome-team/capacitor-mlkit/commit/e392fb72b312452d56665e60249dbbcc48460f2a) ([#221](https://github.com/capawesome-team/capacitor-mlkit/pull/221)): feat: add option for image resolution

### Patch Changes

- [`dd12ea8`](https://github.com/capawesome-team/capacitor-mlkit/commit/dd12ea8b8f5906f0ab56f3c1672d09e5a48426bb) ([#224](https://github.com/capawesome-team/capacitor-mlkit/pull/224)): fix(ios): resize the barcode scanner view when the device orientation changes

## 7.0.0-next.2

### Minor Changes

- [`c0c29b9`](https://github.com/capawesome-team/capacitor-mlkit/commit/c0c29b9326a59814134dd8080f3fffc72f0ee502) ([#206](https://github.com/capawesome-team/capacitor-mlkit/pull/206)): feat: support all barcode types

* [`6a73faf`](https://github.com/capawesome-team/capacitor-mlkit/commit/6a73faffcc9da148fcd49ed12dd7fdffd1bba3e7) ([#210](https://github.com/capawesome-team/capacitor-mlkit/pull/210)): feat: add compatibility for the Torch plugin

## 7.0.0-next.1

### Major Changes

- [`257ef27`](https://github.com/capawesome-team/capacitor-mlkit/commit/257ef27371cb3e401490024dde19fcf6ed5e601a) ([#202](https://github.com/capawesome-team/capacitor-mlkit/pull/202)): fix(ios): update `GoogleMLKit` pods to version `7.0.0`

## 7.0.0-next.0

### Patch Changes

- [`2901e1b`](https://github.com/capawesome-team/capacitor-mlkit/commit/2901e1b0a1a952f91c70b8824b468eba60b7444d) ([#179](https://github.com/capawesome-team/capacitor-mlkit/pull/179)): fix(ios): update `GoogleMLKit` pods to version `6.0.0`

## 6.2.0

### Minor Changes

- [`fa76d3c`](https://github.com/capawesome-team/capacitor-mlkit/commit/fa76d3c0eafa1c60143421caa04f3c553401c87f) ([#195](https://github.com/capawesome-team/capacitor-mlkit/pull/195)): feat: add `barcodesScanned` listener

* [`c3672b4`](https://github.com/capawesome-team/capacitor-mlkit/commit/c3672b47e3e6f9f190bd432e9518aae0f87c302f): feat: vote system

### Patch Changes

- [`a0198b6`](https://github.com/capawesome-team/capacitor-mlkit/commit/a0198b6844a7200ccc6a3303700a30f43b680293) ([#188](https://github.com/capawesome-team/capacitor-mlkit/pull/188)): fix(ios): add delay before starting camera session

## 6.1.0

### Minor Changes

- [`79011e7`](https://github.com/capawesome-team/capacitor-mlkit/commit/79011e7fa310f2a275179d6179d89c3ea0324150) ([#150](https://github.com/capawesome-team/capacitor-mlkit/pull/150)): feat(ios): update `GoogleMLKit` dependencies to `5.0.0`

## 6.0.0

### Major Changes

- [`bfcfaff`](https://github.com/capawesome-team/capacitor-mlkit/commit/bfcfaff900218f19b2b6bdfa27e940b02d451b24) ([#134](https://github.com/capawesome-team/capacitor-mlkit/pull/134)): chore(deps): update Android SDKs

* [`13a86f9`](https://github.com/capawesome-team/capacitor-mlkit/commit/13a86f9377d053ab29fe90b3ea059e95f3c39938): feat: update to Capacitor 6

### Patch Changes

- [`cb63726`](https://github.com/capawesome-team/capacitor-mlkit/commit/cb63726e4a7c21822d13faa6987abfc169f733af) ([#138](https://github.com/capawesome-team/capacitor-mlkit/pull/138)): fix(android): enable the databinding library

* [`a86df95`](https://github.com/capawesome-team/capacitor-mlkit/commit/a86df95af16c3fe64922795ce15668e882f596e8) ([#145](https://github.com/capawesome-team/capacitor-mlkit/pull/145)): fix(android): invalid `progress` values

## 5.4.0

### Minor Changes

- [`2b390c1`](https://github.com/capawesome-team/capacitor-mlkit/commit/2b390c126fccf6e5d71772153c38bd81d27854c4) ([#112](https://github.com/capawesome-team/capacitor-mlkit/pull/112)): feat: zoom functionality

### Patch Changes

- [`c297f7e`](https://github.com/capawesome-team/capacitor-mlkit/commit/c297f7e531c978ea946cd7f152e8cdf569b0695d): fix(ios): `readBarcodesFromImage(...)` does not resolve

* [`4ca54ae`](https://github.com/capawesome-team/capacitor-mlkit/commit/4ca54ae5ef517db0f6794e14ab29958eb3ad6731) ([#128](https://github.com/capawesome-team/capacitor-mlkit/pull/128)): fix(ios): incorrect coordinate calculation in landscape mode

- [`454bad4`](https://github.com/capawesome-team/capacitor-mlkit/commit/454bad459b2cec0d3c0316cb20ad9638b0f98714) ([#127](https://github.com/capawesome-team/capacitor-mlkit/pull/127)): fix(ios): incorrect coordinate calculation

## 5.3.0

## 5.2.0

## 5.1.0

## 5.0.3

### Patch Changes

- [`a8e355f`](https://github.com/capawesome-team/capacitor-mlkit/commit/a8e355f3d8b2c83578f29fdaa39ca3e2d68d4917) ([#44](https://github.com/capawesome-team/capacitor-mlkit/pull/44)): fix(android): `scan failed` on some devices

## 5.0.2

### Patch Changes

- [`bf5b3bd`](https://github.com/capawesome-team/capacitor-mlkit/commit/bf5b3bde4c1f11b8930944bcc73832afd6abc820) ([#50](https://github.com/capawesome-team/capacitor-mlkit/pull/50)): fix(ios): resolve the `startScan(...)` method

## 5.0.1

### Patch Changes

- [`167da98`](https://github.com/capawesome-team/capacitor-mlkit/commit/167da98656f2f9369a2d70e658f572dc1b22ec9a) ([#40](https://github.com/capawesome-team/capacitor-mlkit/pull/40)): fix(ios): Cocoapods dependency conflicts with Firebase

## 5.0.0

### Major Changes

- [`7d2236d`](https://github.com/capawesome-team/capacitor-mlkit/commit/7d2236da9b246559823e43d75e6b2073508c4b8a) ([#30](https://github.com/capawesome-team/capacitor-mlkit/pull/30)): feat!: update to Capacitor 5

* [`6f9585b`](https://github.com/capawesome-team/capacitor-mlkit/commit/6f9585b0960338c15a25c7331b7ae89227b02adb) ([#35](https://github.com/capawesome-team/capacitor-mlkit/pull/35)): fix!: improve `cornerPoints` calculation

### Patch Changes

- [`a77946f`](https://github.com/capawesome-team/capacitor-mlkit/commit/a77946f23adbc46ea4be6dce323ebe4f5b8bac8f): fix(ios): `scan(...)` method does not detect any barcodes

* [`3261833`](https://github.com/capawesome-team/capacitor-mlkit/commit/326183314ccce0ea9837a604f2a5a39cee50521f): fix(android): `readBarcodesFromImage(...)` throws a null exception

## 0.0.3

### Patch Changes

- [`4cea18a`](https://github.com/capawesome-team/capacitor-mlkit/commit/4cea18a63ed74c653dcc015ab58ee3fe4f0f778a): fix(ios): add missing `openSettings` implementation

* [`e8c2f54`](https://github.com/capawesome-team/capacitor-mlkit/commit/e8c2f5427ce9faecafd17ee5ce98da1568656b17): feat: request permissions on scan

- [`a1a805b`](https://github.com/capawesome-team/capacitor-mlkit/commit/a1a805b39d53a77b4acc45b9d67413237a46fa37): fix(ios): wrong error messages

## 0.0.2

### Patch Changes

- [`aecc82a`](https://github.com/capawesome-team/capacitor-mlkit/commit/aecc82ac421ef689f3e5896ea0317c09f48db722) ([#18](https://github.com/capawesome-team/capacitor-mlkit/pull/18)): 🎉 Initial release
