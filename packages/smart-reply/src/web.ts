import { WebPlugin } from '@capacitor/core';

import type {
  SmartReplyPlugin,
  SuggestRepliesOptions,
  SuggestRepliesResult,
} from './definitions';

export class SmartReplyWeb extends WebPlugin implements SmartReplyPlugin {
  public async suggestReplies(
    _options: SuggestRepliesOptions,
  ): Promise<SuggestRepliesResult> {
    throw this.unimplemented('Not implemented on web.');
  }
}
