import { WebPlugin } from '@capacitor/core';

import type {
  CheckFeatureStatusResult,
  FeatureOptions,
  GenAiRewritingPlugin,
  RewriteOptions,
  RewriteResult,
} from './definitions';

export class GenAiRewritingWeb
  extends WebPlugin
  implements GenAiRewritingPlugin
{
  public async checkFeatureStatus(
    _options?: FeatureOptions,
  ): Promise<CheckFeatureStatusResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async downloadFeature(_options?: FeatureOptions): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async rewrite(_options: RewriteOptions): Promise<RewriteResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
