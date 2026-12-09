import { WebPlugin } from '@capacitor/core';

import type {
  DeleteDownloadedModelOptions,
  DownloadModelOptions,
  EntityExtractionPlugin,
  ExtractEntitiesOptions,
  ExtractEntitiesResult,
  GetDownloadedModelsResult,
} from './definitions';

export class EntityExtractionWeb
  extends WebPlugin
  implements EntityExtractionPlugin
{
  public async deleteDownloadedModel(
    _options: DeleteDownloadedModelOptions,
  ): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async downloadModel(_options: DownloadModelOptions): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async extractEntities(
    _options: ExtractEntitiesOptions,
  ): Promise<ExtractEntitiesResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  public async getDownloadedModels(): Promise<GetDownloadedModelsResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
