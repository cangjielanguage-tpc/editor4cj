import { testCJ } from 'libohos_app_cangjie_entry.so';
import { paymentService } from '@kit.PaymentKit';
import { Pay, ServerUrlUtil } from '@cashier_alipay/cashiersdk';
import { Log } from '@cashier_alipay/cashiersdk';
import { stringToUint8ArrayWithEncoder } from '@cashier_alipay/cashiersdk';
import { uint8ArrayToStringWithDecoder } from '@cashier_alipay/cashiersdk';
import { EnvType } from '@cashier_alipay/cashiersdk/src/main/ets/utils/ServerUrlUtil'

export function Alipay4cj(): void {
  // 设置沙盒环境，使用沙盒网关 (DEV = 开发/沙盒环境)
  // ServerUrlUtil.setEnv(EnvType.DEV)
  globalThis.Pay = Pay
  globalThis.stringToUnit8ArrayWithEncoder = stringToUint8ArrayWithEncoder
  globalThis.unit8ArrayToStringWithDecoder = uint8ArrayToStringWithDecoder
  globalThis.Log = Log
}

