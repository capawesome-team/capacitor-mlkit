import { WebPlugin } from '@capacitor/core';

import type {
  IdentifyLanguageOptions,
  IdentifyLanguageResult,
  IdentifyPossibleLanguagesOptions,
  IdentifyPossibleLanguagesResult,
  LanguageIdentificationPlugin,
} from './definitions';

export class LanguageIdentificationWeb
  extends WebPlugin
  implements LanguageIdentificationPlugin
{
  public async identifyLanguage(
    _options: IdentifyLanguageOptions,
  ): Promise<IdentifyLanguageResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async identifyPossibleLanguages(
    _options: IdentifyPossibleLanguagesOptions,
  ): Promise<IdentifyPossibleLanguagesResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
