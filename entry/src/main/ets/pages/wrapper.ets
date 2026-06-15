import { testCJ } from 'libohos_app_cangjie_entry.so';
import { paymentService } from '@kit.PaymentKit';

import {stringToUnit8ArayWithEncoder, unit8ArrayToStringWithDecoder} from

export function Alipay4cj(): void {
  globalThis.Pay = Pay
  globalThis.stringToUnit8ArayWithEncoder = stringToUnit8ArayWithEncoder
  globalThis.unit8ArrayToStringWithDecoder = unit8ArrayToStringWithDecoder
  globalThis.Log = Log
}

