import { testCJ } from 'libohos_app_cangjie_entry.so';
import { Alipay4cj } from './wrapper';
import { webview } from '@kit.ArkWeb';
import { hilog } from '@kit.PerformanceAnalysisKit';


let _:void = Alipay4cj()

interface CJLib{
  testCJ(src: string): string


  testStringToUnit8ArayWithEncoder(src: string): Uint8Array

  testGetVersion(src: string): string
  testTestPay(m4: string, n4?: boolean): Promise<Array<string>>

  testUint8ArrayToStringWithDecoder(arr: string): string
  testRealPay(m4: string, n4?: boolean): Promise<Map<string, string>>
  testNavPay(d4: string, e4?: boolean, f4?: (name: string, params: Map<string, object>) => void, g4?: NavPathStack | undefined): Promise<Map<string, string>>
}

@Component
export struct H5DemoPage {
  private webviewController: webview.WebviewController = new webview.WebviewController()
  navPageIntent?: Map<string,Object>
  aboutToAppear(): void {
    webview.WebCookieManager.putAcceptCookieEnabled(true)
    webview.WebCookieManager.putAcceptThirdPartyCookieEnabled(true)
  }
  build() {
    Navigation(){
      Column(){
        Web({
          src: 'https://m.vip.com',
          controller: this.webviewController
        })
          .javaScriptAccess(true)
          .password(true)
          .allowWindowOpenMethod(true)
          .fileAccess(false)
          .onPageBegin((event: OnPageBeginEvent) => {
            hilog.debug(0x0, 'alipay_demo', 'H5DemoPage -- ---')
          }).domStorageAccess(true)
          .onLoadIntercept((event: OnLoadInterceptEvent) => {
            let data = event.data
            let url = data.getRequestUrl()
            if(!(url.startsWith("http") || url.startsWith("https"))){
              return false
            }
            hilog.debug(0x0, 'alipay_demo', 'url: ${url}')
            let result = testPayInterceptorWithUrl(url, true, (result) => {
              hilog.debug(0x0, 'alipay_demp', 'payinter -- ${result}')
              let resultCode = result.get("resultCode")
              let returnUrl = result.get("resultUrl")
              this.webviewController.loadUrl(returnUrl)
            })
            return result
            return false
          })
      }
    }.backgroundColor(Color.Transparent).hideTitleBar(true)
  }
}