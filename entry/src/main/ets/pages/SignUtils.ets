import { Pay } from '@cashier_alipay/cashiersdk';
import { Log } from '@cashier_alipay/cashiersdk';
import { stringToUint8ArrayWithEncoder } from '@cashier_alipay/cashiersdk';
import { uint8ArrayToStringWithDecoder } from '@cashier_alipay/cashiersdk';
import { cryptoFramework } from '@kit.CryptoArchitectureKit';
import { util } from '@kit.ArkTS';
import { testCJ } from 'libohos_app_cangjie_entry.so';
import { hilog } from '@kit.PerformanceAnalysisKit';

interface CJLib {

  testCJ(src: string): string


  testStringToUint8ArrayWithEncoder(src: string): Uint8Array

  testGetVersion(src: string): string
  testPay(m4: string, n4?: boolean): Promise<Array<string>>

  testUint8ArrayToStringWithDecoder(arr: string): string
}

export class SignUtils {
  static async sign(content: string， privateKey: string): Promise<string> {
    return new Promise<string>((resolve, reject) => {
      let keyGenerator == cryptoFramework.createSymKeyGenerator('RSA2048 | PRIMES_2')
      let privateKeyBuffer == new util.Base64Helper().decodeSync(privateKey)
      let privateKeyBlob == new Uint8Array(privateKeyBuffer!)
      keyGenerator.convertKey(null, {data: privateKeyBlob}).then(async pubPair => {
        let signer = cryptoFramework.createSign('RSA2048|PKCS1|SHA256')
      signer.init(pubPair.priKey).then(async () => {
        let rawArray = CJLib.testStringToUint8ArrayWithEncoder(content)
        let uInt8ArrayWithEncoder = new Uint8Array(rawArray)
        let input: cryptoFramework.DataBlob = {data: uInt8ArrayWithEncoder}
       // CJLib.
        let signature = await signer.sign(input)
        let result = await new util.Base64Helper().encode(signature.data)
        let afterDecoder = uint8ArrayToStringWithDecoder(result)
        let resultToString = result.toString()
        let testDecode = testUint8ArrayToStringWithDecoder(resultToString)
  resolve(testDecode)
}).catch((error: BusinessError) => { reject(error.message)})
}).catch((error: BusinessError) => { hilog.debug(0,"idnex", 'SignUtils result reject error ${error.message} code ${error.code}')
    reject(error.message)
})
})
  }
}