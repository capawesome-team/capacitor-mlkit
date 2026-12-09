import { WebPlugin } from '@capacitor/core';

import type {
  FaceDetectionPlugin,
  ProcessImageOptions,
  ProcessImageResult,
} from './definitions';

export class FaceDetectionWeb extends WebPlugin implements FaceDetectionPlugin {
  public async processImage(
    _options: ProcessImageOptions,
  ): Promise<ProcessImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
