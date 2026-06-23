import { testCJ } from 'libohos_app_cangjie_entry.so';
import { paymentService } from '@kit.PaymentKit';
import { Pay } from '@cashier_alipay/cashiersdk';
import { Log } from '@cashier_alipay/cashiersdk';
import { stringToUint8ArrayWithEncoder } from '@cashier_alipay/cashiersdk';
import { uint8ArrayToStringWithDecoder } from '@cashier_alipay/cashiersdk';

export function Alipay4cj(): void {
  globalThis.Pay = Pay
  globalThis.stringToUnit8ArayWithEncoder = stringToUint8ArrayWithEncoder
  globalThis.unit8ArrayToStringWithDecoder = uint8ArrayToStringWithDecoder
  globalThis.Log = Log
}

