import { testCJ } from 'libohos_app_cangjie_entry.so';
import { paymentService } from '@kit.PaymentKit';
import { SignUtils } from './SignUtils';
import { hilog } from '@kit.PerformanceAnalysisKit';

export class OrderInfoUtil {
  static readonly APP_ID = '9021000164687254'
  static totalAmount = 0.01
  static readonly RSA2_PRIVATE =
    "MIIEpAIBAAKCAQEAwCBBzwVepEz2HxmWGo54awz4BC4zbHZdo35NEuYMuYhOXB+jgQdPU8UeB9hSmP1qRVaiyGnLFhz/0mYuamKlFfd3OghnDCkFWr8HpgSdq9w+BmgcNGTrq9Ej2NHK0H7JUsum0UvRE3/HxnA813vTKdZrV68zznfvN/eUP1rjMwnE/YkIiw55mJG07Tc7fgsfMlpngsJIZCRd6X71PjpSNGycoFOxa6yLZAfLLkbbsGtz8mmVfpp/q0DA9hi9HQNWSXqkEWKuruoBkGjEtC5pWzcgzyJONrG8QgBJ/HFAt93cTcnritE7dtrZ4Awy8ScFWMY6GAxAbUehI44RjGOVlQIDAQABAoIBAGUnVp6xvA+TOa5MIVygEESEknxY+tgrRcfTsq61kpOIcYFNYx+HArwfN114BpzoJ7CUGaadFMDyyboz9FIs17BGF27lh6O+YURS+aruGTmn/rwOynLHg9F1joMUiczWRBckhBMD8PNsPnl7FH17g0Uu0FtdMlCNktSLtHDa4G441/5JbbUkGUR6Le8IH6RDl9e4u0TKXMiY1fFdUI9bkg0/K2cEAhRbDApKH7RvbT/OHmSj/onT2PEmUfMEw1eJMF6VyTrpPUbGyQTxGY8Xu0lKnmhJGlA8X4SDVBrdyoi1eoqoGzTbi9F+aag4ItbKibk6e1FYcVVpOmDRVGLSk4ECgYEA4bS8JI4KhjVRa+0eQNCbytu0Xy26gwGmopq4eZsXsTxfTftWXZ2O9a8BjL/geV0qjwSwQ1cUBrleD+QugjcjkiBMkQZ7tKp3KkHVHI6pSlNCJh7vVpwSc/xAXu0L+5GyU/cWq8wwgnFz1uDGfehbKF0T5yE5JOoip8DhT+q7LLUCgYEA2em2avY+PY+MRQtcCVem9TquaK5+dZlK0w4dbeY4BdO9nrni7dj72MCHxqa7qbJC36uQW6ywnYOiUH3WRQuTGMdXdctpnN54HDYR+uYoYrlMlITcE4rQbdRRheuCdjVqm99Zku/Ce4mroYLrnX5lQGy2QncRSlBTeNFKQeLlMWECgYEAiah0s4raSl6MiVm2gOt6iXAUg5RdU/eWzUe2SZzZB2T9747ibvhgr+GL/W8tlnfHNDE02+1pLmyyPNj7sLm2fTIr4KvmmRr60RATzXYJNGaxSpTFfrpz2r+39u12yHllHSbvcdp4n6ZYc27mQPaNWoHiWK5/rs8KUewmv1o3zJ0CgYB5nCI/YxitBlVDmulMFWyJYqw+o1LTki7dxfzKfjY5mkcyM47fKb6y4g9j31zPgTos1PQFFUSjQvjsbq2LbsAyjdzTUieocccaB1rVaGiVX8/K+rJO/aMACANO93WhPoI2Ztj4VXF1vAjaY9PV2tnqsECuqwAtNtK+lB4a0uMRQQKBgQDZ3kCOWTLmFncScNuCho6blxuxGK8TmQdZqtCFFatwMUSrcGfg5zSV9wymU1/gnCNPneZKf8hVieWzpPMsMXQn/TzTKsjJ+ZDCu3iqsbN2vm1nugp/nfgD+Tvll7kPVh7ASZn2PYQ8xEfQyuQ9LdJmArEnp0WzxUsbuE64jRlEJw=="


  static async getOrderInfo(): Promise<string> {
    hilog.debug(0,"idnex", 'SignUtils00000')
    const keyValues = OrderInfoUtil.buildOrderParamMap()
    hilog.debug(0,"idnex", 'SignUtils000001')
    let orderParam = OrderInfoUtil.buildOrderParam(keyValues)
    hilog.debug(0,"idnex", 'SignUtils000002')
    let sign = await OrderInfoUtil.getSign(keyValues);
    hilog.debug(0,"idnex", 'SignUtils11111 result reject error ${sign} code ${orderParam}'  + sign + 'zzz' + orderParam)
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

  static async getSign(keyValues: Map<string, string>): Promise<string> {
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
      param += key + '=' + value + '&'
    })
    param = param.substring(0, param.length - 1)
    let oriSign = await SignUtils.sign(param, OrderInfoUtil.RSA2_PRIVATE)
    hilog.debug(0,"idnex", 'SignUtils000004')
    return encodeURIComponent(oriSign)
	}

  static buildOrderParamMap(): Map<string, string> {
    const keyValues = new Map<string, string>()
    keyValues.set('app_id', OrderInfoUtil.APP_ID)
    keyValues.set('biz_content', '{"timeout_express": "30m", "product_code": "QUICK_MSECURITY_PAY", "total_amount": "${OrderInfoUtil.totalAmount}" , "subject": "1" , "body": "xxx" , "out_trade_no": "${OrderInfoUtil.getOutTradeNo()}"}')
    OrderInfoUtil.totalAmount = OrderInfoUtil.totalAmount + 0.01
    keyValues.set('charset','utf-8')
    keyValues.set('return_url','https://openapi-sandbox.dl.alipaydev.com/gateway.do')
    keyValues.set('method','alipay.trade.wap.pay')
    keyValues.set('sign_type','RSA2')
    const now = new Date();
    const timestamp = `${now.getFullYear()}-${String(now.getMonth() + 1).padStart(2, '0')}-${String(now.getDate()).padStart(2, '0')} ${String(now.getHours()).padStart(2, '0')}:${String(now.getMinutes()).padStart(2, '0')}:${String(now.getSeconds()).padStart(2, '0')}`;
    keyValues.set('timestamp', timestamp);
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
    key = key.substring(0,155)
    return key
  }

}
