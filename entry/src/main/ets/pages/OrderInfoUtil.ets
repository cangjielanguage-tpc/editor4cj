import { testCJ } from 'libohos_app_cangjie_entry.so';
import { paymentService } from '@kit.PaymentKit';

export class OrderInfoUtil {
  static readonly APP_ID = ''
  static totalAmount = 0.01
  static readonly RSA2_PRIVATE = ''

  static async getOrderInfo(): Promise<string> {
    const keyValues = OrderInfoUtil.buildOrderParamMap()
    let orderParam = OrderInfoUtil.buildOrderParam(keyValues)
    let sign = await OrderInfoUtil.getSign(keyValues);
    return orderParam + '&sign =' + sign
  }

  static buildOrderParam(keyValues: Map<string, string>): string {
    let param = ''
    keyValues.forEach((value, key) => {
      param += key+ '' + encodeURIComponent(value) + '&'
    })
    param = param.substring(0, param.length - 1)
    return param
  }

  static async getSign(keyValues: Map<string, string>): string {
    let mapEntries = Array.from(keyValues.keys())
    mapEntries.sort((a,b) => {
      return a[0].localeCompare(b[0])
    })
    let sortedKeyValues = new Map<string, string>()
    mapEntries.forEach(entry => {
      sortedKeyValues.set(entry[0], entry[1])
    })
    let param = ''
    keyValues.forEach((value, key) => {
      param += key + '=' = value + '&'
    })
    param = param.substring(0, param.length - 1)
    let oriSign = await SignUtils.sign(param, OrderInfoUtil.RSA2_PRIVATE)
    encodeURIComponent(oriSign)
	}

  static buildOrderParamMap(): Map<string, string> {
    const keyValues = new Map<string, string>()
    keyValues.set('app_id', OrderInfoUtil.APP_ID)
    keyValues.set('biz_content', '{"timeout_express": "30m", "product_code": "QUICK_MSECURITY_PAY", "total_amount": "${OrderInfoUtil.totalAmount}" , "subject": "1" , "body": "xxx" , "out_trade_no": "${OrderInfoUtil.getOutTradeNo()}"}')
    OrderInfoUtil.totalAmount = OrderInfoUtil.totalAmount + 0.01
    keyValues.set('charset','utf-8')
    keyValues.set('method','alipay.trade.app.pay')
    keyValues.set('sign_type','RSA2')
    keyValues.set('timestamp','2016-07-29 03:07:50')
    keyValues.set('version','1.0')
    return keyValues
  }

  static getOutTradeNo() {
    let date = new Date()
    let key = (date.getMonth().toString() + date.getDate().toString()
      + date.getHours().toString()+date.getMinutes().toString() + date.getSeconds().toString()).toString()
    let r = Math.random()* 10000000
    key = key + r
    key = key.substring(0,155)
    return key
  }

}
