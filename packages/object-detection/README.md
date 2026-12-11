# Capacitor ML Kit Object Detection Plugin

Unofficial Capacitor plugin for [ML Kit Object Detection and Tracking](https://developers.google.com/ml-kit/vision/object-detection).[^1]

<div class="capawesome-z29o10a">
  <a href="https://capawesome.io/" target="_blank">
    <img alt="Ship a fix in one command with Capawesome Cloud Live Updates, no store review" src="https://capawesome.io/assets/banners/cloud-ship-a-fix-in-one-command.png" />
  </a>
</div>

## Use Cases

The Object Detection plugin is typically used whenever an app needs to locate and classify the prominent objects in an image, for example:

- **Visual search**: Let users draw a box around an object in a photo and search for similar products.
- **Content categorization**: Automatically tag images by the objects they contain (fashion goods, food, plants, and more).
- **Image cropping**: Use the bounding box of the most prominent object to automatically crop or focus an image.
- **Inventory management**: Detect and count objects in a photo to support cataloging workflows.

## Compatibility

| Plugin Version | Capacitor Version | Status         |
| -------------- | ----------------- | -------------- |
| 9.x.x          | >=9.x.x           | Active support |
| 8.x.x          | 8.x.x             | Deprecated     |

## Installation

You can use our **AI-Assisted Setup** to install the plugin.
Paste the following prompt into your AI tool:

```
Install the `@capacitor-mlkit/object-detection` plugin in this project, following https://capawesome.io/docs/sdks/capacitor/mlkit/object-detection.md. Use the plugin version that fits my Capacitor version. If you cannot run commands, read that page and give me the steps to do it myself.
```

If you prefer **Manual Setup**, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capacitor-mlkit/object-detection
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

- `MLKitObjectDetectionResources.bundle`
- `MLKitObjectDetectionCommonResources.bundle`

Download each bundle as a zip file from the [release page of google-mlkit-swiftpm](https://github.com/d-date/google-mlkit-swiftpm/releases/tag/9.0.4) and unzip it. Then add the bundles to your app target in Xcode, so that they are listed under **Build Phases** > **Copy Bundle Resources**.

## Configuration

No configuration required for this plugin.

## Demo

A working example can be found here: [robingenz/capacitor-mlkit-plugin-demo](https://github.com/robingenz/capacitor-mlkit-plugin-demo)

## Usage

The following example shows how to detect objects in an image.

### Detect objects in an image

Detect objects in an image at a local path. You can optionally enable classification and the detection of multiple objects. Only available on Android and iOS:

```typescript
import { ObjectDetection } from '@capacitor-mlkit/object-detection';

const processImage = async () => {
  const { detectedObjects } = await ObjectDetection.processImage({
    path: 'path/to/image.jpg',
    shouldEnableClassification: true,
    shouldEnableMultipleObjects: true,
  });
  return detectedObjects;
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

Detects objects in the supplied image.

Each detected object is localized with a bounding box and, if classification
is enabled, labeled with one of five coarse categories.

Only available on Android and iOS.

| Param         | Type                                                                |
| ------------- | ------------------------------------------------------------------- |
| **`options`** | <code><a href="#processimageoptions">ProcessImageOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#processimageresult">ProcessImageResult</a>&gt;</code>

**Since:** 8.2.0

--------------------


### Interfaces


#### ProcessImageResult

| Prop                  | Type                          | Description           | Since |
| --------------------- | ----------------------------- | --------------------- | ----- |
| **`detectedObjects`** | <code>DetectedObject[]</code> | The detected objects. | 8.2.0 |


#### DetectedObject

Represents an object detected in an image.

| Prop              | Type                                  | Description                                                                                          | Since |
| ----------------- | ------------------------------------- | ---------------------------------------------------------------------------------------------------- | ----- |
| **`boundingBox`** | <code><a href="#rect">Rect</a></code> | The bounding box of the detected object.                                                             | 8.2.0 |
| **`trackingId`**  | <code>number</code>                   | The tracking identifier of the detected object. Only set when the object is detected in stream mode. | 8.2.0 |
| **`labels`**      | <code>ObjectLabel[]</code>            | The labels of the detected object. The list is empty if classification is disabled.                  | 8.2.0 |


#### Rect

Represents a rectangle.

| Prop         | Type                | Description                                       | Since |
| ------------ | ------------------- | ------------------------------------------------- | ----- |
| **`left`**   | <code>number</code> | The left coordinate of the rectangle in pixels.   | 8.2.0 |
| **`top`**    | <code>number</code> | The top coordinate of the rectangle in pixels.    | 8.2.0 |
| **`right`**  | <code>number</code> | The right coordinate of the rectangle in pixels.  | 8.2.0 |
| **`bottom`** | <code>number</code> | The bottom coordinate of the rectangle in pixels. | 8.2.0 |


#### ObjectLabel

Represents a label of a detected object.

| Prop             | Type                | Description                                                         | Since |
| ---------------- | ------------------- | ------------------------------------------------------------------- | ----- |
| **`index`**      | <code>number</code> | The index of the label.                                             | 8.2.0 |
| **`text`**       | <code>string</code> | The text of the label (e.g. `Food`). The text is always in English. | 8.2.0 |
| **`confidence`** | <code>number</code> | The confidence of the label. The value is between `0.0` and `1.0`.  | 8.2.0 |


#### ProcessImageOptions

| Prop                              | Type                 | Description                                                                                                                                                                     | Default            | Since |
| --------------------------------- | -------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------ | ----- |
| **`path`**                        | <code>string</code>  | The local path to the image file.                                                                                                                                               |                    | 8.2.0 |
| **`shouldEnableClassification`**  | <code>boolean</code> | Whether to classify the detected objects into coarse categories. Classification returns only five coarse categories (`Fashion good`, `Food`, `Home good`, `Place` and `Plant`). | <code>false</code> | 8.2.0 |
| **`shouldEnableMultipleObjects`** | <code>boolean</code> | Whether to detect multiple objects instead of only the most prominent one. When enabled, up to five objects are detected.                                                       | <code>false</code> | 8.2.0 |

</docgen-api>

## FAQ

### Which platforms are supported by this plugin?

The `processImage(...)` method is only available on Android and iOS. The Web platform is not supported by the underlying ML Kit Object Detection SDK.

### Which model does the plugin use?

The plugin uses the base object detection and tracking model, which is bundled with the app. Custom TensorFlow Lite classifier models are currently not supported.

### Which categories does classification return?

When `shouldEnableClassification` is enabled, the base model classifies detected objects into only five coarse categories: `Fashion good`, `Food`, `Home good`, `Place`, and `Plant`. Any object that does not fall into one of these categories receives no label.

### Why is the `trackingId` not set?

The plugin processes still images in single-image mode, where objects are not tracked across frames. The `trackingId` is therefore not set. It is only populated when objects are detected in stream mode, which is not supported by this plugin.

### Can I use this plugin with Ionic, React, Vue or Angular?

Yes, the plugin is framework-agnostic. It works in any Capacitor app regardless of the web framework, including Ionic with Angular, React, or Vue, as well as plain JavaScript projects.

## Related Plugins

- [ML Kit Barcode Scanning](https://capawesome.io/docs/sdks/capacitor/mlkit/barcode-scanning/): Scan barcodes with ML Kit Barcode Scanning.
- [ML Kit Face Detection](https://capawesome.io/docs/sdks/capacitor/mlkit/face-detection/): Detect faces in images with ML Kit Face Detection.
- [ML Kit Image Labeling](https://capawesome.io/docs/sdks/capacitor/mlkit/image-labeling/): Detect labels in images with ML Kit Image Labeling.

## Terms & Privacy

This plugin uses the [Google ML Kit](https://developers.google.com/ml-kit):

- [Terms & Privacy](https://developers.google.com/ml-kit/terms)
- [Android Data Disclosure](https://developers.google.com/ml-kit/android-data-disclosure)
- [iOS Data Disclosure](https://developers.google.com/ml-kit/ios-data-disclosure)

## Newsletter

Stay up to date with the latest news and updates about the Capawesome, Capacitor, and Ionic ecosystem by subscribing to our [Capawesome Newsletter](https://cloud.capawesome.io/newsletter/).

## Changelog

See [CHANGELOG.md](https://github.com/capawesome-team/capacitor-mlkit/blob/main/packages/object-detection/CHANGELOG.md).

## License

See [LICENSE](https://github.com/capawesome-team/capacitor-mlkit/blob/main/packages/object-detection/LICENSE).

[^1]: This project is not affiliated with, endorsed by, sponsored by, or approved by Google LLC or any of their affiliates or subsidiaries.
