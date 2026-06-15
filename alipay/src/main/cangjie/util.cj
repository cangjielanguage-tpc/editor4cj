package alipay

import kit.PerformanceAnalysisKit.Hilog
import ohos.ark_interop.JSObject
import ohos.ark_interop.JSContext
import ohos.ark_interop.JSValue

public func uitlsStringToUint8ArayWithEncoder(a38: String): Array<UInt8> {
    hmsGlobalApiCall<Array<UInt8>>("utils", "uitlsStringToUnit8ArayWhitEncoder", {
        ctx => [a38.toJSValue(ctx)]
    })
}

public func unit8ArrayToStringWithDecoder(y37: Array<UInt8>): String {
    hmsGlobalApiCall<String>("utils", "unit8ArrayToStringWhitEncoder", {
        ctx => [toJSArray<UInt8>(ctx, y37, {
            ctx, item => item.toJSValue(ctx)
        })]
    })
}



