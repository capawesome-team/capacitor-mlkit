# Capacitor ML Kit Translation Plugin

Unofficial Capacitor plugin for [ML Kit Translation](https://developers.google.com/ml-kit/language/translation).[^1]

<div class="capawesome-z29o10a">
  <a href="https://capawesome.io/" target="_blank">
    <img alt="Ship a fix in one command with Capawesome Cloud Live Updates, no store review" src="https://capawesome.io/assets/banners/cloud-ship-a-fix-in-one-command.png" />
  </a>
</div>

## Use Cases

The Translation plugin is typically used to translate text directly on the device, for example:

- **Chat translation**: Translate incoming messages into the language of the user.
- **Content translation**: Let users translate user-generated content such as comments, reviews, or posts.
- **Offline translation**: Download language models in advance so users can translate text without an internet connection.
- **Travel apps**: Help travelers translate text on the go, even when roaming without a data connection.

## Compatibility

| Plugin Version | Capacitor Version | Status         |
| -------------- | ----------------- | -------------- |
| 9.x.x          | >=9.x.x           | Active support |
| 8.x.x          | 8.x.x             | Deprecated     |
| 7.x.x          | 7.x.x             | Deprecated     |
| 6.x.x          | 6.x.x             | Deprecated     |
| 5.x.x          | 5.x.x             | Deprecated     |

## Installation

You can use our **AI-Assisted Setup** to install the plugin.
Paste the following prompt into your AI tool:

```
Install the `@capacitor-mlkit/translation` plugin in this project, following https://capawesome.io/docs/sdks/capacitor/mlkit/translation.md. Use the plugin version that fits my Capacitor version. If you cannot run commands, read that page and give me the steps to do it myself.
```

If you prefer **Manual Setup**, install the plugin by running the following commands and follow the platform-specific instructions below:

```bash
npm install @capacitor-mlkit/translation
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

Add the following resource bundle to your app:

- `MLKitTranslate_resource.bundle`

Download the bundle as a zip file from the [release page of google-mlkit-swiftpm](https://github.com/d-date/google-mlkit-swiftpm/releases/tag/9.0.4) and unzip it. Then add the bundle to your app target in Xcode, so that it is listed under **Build Phases** > **Copy Bundle Resources**.

## Configuration

No configuration required for this plugin.

## Demo

A working example can be found here: [robingenz/capacitor-mlkit-plugin-demo](https://github.com/robingenz/capacitor-mlkit-plugin-demo)

## Usage

The following examples show how to translate a text, download a language model, list the downloaded language models, and delete a downloaded language model.

### Translate a text

Use the `translate(...)` method to translate a text from a source language to a target language. If the language model for the given languages is not downloaded yet, it will be downloaded automatically, which may take some time. Only available on Android and iOS:

```typescript
import { Translation, Language } from '@capacitor-mlkit/translation';

const translate = async () => {
  const { text } = await Translation.translate({
    text: 'Good morning!',
    sourceLanguage: Language.English,
    targetLanguage: Language.German,
  });
  return text;
};
```

### Download a language model

Download a language model in advance to enable offline translation. Language models are around 30MB in size, so be sure to only download the models you need and only download them using a WiFi connection unless the user has specified otherwise. Only available on Android and iOS:

```typescript
import { Translation, Language } from '@capacitor-mlkit/translation';

const downloadModel = async () => {
  await Translation.downloadModel({
    language: Language.English,
  });
};
```

### List the downloaded language models

Get the languages for which a model has already been downloaded to the device. Only available on Android and iOS:

```typescript
import { Translation } from '@capacitor-mlkit/translation';

const getDownloadedModels = async () => {
  const { languages } = await Translation.getDownloadedModels();
  return languages;
};
```

### Delete a downloaded language model

Delete the language model for a given language, for example to free up storage space on the device. Only available on Android and iOS:

```typescript
import { Translation, Language } from '@capacitor-mlkit/translation';

const deleteDownloadedModel = async () => {
  await Translation.deleteDownloadedModel({
    language: Language.English,
  });
};
```

## API

<docgen-index>

* [`deleteDownloadedModel(...)`](#deletedownloadedmodel)
* [`downloadModel(...)`](#downloadmodel)
* [`getDownloadedModels()`](#getdownloadedmodels)
* [`translate(...)`](#translate)
* [Interfaces](#interfaces)
* [Enums](#enums)

</docgen-index>

<docgen-api>
<!--Update the source file JSDoc comments and rerun docgen to update the docs below-->

### deleteDownloadedModel(...)

```typescript
deleteDownloadedModel(options: DeleteDownloadedModelOptions) => Promise<void>
```

Delete the language model for the given language.

Only available on Android and iOS.

| Param         | Type                                                                                  |
| ------------- | ------------------------------------------------------------------------------------- |
| **`options`** | <code><a href="#deletedownloadedmodeloptions">DeleteDownloadedModelOptions</a></code> |

**Since:** 0.0.1

--------------------


### downloadModel(...)

```typescript
downloadModel(options: DownloadModel) => Promise<void>
```

Download a language model for offline translation.

Language models are around 30MB in size, so be sure to only download the models you need
and only download them using a WiFi connection unless the user has specified otherwise.

Only available on Android and iOS.

| Param         | Type                                                    |
| ------------- | ------------------------------------------------------- |
| **`options`** | <code><a href="#downloadmodel">DownloadModel</a></code> |

**Since:** 0.0.1

--------------------


### getDownloadedModels()

```typescript
getDownloadedModels() => Promise<GetDownloadedModelsResult>
```

Get the languages for which a model has been downloaded.

Only available on Android and iOS.

**Returns:** <code>Promise&lt;<a href="#getdownloadedmodelsresult">GetDownloadedModelsResult</a>&gt;</code>

**Since:** 0.0.1

--------------------


### translate(...)

```typescript
translate(options: TranslateOptions) => Promise<TranslateResult>
```

Translate the given text.

If the language model for the given source and target languages is not downloaded,
it will be downloaded automatically which may take some time.
If you want to avoid this, use the `downloadModel(...)` method to download the model first.

Only available on Android and iOS.

| Param         | Type                                                          |
| ------------- | ------------------------------------------------------------- |
| **`options`** | <code><a href="#translateoptions">TranslateOptions</a></code> |

**Returns:** <code>Promise&lt;<a href="#translateresult">TranslateResult</a>&gt;</code>

**Since:** 0.0.1

--------------------


### Interfaces


#### DeleteDownloadedModelOptions

| Prop           | Type                                          | Description                                 | Since |
| -------------- | --------------------------------------------- | ------------------------------------------- | ----- |
| **`language`** | <code><a href="#language">Language</a></code> | The language for which to delete the model. | 0.0.1 |


#### DownloadModel

| Prop           | Type                                          | Description                             | Since |
| -------------- | --------------------------------------------- | --------------------------------------- | ----- |
| **`language`** | <code><a href="#language">Language</a></code> | The language to download the model for. | 0.0.1 |


#### GetDownloadedModelsResult

| Prop            | Type                    | Description                                          |
| --------------- | ----------------------- | ---------------------------------------------------- |
| **`languages`** | <code>Language[]</code> | The languages for which a model has been downloaded. |


#### TranslateResult

| Prop       | Type                | Description          | Since |
| ---------- | ------------------- | -------------------- | ----- |
| **`text`** | <code>string</code> | The translated text. | 0.0.1 |


#### TranslateOptions

| Prop                 | Type                                          | Description                                                                                                                            | Since |
| -------------------- | --------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------- | ----- |
| **`text`**           | <code>string</code>                           | The text to translate.                                                                                                                 | 0.0.1 |
| **`sourceLanguage`** | <code><a href="#language">Language</a></code> | The source language of the text. If you don't know the source language, you can use the `Language Identification` plugin to detect it. | 0.0.1 |
| **`targetLanguage`** | <code><a href="#language">Language</a></code> | The target language to translate the text to.                                                                                          | 0.0.1 |


### Enums


#### Language

| Members          | Value             | Since |
| ---------------- | ----------------- | ----- |
| **`Afrikaans`**  | <code>'af'</code> | 0.0.1 |
| **`Arabic`**     | <code>'ar'</code> | 0.0.1 |
| **`Belarusian`** | <code>'be'</code> | 0.0.1 |
| **`Bulgarian`**  | <code>'bg'</code> | 0.0.1 |
| **`Bengali`**    | <code>'bn'</code> | 0.0.1 |
| **`Catalan`**    | <code>'ca'</code> | 0.0.1 |
| **`Czech`**      | <code>'cs'</code> | 0.0.1 |
| **`Welsh`**      | <code>'cy'</code> | 0.0.1 |
| **`Danish`**     | <code>'da'</code> | 0.0.1 |
| **`German`**     | <code>'de'</code> | 0.0.1 |
| **`Greek`**      | <code>'el'</code> | 0.0.1 |
| **`English`**    | <code>'en'</code> | 0.0.1 |
| **`Esperanto`**  | <code>'eo'</code> | 0.0.1 |
| **`Spanish`**    | <code>'es'</code> | 0.0.1 |
| **`Estonian`**   | <code>'et'</code> | 0.0.1 |
| **`Persian`**    | <code>'fa'</code> | 0.0.1 |
| **`Finnish`**    | <code>'fi'</code> | 0.0.1 |
| **`French`**     | <code>'fr'</code> | 0.0.1 |
| **`Irish`**      | <code>'ga'</code> | 0.0.1 |
| **`Galician`**   | <code>'gl'</code> | 0.0.1 |
| **`Gujarati`**   | <code>'gu'</code> | 0.0.1 |
| **`Hebrew`**     | <code>'he'</code> | 0.0.1 |
| **`Hindi`**      | <code>'hi'</code> | 0.0.1 |
| **`Croatian`**   | <code>'hr'</code> | 0.0.1 |
| **`Haitian`**    | <code>'ht'</code> | 0.0.1 |
| **`Hungarian`**  | <code>'hu'</code> | 0.0.1 |
| **`Indonesian`** | <code>'id'</code> | 0.0.1 |
| **`Icelandic`**  | <code>'is'</code> | 0.0.1 |
| **`Italian`**    | <code>'it'</code> | 0.0.1 |
| **`Japanese`**   | <code>'ja'</code> | 0.0.1 |
| **`Georgian`**   | <code>'ka'</code> | 0.0.1 |
| **`Kannada`**    | <code>'kn'</code> | 0.0.1 |
| **`Korean`**     | <code>'ko'</code> | 0.0.1 |
| **`Lithuanian`** | <code>'lt'</code> | 0.0.1 |
| **`Latvian`**    | <code>'lv'</code> | 0.0.1 |
| **`Macedonian`** | <code>'mk'</code> | 0.0.1 |
| **`Marathi`**    | <code>'mr'</code> | 0.0.1 |
| **`Malay`**      | <code>'ms'</code> | 0.0.1 |
| **`Maltese`**    | <code>'mt'</code> | 0.0.1 |
| **`Dutch`**      | <code>'nl'</code> | 0.0.1 |
| **`Norwegian`**  | <code>'no'</code> | 0.0.1 |
| **`Polish`**     | <code>'pl'</code> | 0.0.1 |
| **`Portuguese`** | <code>'pt'</code> | 0.0.1 |
| **`Romanian`**   | <code>'ro'</code> | 0.0.1 |
| **`Russian`**    | <code>'ru'</code> | 0.0.1 |
| **`Slovak`**     | <code>'sk'</code> | 0.0.1 |
| **`Slovenian`**  | <code>'sl'</code> | 0.0.1 |
| **`Albanian`**   | <code>'sq'</code> | 0.0.1 |
| **`Swedish`**    | <code>'sv'</code> | 0.0.1 |
| **`Swahili`**    | <code>'sw'</code> | 0.0.1 |
| **`Tamil`**      | <code>'ta'</code> | 0.0.1 |
| **`Telugu`**     | <code>'te'</code> | 0.0.1 |
| **`Thai`**       | <code>'th'</code> | 0.0.1 |
| **`Tagalog`**    | <code>'tl'</code> | 0.0.1 |
| **`Turkish`**    | <code>'tr'</code> | 0.0.1 |
| **`Ukrainian`**  | <code>'uk'</code> | 0.0.1 |
| **`Urdu`**       | <code>'ur'</code> | 0.0.1 |
| **`Vietnamese`** | <code>'vi'</code> | 0.0.1 |
| **`Chinese`**    | <code>'zh'</code> | 0.0.1 |

</docgen-api>

## FAQ

### Which platforms are supported by this plugin?

The plugin is available on Android and iOS. All methods are only available on Android and iOS, so there is no web implementation.

### Which languages are supported?

The plugin supports more than 50 languages, including English, German, Spanish, French, Chinese, and Japanese. See the `Language` enum in the [API](#api) section for the complete list.

### Does the translation work offline?

Yes, the translation is performed on the device using downloaded language models. Use the `downloadModel(...)` method to download a language model in advance, for example while the device is connected to a WiFi network. Otherwise, the model is downloaded automatically on the first call to `translate(...)`, which may take some time.

### How much storage do the language models require?

Language models are around 30MB in size, so be sure to only download the models you need. You can delete a model that is no longer needed using the `deleteDownloadedModel(...)` method.

### What if I don't know the source language of the text?

The `translate(...)` method requires a source language. You can use the ML Kit Language Identification plugin to detect the language of a text before translating it.

### Can I install this plugin using Swift Package Manager?

Yes, but support for Swift Package Manager is experimental. CocoaPods is the supported way. See the [Swift Package Manager](#swift-package-manager) section.

## Related Plugins

- [Speech Recognition](https://capawesome.io/docs/sdks/capacitor/speech-recognition/): Transcribe speech into text, for example to translate it afterwards.
- [Speech Synthesis](https://capawesome.io/docs/sdks/capacitor/speech-synthesis/): Synthesize speech from text, for example to read translated text aloud.
- [App Language](https://capawesome.io/docs/sdks/capacitor/app-language/): Manage the app's own language override, independent of the device language.
- [ML Kit Entity Extraction](https://capawesome.io/docs/sdks/capacitor/mlkit/entity-extraction/): Extract entities such as addresses and dates from text before or after translating it.

## Terms & Privacy

This plugin uses the [Google ML Kit](https://developers.google.com/ml-kit):

- [Terms & Privacy](https://developers.google.com/ml-kit/terms)
- [Android Data Disclosure](https://developers.google.com/ml-kit/android-data-disclosure)
- [iOS Data Disclosure](https://developers.google.com/ml-kit/ios-data-disclosure)

## Newsletter

Stay up to date with the latest news and updates about the Capawesome, Capacitor, and Ionic ecosystem by subscribing to our [Capawesome Newsletter](https://cloud.capawesome.io/newsletter/).

## Changelog

See [CHANGELOG.md](https://github.com/capawesome-team/capacitor-mlkit/blob/main/packages/translation/CHANGELOG.md).

## License

See [LICENSE](https://github.com/capawesome-team/capacitor-mlkit/blob/main/packages/translation/LICENSE).

[^1]: This project is not affiliated with, endorsed by, sponsored by, or approved by Google LLC or any of their affiliates or subsidiaries.
