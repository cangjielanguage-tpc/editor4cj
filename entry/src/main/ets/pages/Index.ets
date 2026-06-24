import { testRealPay } from 'libohos_app_cangjie_entry.so';
import { Alipay4cj } from './wrapper';
import { window } from '@kit.ArkUI';
import { Log } from '@cashier_alipay/cashiersdk';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { OrderInfoUtil } from './OrderInfoUtil';
import { webview } from '@kit.ArkWeb';


let _:void = Alipay4cj()

@Entry
@Component
struct Index {
  @State message: string = 'Hello World1';

  pageInfos: NavPathStack = new NavPathStack()
  private window?: window.Window


  @State payUrl: string = ''
  @State showWebView: boolean = false
  webController: webview.WebviewController = new webview.WebviewController()

  aboutToAppear(): void {
    window.getLastWindow(getContext(this)).then((lastWindow) =>
    {
      this.window = lastWindow
      this.window?.setWindowLayoutFullScreen(true)
    });
    Log.setupLogCallback((log) => {
      hilog.debug(0x0, 'alipay_demo', log)
    }
    )
  }

  build() {
    Navigation(this.pageInfos) {
      Stack(){
        Row() {
          Column(){
            if (this.showWebView) {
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
            }else {
            Button("支付宝支付(Router)")
            Button("支付宝支付(Router)")
            Button("支付宝支付(Router)")
            Button("支付宝支付(Router)")
            Button("支付宝支付(Router)")
            Button("支付宝支付(Router)")
            Button("支付宝支付(Router)").fontSize(15).margin(10).fontWeight(FontWeight.Bold)
              .onClick(() =>{
                // const
                hilog.debug(0,"idnex", 'SignUtils333')
                OrderInfoUtil.getOrderInfo().then((orderInfo) =>{
                  hilog.debug(0xFF00, "alipay_demo", 'orferInfo00000： ${orderInfo}')
                  const gatewayUrl = 'https://openapi-sandbox.dl.alipaydev.com/gateway.do?' + orderInfo
                  console.log("支付URL: " + gatewayUrl)
                  this.payUrl = gatewayUrl
                  this.showWebView = true
                  testRealPay(orderInfo,true).then((result)=>{
                    hilog.debug(0xFF00, "alipay_demo", 'pay--result111： ${result}')
                  })
                  // testRealPay(orderInfo,true).then((result) =>{
                  //   hilog.debug(0xFF00, "alipay_demo", 'pay--result： ${result}')
                  // })
                })
              })
            }
          }
        }
      }
    }

  }
}