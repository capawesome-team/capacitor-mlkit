import { WebPlugin } from '@capacitor/core';

import type {
  SubjectSegmentationPlugin,
  ProcessImageOptions,
  ProcessImageResult,
  IsGoogleSubjectSegmentationModuleAvailableResult,
} from './definitions';

export class SubjectSegmentationWeb
  extends WebPlugin
  implements SubjectSegmentationPlugin
{
  public async processImage(
    _options: ProcessImageOptions,
  ): Promise<ProcessImageResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  async isGoogleSubjectSegmentationModuleAvailable(): Promise<IsGoogleSubjectSegmentationModuleAvailableResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  async installGoogleSubjectSegmentationModule(): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }
}
