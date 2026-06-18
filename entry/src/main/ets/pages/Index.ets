import { testCJ } from 'libohos_app_cangjie_entry.so';
import { Alipay4cj } from './wrapper';
import { window } from '@kit.ArkUI';
import { Log } from '@cashier_alipay/cashiersdk';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { OrderInfoUtil } from './OrderInfoUtil';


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


@Entry
@Component
struct Index {
  @State message: string = 'Hello World1';

  pageInfos: NavPathStack = new NavPathStack()
  private window?: window.Window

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
            Button("支付宝支付(Router)").fontSize(15).margin(10).fontWeight(FontWeight.Bold)
              .onClick(() =>{
                // const
                OrderInfoUtil.getOrderInfo().then((orderInfo) =>{
                  hilog.debug(0xFF00, "alipay_demo", 'orferInfo： ${orderInfo}')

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