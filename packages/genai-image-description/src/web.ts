import { WebPlugin } from '@capacitor/core';

import type {
  CheckFeatureStatusResult,
  DescribeImageOptions,
  DescribeImageResult,
  GenAiImageDescriptionPlugin,
} from './definitions';

export class GenAiImageDescriptionWeb
  extends WebPlugin
  implements GenAiImageDescriptionPlugin
{
  public async checkFeatureStatus(): Promise<CheckFeatureStatusResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async describeImage(
    _options: DescribeImageOptions,
  ): Promise<DescribeImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async downloadFeature(): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }
}
