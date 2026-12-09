import { WebPlugin } from '@capacitor/core';

import type {
  CheckFeatureStatusResult,
  GenAiPromptPlugin,
  GenerateContentOptions,
  GenerateContentResult,
} from './definitions';

export class GenAiPromptWeb extends WebPlugin implements GenAiPromptPlugin {
  public async checkFeatureStatus(): Promise<CheckFeatureStatusResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async downloadFeature(): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async generateContent(
    _options: GenerateContentOptions,
  ): Promise<GenerateContentResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
