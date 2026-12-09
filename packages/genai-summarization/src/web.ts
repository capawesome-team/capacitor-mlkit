import { WebPlugin } from '@capacitor/core';

import type {
  CheckFeatureStatusResult,
  FeatureOptions,
  GenAiSummarizationPlugin,
  SummarizeOptions,
  SummarizeResult,
} from './definitions';

export class GenAiSummarizationWeb
  extends WebPlugin
  implements GenAiSummarizationPlugin
{
  public async checkFeatureStatus(
    _options?: FeatureOptions,
  ): Promise<CheckFeatureStatusResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async downloadFeature(_options?: FeatureOptions): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async summarize(_options: SummarizeOptions): Promise<SummarizeResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
