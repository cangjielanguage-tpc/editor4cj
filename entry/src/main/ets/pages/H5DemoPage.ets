import { testCJ } from 'libohos_app_cangjie_entry.so';
import { Alipay4cj } from './wrapper';
import { webview } from '@kit.ArkWeb';
import { hilog } from '@kit.PerformanceAnalysisKit';


let _:void = Alipay4cj()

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