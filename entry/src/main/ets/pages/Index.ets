import { testRealPay, testPayInterceptorWithUrl } from 'libohos_app_cangjie_entry.so';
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
                // 拦截 URL，使用 payInterceptorWithUrl 转化为原生支付流程
                .onLoadIntercept((event: OnLoadInterceptEvent) => {
                  let url = event.data.getRequestUrl()
                  hilog.debug(0xFF00, "alipay_demo", '拦截URL: ${url}')

                  // 非http/https URL不拦截
                  if (!(url.startsWith("http") || url.startsWith("https"))) {
                    return false
                  }

                  // 使用 alipay 模块的 payInterceptorWithUrl 拦截支付 URL
                  let interceptResult = testPayInterceptorWithUrl(url, true, (result: Map<string, string>) => {
                    hilog.debug(0xFF00, "alipay_demo", 'payInterceptorWithUrl结果: ${result}')
                    let returnUrl = result.get("resultUrl")
                    if (returnUrl) {
                      this.webController.loadUrl(returnUrl)
                    }
                  })

                  hilog.debug(0xFF00, "alipay_demo", '拦截结果: ${interceptResult}')
                  return interceptResult
                })
                .onPageEnd((event) => {
                  console.log("WebView页面加载结束: " + event?.url)
                  if (event?.url?.includes('notify_url') || event?.url?.includes('success')) {
                    console.log("支付可能已完成")
                  }
                })
            }else {
            // 方式一：WebView + payInterceptorWithUrl（验证 alipay 模块功能 + 使用沙盒网关）
              Button("支付宝支付(沙盒验证)")
              Button("支付宝支付(沙盒验证)")
              Button("支付宝支付(沙盒验证)")
              Button("支付宝支付(沙盒验证)")
              Button("支付宝支付(沙盒验证)")

            Button("支付宝支付(沙盒验证)333")
              .fontSize(15)
              .margin(10)
              .fontWeight(FontWeight.Bold)
              .onClick(() =>{
                hilog.debug(0,"idnex", 'SignUtils333')
                OrderInfoUtil.getOrderInfo().then((orderInfo) =>{
                  hilog.debug(0xFF00, "alipay_demo", 'orderInfo: ${orderInfo}')

                  // 使用正确的沙盒网关
                  const gatewayUrl = 'https://openapi-sandbox.dl.alipaydev.com/gateway.do?' + orderInfo
                  console.log("支付URL: " + gatewayUrl)
                  this.payUrl = gatewayUrl
                  this.showWebView = true

                  // WebView 会通过 onLoadIntercept 调用 payInterceptorWithUrl
                  // 这样既使用了正确的沙盒网关，又验证了 alipay 模块的功能
                })
              })

            // 方式二：纯 testRealPay（仅验证 alipay 模块封装，但网关可能不正确）
            Button("支付宝支付(testRealPay)")
              .fontSize(15)
              .margin(10)
              .fontWeight(FontWeight.Bold)
              .onClick(() =>{
                OrderInfoUtil.getOrderInfo().then((orderInfo) =>{
                  hilog.debug(0xFF00, "alipay_demo", 'orderInfo: ${orderInfo}')
                  testRealPay(orderInfo,true).then((result)=>{
                    hilog.debug(0xFF00, "alipay_demo", 'testRealPay result: ${result}')
                  })
                })
              })
            }
          }
        }
      }
    }

  }
}