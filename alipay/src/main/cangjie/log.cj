package alipay

import kit.PerformanceAnalysisKit.Hilog
import ohos.ark_interop.JSObject
import ohos.ark_interop.JSContext
import ohos.ark_interop.JSValue

//DeclareKeywordLog{
//    setupLogCallback(a: (logLine: String) => void): void
//}
public class Log {
    protected Log(let arkts_object: JSObject) {}

    public func setupLogCallback(a: (String) -> Unit): Unit {
        jsObjApiCall<Unit>(arkts_object, "setupLogCallback", {
            ctx => [ctx
                .function(
                    {
                        context, callInfo =>
                            a('string')
                            context
                                .undefined()
                                .toJSValue()
                    }
                )
                .toJSValue()]
        })
    }

    public static func toJSValue(context: JSContext): JSValue {
        arkts_object.toJSValue()
    }

    public static func fromJSValue(context: JSContext, input: JSValue): Log {
        Log(input.asObject())
    }
}
