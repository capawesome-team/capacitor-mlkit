import { WebPlugin } from '@capacitor/core';

import type {
  DeleteDownloadedModelOptions,
  DigitalInkRecognitionPlugin,
  DownloadModelOptions,
  GetDownloadedModelsResult,
  RecognizeOptions,
  RecognizeResult,
} from './definitions';

export class DigitalInkRecognitionWeb
  extends WebPlugin
  implements DigitalInkRecognitionPlugin
{
  public async deleteDownloadedModel(
    _options: DeleteDownloadedModelOptions,
  ): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async downloadModel(_options: DownloadModelOptions): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async getDownloadedModels(): Promise<GetDownloadedModelsResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async recognize(_options: RecognizeOptions): Promise<RecognizeResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
