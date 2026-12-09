import { WebPlugin } from '@capacitor/core';

import type {
  CheckFeatureStatusResult,
  FeatureOptions,
  GenAiProofreadingPlugin,
  ProofreadOptions,
  ProofreadResult,
} from './definitions';

export class GenAiProofreadingWeb
  extends WebPlugin
  implements GenAiProofreadingPlugin
{
  public async checkFeatureStatus(
    _options?: FeatureOptions,
  ): Promise<CheckFeatureStatusResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async downloadFeature(_options?: FeatureOptions): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async proofread(_options: ProofreadOptions): Promise<ProofreadResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
