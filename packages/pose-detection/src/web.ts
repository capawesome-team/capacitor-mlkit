import { WebPlugin } from '@capacitor/core';

import type {
  PoseDetectionPlugin,
  ProcessImageOptions,
  ProcessImageResult,
} from './definitions';

export class PoseDetectionWeb extends WebPlugin implements PoseDetectionPlugin {
  public async processImage(
    _options: ProcessImageOptions,
  ): Promise<ProcessImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
