import { WebPlugin } from '@capacitor/core';

import type {
  DocumentScannerPlugin,
  ScanResult,
  IsGoogleDocumentScannerModuleAvailableResult,
} from './definitions';

export class DocumentScannerWeb
  extends WebPlugin
  implements DocumentScannerPlugin
{
  async scanDocument(): Promise<ScanResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  async isGoogleDocumentScannerModuleAvailable(): Promise<IsGoogleDocumentScannerModuleAvailableResult> {
    throw this.unimplemented('Not implemented on web.');
  }

  async installGoogleDocumentScannerModule(): Promise<void> {
    throw this.unimplemented('Not implemented on web.');
  }
}
