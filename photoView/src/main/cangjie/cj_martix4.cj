/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package photoView

public class TranslateOptionInterop {
    public TranslateOptionInterop(
        public var x!: Float64 = 0.0,
        public var y!: Float64 = 0.0,
        public var z!: Float64 = 0.0
    ) {}

    func toJSValue(context: JSContext): JSValue {
        let obj = context.object()
        obj["x"] = x.toJSValue(context)
        obj["y"] = y.toJSValue(context)
        obj["z"] = z.toJSValue(context)
        obj.toJSValue()
    }
}

public class ScaleOptionInterop {
    public ScaleOptionInterop(
        public var x!: Float64 = 1.0,
        public var y!: Float64 = 1.0,
        public var z!: Float64 = 1.0,
        public var centerX!: Float64 = 0.0,
        public var centerY!: Float64 = 0.0
    ) {}

    func toJSValue(context: JSContext): JSValue {
        let obj = context.object()
        obj["x"] = x.toJSValue(context)
        obj["y"] = y.toJSValue(context)
        obj["z"] = z.toJSValue(context)
        obj["centerX"] = centerX.toJSValue(context)
        obj["centerY"] = centerY.toJSValue(context)
        obj.toJSValue()
    }
}

public class RotateOptionInterop {
    public RotateOptionInterop(
        public var x!: Float64 = 0.0,
        public var y!: Float64 = 0.0,
        public var z!: Float64 = 0.0,
        public var centerX!: Float64 = 0.0,
        public var centerY!: Float64 = 0.0,
        public var angle!: Float64 = 0.0
    ) {}

    func toJSValue(context: JSContext): JSValue {
        let obj = context.object()
        obj["x"] = x.toJSValue(context)
        obj["y"] = y.toJSValue(context)
        obj["z"] = z.toJSValue(context)
        obj["centerX"] = centerX.toJSValue(context)
        obj["centerY"] = centerY.toJSValue(context)
        obj["angle"] = angle.toJSValue(context)
        obj.toJSValue()
    }
}

public class Matrix4TransitInterop {
    var arkts_object: JSObject

    protected init(jsObj: JSObject) {
        this.arkts_object = jsObj
    }

    /**
     * Matrix translation function, which can add the x-axis, Y-axis, or Z-axis translation effect to the current matrix.
     *
     * @param { TranslateOptionInterop } options
     * @returns { Matrix4TransitInterop } Return to Matrix4TransitInterop
     * @syscap SystemCapability.ArkUI.ArkUI.Full
     * @brief translate(options: TranslateOptionInterop): Matrix4TransitInterop
     */
    public func translate(options: TranslateOptionInterop): This {
        jsObjApiCall<Matrix4TransitInterop>(arkts_object, "translate", {ctx => [options.toJSValue(ctx)]}) {
            ctx, info => Matrix4TransitInterop.fromJSValue(ctx, info)
        }
        this
    }
    /**
     * Scaling function of the Matrix, which can add the x-axis, Y-axis, or Z-axis scaling effect to the current matrix.
     *
     * @param { ScaleOptionInterop } options
     * @returns { Matrix4TransitInterop } Return to Matrix4TransitInterop
     * @syscap SystemCapability.ArkUI.ArkUI.Full
     * @brief scale(options: ScaleOptionInterop): Matrix4TransitInterop
     */
    public func scale(options: ScaleOptionInterop): This {
        jsObjApiCall<Matrix4TransitInterop>(arkts_object, "scale", {ctx => [options.toJSValue(ctx)]}) {
            ctx, info => Matrix4TransitInterop.fromJSValue(ctx, info)
        }
        this
    }

    /**
     * Rotation function of the Matrix. You can add the x-axis, Y-axis, or Z-axis rotation effect to the current matrix.
     *
     * @param { RotateOptionInterop } options
     * @returns { Matrix4TransitInterop } Return to Matrix4TransitInterop
     * @syscap SystemCapability.ArkUI.ArkUI.Full
     * @brief rotate(options: RotateOptionInterop): Matrix4TransitInterop
     */
    public func rotate(options: RotateOptionInterop): This {
        jsObjApiCall<Matrix4TransitInterop>(arkts_object, "rotate", {ctx => [options.toJSValue(ctx)]}) {
            ctx, info => Matrix4TransitInterop.fromJSValue(ctx, info)
        }
        this
    }

    public func toJSValue(_: JSContext): JSValue {
        arkts_object.toJSValue()
    }

    static func fromJSValue(context: JSContext, input: JSValue): Matrix4TransitInterop {
        Matrix4TransitInterop(input.asObject(context))
    }
}

public func ohosMatrixApiCall(moduleName: String, funcName: String, args: Array<JSValue>): JSValue {
    let ctx = getMainContext()
    let obj = ctx.global.callMethod("requireNativeModule", moduleName.toJSValue(ctx)).asObject()
    return obj.callMethod(funcName, args)
}

public func initialize(options: Array<Float64>): Matrix4TransitInterop {
    let mat: Array<Float64>
    if (options.size != 16) {
        mat = [1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0, 0.0, 0.0, 0.0, 0.0, 1.0]
    } else {
        mat = options
    }
    Matrix4TransitInterop.fromJSValue(getMainContext(),
        ohosMatrixApiCall("ohos.matrix4", "init", arrayObj2JSValueBase<Float64>(options, getCtx())))
}

public func identity(): Matrix4TransitInterop {
    Matrix4TransitInterop.fromJSValue(getMainContext(), ohosMatrixApiCall("ohos.matrix4", "identity", []))
}
