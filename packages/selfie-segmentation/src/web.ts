import { WebPlugin } from '@capacitor/core';

import type {
  SelfieSegmentationPlugin,
  ProcessImageOptions,
  ProcessImageResult,
} from './definitions';

export class SelfieSegmentationWeb
  extends WebPlugin
  implements SelfieSegmentationPlugin
{
  public async processImage(
    _options: ProcessImageOptions,
  ): Promise<ProcessImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
