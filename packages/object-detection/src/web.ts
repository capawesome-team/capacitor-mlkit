import { WebPlugin } from '@capacitor/core';

import type {
  ObjectDetectionPlugin,
  ProcessImageOptions,
  ProcessImageResult,
} from './definitions';

export class ObjectDetectionWeb
  extends WebPlugin
  implements ObjectDetectionPlugin
{
  public async processImage(
    _options: ProcessImageOptions,
  ): Promise<ProcessImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
