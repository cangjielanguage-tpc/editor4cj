package alipay

import ohos.ark_interop.*

public func uitlsStringToUint8ArrayWithEncoder(a38: String): Array<UInt8> {
    hmsGlobalApiCall<Array<UInt8>>("utils", "uitlsStringToUint8ArrayWithEncoder", {
        ctx => [a38.toJSValue(ctx)]
    })
}

public func unit8ArrayToStringWithDecoder(y37: Array<UInt8>): String {
    hmsGlobalApiCall<String>("utils", "unit8ArrayToStringWithDecoder", {
        ctx => [toJSArray<UInt8>(ctx, y37, {
            ctx, item => item.toJSValue(ctx)
        })]
    })
}



