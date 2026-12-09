import { WebPlugin } from '@capacitor/core';

import type {
  TextRecognitionPlugin,
  ProcessImageOptions,
  ProcessImageResult,
} from './definitions';

export class TextRecognitionWeb
  extends WebPlugin
  implements TextRecognitionPlugin
{
  public async processImage(
    _options: ProcessImageOptions,
  ): Promise<ProcessImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
