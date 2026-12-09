import { WebPlugin } from '@capacitor/core';

import type {
  FaceMeshDetectionPlugin,
  ProcessImageOptions,
  ProcessImageResult,
} from './definitions';

export class FaceMeshDetectionWeb
  extends WebPlugin
  implements FaceMeshDetectionPlugin
{
  public async processImage(
    _options: ProcessImageOptions,
  ): Promise<ProcessImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
