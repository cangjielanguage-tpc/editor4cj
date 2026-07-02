import { PayInfo } from '../module/PayInfo'
import { BusinessError } from '@kit.BasicServicesKit'
import { webview } from '@kit.ArkWeb'
import { OrderInfoUtil } from './OrderInfoUtil'
import { hilog } from '@kit.PerformanceAnalysisKit'
import { testRealPay } from 'libohos_app_cangjie_entry.so';

@Entry
@Component
struct Index {
  @State payUrl: string = ''
  @State showWebView: boolean = false
  webController: webview.WebviewController = new webview.WebviewController()

  build() {
    Column() {
      if (!this.showWebView) {
        Button("开启支付宝支付_alipay")
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .onClick(event => {
            this.onAlipayRealPay()
          })
          .margin({
            top: 100, left: 50, right: 50
          })
        Button("开启支付宝支付_web")
          .fontSize(30)
          .fontWeight(FontWeight.Bold)
          .onClick(event => {
            this.onAlipay()
          })
          .margin({
            top: 100, left: 50, right: 50
          })
      } else {
        // WebView 显示支付页面
        Column() {
          Row() {
            Button("返回")
              .onClick(() => {
                this.showWebView = false
                this.payUrl = ''
              })
            Text("支付宝支付11")
              .fontSize(20)
              .fontWeight(FontWeight.Bold)
              .margin({ left: 20 })
          }
          .width('100%')
          .height(50)
          .padding({ left: 15, right: 15 })
          .backgroundColor('#f5f5f5')

          Web({ src: this.payUrl, controller: this.webController })
            .width('100%')
            .height('100%')
            .javaScriptAccess(true)
            .domStorageAccess(true)
            // 注意：HarmonyOS 6.1.1 中 SSL 错误处理 API 不同
            // 由于支付宝沙箱证书过期，建议：
            // 1. 等待支付宝更新证书
            // 2. 或使用真机 + 沙箱支付宝APP测试
            .onPageEnd((event) => {
              console.log("WebView页面加载结束: " + event?.url)
              // 可以在这里检测支付结果页面的URL
              if (event?.url?.includes('notify_url') || event?.url?.includes('success')) {
                console.log("支付可能已完成")
              }
            })
        }
        .width('100%')
        .height('100%')
      }
    }
    .height('100%')
    .width('100%')
  }

  onAlipay() {
    let obj = new PayInfo();
    obj.appId = "9021000164687254";
    obj.orderId = ""
    obj.productName = "VIP_Test"
    obj.amount = 0.01
    obj.notifyUrl = 'https://www.huawei.com'
    obj.rsaPrivate =
      "MIIEpAIBAAKCAQEAwCBBzwVepEz2HxmWGo54awz4BC4zbHZdo35NEuYMuYhOXB+jgQdPU8UeB9hSmP1qRVaiyGnLFhz/0mYuamKlFfd3OghnDCkFWr8HpgSdq9w+BmgcNGTrq9Ej2NHK0H7JUsum0UvRE3/HxnA813vTKdZrV68zznfvN/eUP1rjMwnE/YkIiw55mJG07Tc7fgsfMlpngsJIZCRd6X71PjpSNGycoFOxa6yLZAfLLkbbsGtz8mmVfpp/q0DA9hi9HQNWSXqkEWKuruoBkGjEtC5pWzcgzyJONrG8QgBJ/HFAt93cTcnritE7dtrZ4Awy8ScFWMY6GAxAbUehI44RjGOVlQIDAQABAoIBAGUnVp6xvA+TOa5MIVygEESEknxY+tgrRcfTsq61kpOIcYFNYx+HArwfN114BpzoJ7CUGaadFMDyyboz9FIs17BGF27lh6O+YURS+aruGTmn/rwOynLHg9F1joMUiczWRBckhBMD8PNsPnl7FH17g0Uu0FtdMlCNktSLtHDa4G441/5JbbUkGUR6Le8IH6RDl9e4u0TKXMiY1fFdUI9bkg0/K2cEAhRbDApKH7RvbT/OHmSj/onT2PEmUfMEw1eJMF6VyTrpPUbGyQTxGY8Xu0lKnmhJGlA8X4SDVBrdyoi1eoqoGzTbi9F+aag4ItbKibk6e1FYcVVpOmDRVGLSk4ECgYEA4bS8JI4KhjVRa+0eQNCbytu0Xy26gwGmopq4eZsXsTxfTftWXZ2O9a8BjL/geV0qjwSwQ1cUBrleD+QugjcjkiBMkQZ7tKp3KkHVHI6pSlNCJh7vVpwSc/xAXu0L+5GyU/cWq8wwgnFz1uDGfehbKF0T5yE5JOoip8DhT+q7LLUCgYEA2em2avY+PY+MRQtcCVem9TquaK5+dZlK0w4dbeY4BdO9nrni7dj72MCHxqa7qbJC36uQW6ywnYOiUH3WRQuTGMdXdctpnN54HDYR+uYoYrlMlITcE4rQbdRRheuCdjVqm99Zku/Ce4mroYLrnX5lQGy2QncRSlBTeNFKQeLlMWECgYEAiah0s4raSl6MiVm2gOt6iXAUg5RdU/eWzUe2SZzZB2T9747ibvhgr+GL/W8tlnfHNDE02+1pLmyyPNj7sLm2fTIr4KvmmRr60RATzXYJNGaxSpTFfrpz2r+39u12yHllHSbvcdp4n6ZYc27mQPaNWoHiWK5/rs8KUewmv1o3zJ0CgYB5nCI/YxitBlVDmulMFWyJYqw+o1LTki7dxfzKfjY5mkcyM47fKb6y4g9j31zPgTos1PQFFUSjQvjsbq2LbsAyjdzTUieocccaB1rVaGiVX8/K+rJO/aMACANO93WhPoI2Ztj4VXF1vAjaY9PV2tnqsECuqwAtNtK+lB4a0uMRQQKBgQDZ3kCOWTLmFncScNuCho6blxuxGK8TmQdZqtCFFatwMUSrcGfg5zSV9wymU1/gnCNPneZKf8hVieWzpPMsMXQn/TzTKsjJ+ZDCu3iqsbN2vm1nugp/nfgD+Tvll7kPVh7ASZn2PYQ8xEfQyuQ9LdJmArEnp0WzxUsbuE64jRlEJw=="
    OrderInfoUtil.getOrderInfo(obj).then(orderInfo => {
      console.log("订单信息: " + orderInfo)
      // 沙箱环境网关地址
      const gatewayUrl = 'https://openapi-sandbox.dl.alipaydev.com/gateway.do?' + orderInfo
      console.log("支付URL: " + gatewayUrl)
      this.payUrl = gatewayUrl
      this.showWebView = true

    }).catch((error: BusinessError) => {
      console.log("生成订单失败: " + error.message)
    })
  }

  onAlipayRealPay() {
    let obj = new PayInfo();
    obj.appId = "9021000164687254";
    obj.orderId = ""
    obj.productName = "VIP_Test"
    obj.amount = 0.01
    obj.notifyUrl = 'https://www.huawei.com'
    obj.rsaPrivate =
      "MIIEpAIBAAKCAQEAwCBBzwVepEz2HxmWGo54awz4BC4zbHZdo35NEuYMuYhOXB+jgQdPU8UeB9hSmP1qRVaiyGnLFhz/0mYuamKlFfd3OghnDCkFWr8HpgSdq9w+BmgcNGTrq9Ej2NHK0H7JUsum0UvRE3/HxnA813vTKdZrV68zznfvN/eUP1rjMwnE/YkIiw55mJG07Tc7fgsfMlpngsJIZCRd6X71PjpSNGycoFOxa6yLZAfLLkbbsGtz8mmVfpp/q0DA9hi9HQNWSXqkEWKuruoBkGjEtC5pWzcgzyJONrG8QgBJ/HFAt93cTcnritE7dtrZ4Awy8ScFWMY6GAxAbUehI44RjGOVlQIDAQABAoIBAGUnVp6xvA+TOa5MIVygEESEknxY+tgrRcfTsq61kpOIcYFNYx+HArwfN114BpzoJ7CUGaadFMDyyboz9FIs17BGF27lh6O+YURS+aruGTmn/rwOynLHg9F1joMUiczWRBckhBMD8PNsPnl7FH17g0Uu0FtdMlCNktSLtHDa4G441/5JbbUkGUR6Le8IH6RDl9e4u0TKXMiY1fFdUI9bkg0/K2cEAhRbDApKH7RvbT/OHmSj/onT2PEmUfMEw1eJMF6VyTrpPUbGyQTxGY8Xu0lKnmhJGlA8X4SDVBrdyoi1eoqoGzTbi9F+aag4ItbKibk6e1FYcVVpOmDRVGLSk4ECgYEA4bS8JI4KhjVRa+0eQNCbytu0Xy26gwGmopq4eZsXsTxfTftWXZ2O9a8BjL/geV0qjwSwQ1cUBrleD+QugjcjkiBMkQZ7tKp3KkHVHI6pSlNCJh7vVpwSc/xAXu0L+5GyU/cWq8wwgnFz1uDGfehbKF0T5yE5JOoip8DhT+q7LLUCgYEA2em2avY+PY+MRQtcCVem9TquaK5+dZlK0w4dbeY4BdO9nrni7dj72MCHxqa7qbJC36uQW6ywnYOiUH3WRQuTGMdXdctpnN54HDYR+uYoYrlMlITcE4rQbdRRheuCdjVqm99Zku/Ce4mroYLrnX5lQGy2QncRSlBTeNFKQeLlMWECgYEAiah0s4raSl6MiVm2gOt6iXAUg5RdU/eWzUe2SZzZB2T9747ibvhgr+GL/W8tlnfHNDE02+1pLmyyPNj7sLm2fTIr4KvmmRr60RATzXYJNGaxSpTFfrpz2r+39u12yHllHSbvcdp4n6ZYc27mQPaNWoHiWK5/rs8KUewmv1o3zJ0CgYB5nCI/YxitBlVDmulMFWyJYqw+o1LTki7dxfzKfjY5mkcyM47fKb6y4g9j31zPgTos1PQFFUSjQvjsbq2LbsAyjdzTUieocccaB1rVaGiVX8/K+rJO/aMACANO93WhPoI2Ztj4VXF1vAjaY9PV2tnqsECuqwAtNtK+lB4a0uMRQQKBgQDZ3kCOWTLmFncScNuCho6blxuxGK8TmQdZqtCFFatwMUSrcGfg5zSV9wymU1/gnCNPneZKf8hVieWzpPMsMXQn/TzTKsjJ+ZDCu3iqsbN2vm1nugp/nfgD+Tvll7kPVh7ASZn2PYQ8xEfQyuQ9LdJmArEnp0WzxUsbuE64jRlEJw=="
    OrderInfoUtil.getOrderInfo(obj).then(orderInfo => {
      console.log("订单信息: " + orderInfo)
      // 沙箱环境网关地址
      const gatewayUrl = 'https://openapi-sandbox.dl.alipaydev.com/gateway.do?' + orderInfo
      console.log("支付URL: " + gatewayUrl)
      this.payUrl = gatewayUrl

      testRealPay(orderInfo,true).then((result)=>{
        hilog.debug(0xFF00, "alipay_demo", 'testRealPay result: ${result}')
      })

    }).catch((error: BusinessError) => {
      console.log("生成订单失败: " + error.message)
    })
  }
}