# Capacitor ML Kit Image Labeling Plugin

Unofficial Capacitor plugin for [ML Kit Image Labeling](https://developers.google.com/ml-kit/vision/image-labeling).[^1]

<div class="capawesome-z29o10a">
  <a href="https://capawesome.io/" target="_blank">
    <img alt="Try Capawesome Cloud free for 14 days — iOS builds without a Mac" src="https://capawesome.io/assets/banners/cloud-free-trial-capacitor-apps.png" />
  </a>
</div>

## Use Cases

The Image Labeling plugin is typically used whenever an app needs to understand the content of an image, for example:

- **Content categorization**: Automatically tag and organize photos by the objects, places, or activities they contain.
- **Accessibility**: Generate descriptive labels for images to support screen readers and other assistive technologies.
- **Content moderation**: Detect the presence of certain objects or scenes before an image is published.
- **Search and discovery**: Make an image library searchable by the labels detected in each image.

## Compatibility

| Plugin Version | Capacitor Version | Status         |
| -------------- | ----------------- | -------------- |
| 9.x.x          | >=9.x.x           | Active support |
| 8.x.x          | 8.x.x             | Deprecated     |

## Installation

You can use our **AI-Assisted Setup** to install the plugin.
Paste the following prompt into your AI tool:

```
Install the `@capacitor-mlkit/image-labeling` plugin in this project, following https://capawesome.io/docs/sdks/capacitor/mlkit/image-labeling.md. Use the plugin version that fits my Capacitor version. If you cannot run commands, read that page and give me the steps to do it myself.
```

If you prefer **Manual Setup**, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capacitor-mlkit/image-labeling
npx cap sync
```

### iOS

#### CocoaPods

CocoaPods is the supported way to use this plugin on iOS, because Google ships ML Kit only for CocoaPods. Capacitor creates new iOS projects with Swift Package Manager (SPM) by default, so add the iOS platform with CocoaPods:

```bash
npx cap add ios --packagemanager CocoaPods
```

#### Swift Package Manager

> [!WARNING]
> Support for Swift Package Manager is experimental. Google ships no Swift packages for ML Kit. With Swift Package Manager this plugin loads ML Kit from [google-mlkit-swiftpm](https://github.com/d-date/google-mlkit-swiftpm), an unofficial community package. It is not from Google and not from us. Its binaries are rebuilt and changed by a third party and may stop working at any time. Use CocoaPods if you need a supported setup.

Add the following resource bundles to your app:

- `MLKitImageLabelingResources.bundle`
- `MLKitObjectDetectionCommonResources.bundle`

Download each bundle as a zip file from the [release page of google-mlkit-swiftpm](https://github.com/d-date/google-mlkit-swiftpm/releases/tag/9.0.4) and unzip it. Then add the bundles to your app target in Xcode, so that they are listed under **Build Phases** > **Copy Bundle Resources**.

## Configuration

No configuration required for this plugin.

## Demo

A working example can be found here: [robingenz/capacitor-mlkit-plugin-demo](https://github.com/robingenz/capacitor-mlkit-plugin-demo)

## Usage

The following example shows how to detect labels in an image.

### Detect labels in an image

Detect labels in an image at a local path. You can configure the confidence threshold to control which labels are returned. Only available on Android and iOS:

```typescript
import { ImageLabeling } from '@capacitor-mlkit/image-labeling';

const processImage = async () => {
  const { labels } = await ImageLabeling.processImage({
    path: 'path/to/image.jpg',
    confidenceThreshold: 0.5,
  });
  return labels;
};
```

## API

<docgen-index>

* [`processImage(...)`](#processimage)
* [Interfaces](#interfaces)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### processImage(...)

```typescript
processImage(options: ProcessImageOptions) => Promise<ProcessImageResult>
```

Detects labels in the supplied image.

Labels can describe objects, locations, activities, animal species, products and more.

Only available on Android and iOS.

| Param         | Type                                                                |
| ------------- | ------------------------------------------------------------------- |
| **`options`** | <code><a href="#processimageoptions">ProcessImageOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#processimageresult">ProcessImageResult</a>&gt;</code>

**Since:** 8.2.0

--------------------


### Interfaces


#### ProcessImageResult

| Prop         | Type                      | Description          | Since |
| ------------ | ------------------------- | -------------------- | ----- |
| **`labels`** | <code>ImageLabel[]</code> | The detected labels. | 8.2.0 |


#### ImageLabel

Represents a label detected in an image.

| Prop             | Type                | Description                                                            | Since |
| ---------------- | ------------------- | ---------------------------------------------------------------------- | ----- |
| **`index`**      | <code>number</code> | The index of the label within the model.                               | 8.2.0 |
| **`text`**       | <code>string</code> | The text of the label (e.g. `Bicycle`). The text is always in English. | 8.2.0 |
| **`confidence`** | <code>number</code> | The confidence of the label. The value is between `0.0` and `1.0`.     | 8.2.0 |


#### ProcessImageOptions

| Prop                      | Type                | Description                                                                                                                                                         | Default          | Since |
| ------------------------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------- | ----- |
| **`path`**                | <code>string</code> | The local path to the image file.                                                                                                                                   |                  | 8.2.0 |
| **`confidenceThreshold`** | <code>number</code> | The confidence threshold for the labels. Only labels with a confidence greater than or equal to this value are returned. The value must be between `0.0` and `1.0`. | <code>0.5</code> | 8.2.0 |

</docgen-api>

## FAQ

### Which platforms are supported by this plugin?

The `processImage(...)` method is only available on Android and iOS. The Web platform is not supported by the underlying ML Kit Image Labeling SDK.

### Which model does the plugin use?

The plugin uses the base image labeling model, which is bundled with the app and can recognize more than 400 labels covering objects, places, activities, animal species, products, and more. Custom TensorFlow Lite models are currently not supported.

### What does the confidence threshold do?

The `confidenceThreshold` option controls which labels are returned. Only labels with a confidence greater than or equal to the threshold are included in the result. The value must be between `0.0` and `1.0` and defaults to `0.5`.

### In which language are the labels returned?

The label text is always returned in English. Use the `index` property of a label together with your own localized lookup table if you need translated labels.

### Can I use this plugin with Ionic, React, Vue or Angular?

Yes, the plugin is framework-agnostic. It works in any Capacitor app regardless of the web framework, including Ionic with Angular, React, or Vue, as well as plain JavaScript projects.

## Related Plugins

- [ML Kit Barcode Scanning](https://capawesome.io/docs/sdks/capacitor/mlkit/barcode-scanning/): Scan barcodes with ML Kit Barcode Scanning.
- [ML Kit Face Detection](https://capawesome.io/docs/sdks/capacitor/mlkit/face-detection/): Detect faces in images with ML Kit Face Detection.
- [ML Kit Subject Segmentation](https://capawesome.io/docs/sdks/capacitor/mlkit/subject-segmentation/): Separate subjects from the background with ML Kit Subject Segmentation.
- [ML Kit Text Recognition](https://capawesome.io/docs/sdks/capacitor/mlkit/text-recognition/): Recognize text in images alongside general image labels.

## Terms & Privacy

This plugin uses the [Google ML Kit](https://developers.google.com/ml-kit):

- [Terms & Privacy](https://developers.google.com/ml-kit/terms)
- [Android Data Disclosure](https://developers.google.com/ml-kit/android-data-disclosure)
- [iOS Data Disclosure](https://developers.google.com/ml-kit/ios-data-disclosure)

## Newsletter

Stay up to date with the latest news and updates about the Capawesome, Capacitor, and Ionic ecosystem by subscribing to our [Capawesome Newsletter](https://cloud.capawesome.io/newsletter/).

## Changelog

See [CHANGELOG.md](https://github.com/capawesome-team/capacitor-mlkit/blob/main/packages/image-labeling/CHANGELOG.md).

## License

See [LICENSE](https://github.com/capawesome-team/capacitor-mlkit/blob/main/packages/image-labeling/LICENSE).

[^1]: This project is not affiliated with, endorsed by, sponsored by, or approved by Google LLC or any of their affiliates or subsidiaries.
