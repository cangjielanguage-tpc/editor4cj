package alipay

import kit.PerformanceAnalysisKit.Hilog
import ohos.ark_interop.*
import ohos.ark_interop_helper.*
import ohos.base.*
import std.collection.HashMap
import ohos.ark_interop_advance.JSInteropType<T>
public class Pay {
    public Pay(let arkts_object: JSObject) {
    }
    public init(){
        let ctx = getMainContext()
        if (ctx.isInBindThread()) {
            let clazz = ctx.global["Pay"].asClass()
            arkts_object = clazz.new().asObject()
            
        } else {
        	let f = spawn(Main) {
                let clazz = ctx.global["Pay"].asClass()
                return clazz.new().asObject()        
        	}
            arkts_object = f.get()
        }
    }
    
    public mut prop version: String{

        get(){
            checkThreadAndCall<String>(getMainContext()) {
                ctx: JSContext => String.fromJSValue(ctx, arkts_object["version"])
            }
        }

        set(v){
            checkThreadAndCall<Unit>(getMainContext()){
                ctx: JSContext => arkts_object["version"] = v.toJSValue(ctx)
            }
        }
    }

    public func getVersion(): String{

        jsObjApiCall<String>(arkts_object, "getVersion", emptyArg)
    }

    public func pay(callback: (?BusinessException, ?HashMap<String, String>) -> Unit,m4: String, n4!: ?Bool = None): Unit {
        let map = HashMap<String, String>()
        jsObjApiCallPromise<HashMap<String, String>>(arkts_object, "pay", callback, {
            ctx => [m4.toJSValue(ctx), (n4?.toJSValue(ctx)) ?? ctx.undefined().toJSValue()]
        }, {ctx, info => Hilog.debug(0xFF00, "alipay_demo", "jsObjApiCallPromise 支付结果: ${JSHashMapEx<String,String>.fromJSValue(ctx,info).toHashMap()}")
        JSHashMapEx<String,String>.fromJSValue(ctx,info).toHashMap()

        })
    }

    public func payWithNav(callback: (?BusinessException, ?HashMap<String, String>) -> Unit,d4: String, e4!: ?Bool = None, f4!: ?(String, HashMap<String, Object>)->Unit = None,
        g4!: ?JSValue = None): Unit {
         jsObjApiCallPromise<HashMap<String, String>>(arkts_object, "payWithNav", callback, {
            ctx => [d4.toJSValue(ctx), (e4?.toJSValue(ctx)) ?? ctx.undefined().toJSValue(), ctx.undefined().toJSValue(), g4 ?? ctx.undefined().toJSValue()]
         }) {
            ctx,  info => Hilog.debug(0xFF00, "alipay_demo", "payWithNav : ${JSHashMapEx<String,String>.fromJSValue(ctx,info).toHashMap()}")
        JSHashMapEx<String,String>.fromJSValue(ctx,info).toHashMap()
         }
    }

    public func payInterceptorWithUrl(m3: String, n3: Bool, o3: (HashMap<String, String>) -> Unit): Bool {
        // (HashMap<String, String>) -> Unit
        jsObjApiCall<Bool>(arkts_object, "payInterceptorWithUrl", {
            ctx => [m3.toJSValue(ctx), n3.toJSValue(ctx), ctx.function({
                context, callInfo => o3(JSHashMapEx<String,String>.fromJSValue(ctx,callInfo[0]).toHashMap())
                context.undefined().toJSValue()}).toJSValue()
        ]})
    }

    public func toJSValue(context: JSContext): JSValue {
        this.arkts_object.toJSValue()
    }

    public func fromJSValue(context: JSContext, input: JSValue): Pay {
        Pay(input.asObject())
    }
}
