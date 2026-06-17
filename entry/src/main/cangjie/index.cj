package ohos_app_cangjie_entry

import ohos.ark_interop.JSModule
import ohos.ark_interop.JSContext
import ohos.ark_interop.JSCallInfo
import ohos.ark_interop.JSValue
import alipay.*
import ohos.base.ArrayLike
import std.collection.ArrayList
import std.collection.HashMap
import ohos.hilog.Hilog
import ohos.base.BusinessException
import ohos.ark_interop.JSHashMapEx
import ohos.ark_interop.JSFunction
import std.convert.*

func testGetVersion(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let value = callInfo[0].toString(runtime)
    let pay = Pay()
    runtime.string('temp').toJSValue()
}

func testStringToUnit8ArayWithEncoder(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let value = callInfo[0].toString(runtime)
    let arr = uitlsStringToUint8ArayWithEncoder(value)
    let list = ArrayList<JSValue>()
    for (i in arr) {
    	list.add(i.toJSValue(runtime))
    }
    let temp = list.toArray()
    runtime.array(temp).toJSValue()
}

func testUint8ArrayToStringWithDecoder(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let value = callInfo[0].toString(runtime)
    let valueList = value.split(',')
    let uintlist = ArrayList<UInt8>()
    for (i in valueList) {
    	uintlist.add(UInt8.parse(i))
    }
    let temp = uintlist.toArray()
    runtime.string(String.fromUtf8(temp)).toJSValue()
}

func testCJ(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let value = callInfo[0].toString(runtime)
    let result = "Hello----${value}"
    runtime.string(result).toJSValue()
}

func testRealPay(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let a = callInfo[0].toString()
    let b = callInfo[1].toBoolean()
    let payInstance = Pay()
    let mapReturn = HashMap<String, String>()
    let mm = Box<HashMap<String, String>>(HashMap<String, String>())
    Hilog.debug(0xFF00, "alipay demo", '外部暴露结果 ${mm}}')
    payInstance.pay({
        BusinessException,mapReturn =>
            if (let Some(v) <- mapReturn) {
            	Hilog.debug(0xFF00, "alipay demo", 'payInstance.pay ${v}')
                mm.value = v
            }
    }, a, n4:b)
    Hilog.debug(0xFF00, "alipay demo", '返回结果 mapReturn ${mapReturn}')   
    JSHashMapEx<String, String>(mm.value).toJSValue(runtime)
}

func testNavPay(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let d4 = callInfo[0].toString()
    let e4 = callInfo[1].toBoolean()
    let f4 = Option<(String, HashMap<String, String>) -> Unit>.None
    let g4 = callInfo[3]
    Hilog.debug(0xFF00, "alipay demo", 'g4Nav')
    let payInstance = Pay()
    let mapReturn = HashMap<String, String>()
    let mm = Box<HashMap<String, String>>(HashMap<String, String>())
    Hilog.debug(0xFF00, "alipay demo", '外部暴露结果 ${mm}}')

    payInstance.payWithNav({
        BusinessException,mapReturn =>
            if (let Some(v) <- mapReturn) {
            	Hilog.debug(0xFF00, "alipay demo", 'payInstance.pay ${v}')
                mm.value = v
            }
    }, d4, e4:e4, g4: callInfo[3])
    Hilog.debug(0xFF00, "alipay demo", '返回结果 mapReturn ${mapReturn}')
    JSHashMapEx<String, String>(mm.value).toJSValue(runtime)
}

func testPayInterceptorWithUrl(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    let m3 = callInfo[0].toString()
    let n3 = callInfo[1].toBoolean()
    let o3: JSFunction = callInfo[2].asFunction()
    let mapo3: (HashMap<String, String>) -> Unit = {
        m =>
            Hilog.debug(0xFF00, "alipay demo", 'mapo3: hashmap: ${m}')
            JSHashMapEx<String, String>(m).toJSValue(runtime)
    }

    let payInstance = Pay()
    let ans = payInstance.payInterceptorWithUrl(m3, n3, mapo3)
    Hilog.debug(0xFF00, "alipay demo", 'payInterceptorWithUrl ${ans}')
    runtime.boolean(ans).toJSValue()
}

func testTestpay(runtime: JSContext, callInfo: JSCallInfo): JSValue {
    runtime.boolean(false).toJSValue()
}

let EXPORT_MODULE = JSModule.registerModule {
    runtime, exports => exports["testCJ"] = runtime.function(testCJ).toJSValue()
    exports["testStringToUnit8ArayWithEncoder"] = runtime.function(testStringToUnit8ArayWithEncoder).toJSValue()
    exports["testGetVersion"] = runtime.function(testGetVersion).toJSValue()
    exports["testTestpay"] = runtime.function(testTestpay).toJSValue()
    exports["testUint8ArrayToStringWithDecoder"] = runtime.function(testUint8ArrayToStringWithDecoder).toJSValue()
    exports["testRealPay"] = runtime.function(testRealPay).toJSValue()
    exports["testNavPay"] = runtime.function(testNavPay).toJSValue()
    exports["testPayInterceptorWithUrl"] = runtime.function(testPayInterceptorWithUrl).toJSValue()
}
