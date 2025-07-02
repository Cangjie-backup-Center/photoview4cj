/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */

package photoView

class GestureInterop {
    public static func create(priority: GesturePriorityInnerInterop, mask: GestureMaskInterop): Unit {
        jsObjApiCallNotT(getGlobalObject("Gesture"), "create", {ctx => [priority.toJSValue(ctx), mask.toJSValue(ctx)]})
    }

    public static func pop(): Unit {
        jsObjApiCallNotT(getGlobalObject("Gesture"), "pop")
    }
}

public open class GestureTypeInterop {
    protected open func create(): Unit {}
    protected open func pop(): Unit {}
}

public interface CommonInteropMethod<T> {
    func gestureInterop(gesture: GestureTypeInterop, mask: GestureMaskInterop): T {
        GestureInterop.create(GesturePriorityInnerInterop.Low, mask)
        gesture.create()
        gesture.pop()
        GestureInterop.pop()
        (this as T).getOrThrow()
    }

    func gestureInterop(gesture: GestureTypeInterop): T {
        this.gestureInterop(gesture, GestureMaskInterop.Normal)
    }
}

enum GesturePriorityInnerInterop {
    | Low
    | High
    | Parallel

    func toJSValue(context: JSContext) {
        match (this) {
            case Low => 0.toJSValue(context)
            case High => 1.toJSValue(context)
            case Parallel => 2.toJSValue(context)
        }
    }
}

public enum PanDirectionInterop {
    | None
    | Left
    | Right
    | Horizontal
    | Up
    | Down
    | Vertical
    | All
    | Computed(Int32)

    func getValue(): Int32 {
        match (this) {
            case None => 0
            case Left => 1
            case Right => 2
            case Horizontal => 3
            case Up => 4
            case Down => 8
            case Vertical => 12
            case All => 15
            case Computed(value) => value
            case _ => throw Exception("not support type")
        }
    }

    func toJSValue(context: JSContext) {
        match (this) {
            case None => 0.toJSValue(context)
            case Left => 1.toJSValue(context)
            case Right => 2.toJSValue(context)
            case Horizontal => 3.toJSValue(context)
            case Up => 4.toJSValue(context)
            case Down => 8.toJSValue(context)
            case Vertical => 12.toJSValue(context)
            case All => 15.toJSValue(context)
            case Computed(value) => value.toJSValue(context)
            case _ => throw Exception("not support type")
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): PanDirectionInterop {
        match (Int32.fromJSValue(context, input)) {
            case 0 => None
            case 1 => Left
            case 2 => Right
            case 3 => Horizontal
            case 4 => Up
            case 8 => Down
            case 12 => Vertical
            case 15 => All
            case _ => Computed(Int32.fromJSValue(context, input))
        }
    }

    public operator func |(right: PanDirectionInterop): PanDirectionInterop {
        Computed(this.getValue() | right.getValue())
    }

    public operator func &(right: PanDirectionInterop): PanDirectionInterop {
        Computed(this.getValue() & right.getValue())
    }
}

public enum SwipeDirectionInterop {
    | None
    | Horizontal
    | Vertical
    | All

    func toJSValue(context: JSContext) {
        match (this) {
            case None => 0.toJSValue(context)
            case Horizontal => 1.toJSValue(context)
            case Vertical => 2.toJSValue(context)
            case All => 3.toJSValue(context)
            case _ => throw Exception("not support type")
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): SwipeDirectionInterop {
        match (Int32.fromJSValue(context, input)) {
            case 0 => None
            case 1 => Horizontal
            case 2 => Vertical
            case 3 => All
            case _ => throw IllegalArgumentException("unknown value")
        }
    }
}

public class PanGestureOptionsInterop <: InteropObjectBase {
    public init(fingers!: Int32 = 1, direction!: PanDirectionInterop = PanDirectionInterop.All, distance!: Float64 = 5.0) {
        super(
            "PanGestureOptions",
            {
                ctx: JSContext =>
                let obj = getCtx().object()
                obj["fingers"] = fingers.toJSValue(ctx)
                obj["direction"] = direction.toJSValue(ctx)
                obj["distance"] = distance.toJSValue(ctx)
                return [obj.toJSValue()]
            }(getCtx())
        )
    }

    init(obj: JSObject) {
        super(obj)
    }

    public func setDirection(value: PanDirectionInterop): Unit {
        callMethod("setDirection", {ctx => [value.toJSValue(ctx)]})
    }
    public func setDistance(value: Float64): Unit {
        callMethod("setDistance", {ctx => [value.toJSValue(ctx)]})
    }
    public func setFingers(value: Float64): Unit {
        callMethod("setFingers", {ctx => [value.toJSValue(ctx)]})
    }
    public func getDirection(): PanDirectionInterop {
        let res = callMethod("getDirection")
        PanDirectionInterop.fromJSValue(getCtx(), res)
    }

    static func fromJSValue(context: JSContext, input: JSValue): PanGestureOptionsInterop {
        PanGestureOptionsInterop(input.asObject(context))
    }
}

public enum GestureModeInterop {
    | Sequence
    | Parallel
    | Exclusive

    func toJSValue(context: JSContext) {
        match (this) {
            case Sequence => 0.toJSValue(context)
            case Parallel => 1.toJSValue(context)
            case Exclusive => 2.toJSValue(context)
            case _ => throw Exception("not support type")
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): GestureModeInterop {
        match (Int32.fromJSValue(context, input)) {
            case 0 => Sequence
            case 1 => Parallel
            case 2 => Exclusive
            case _ => throw IllegalArgumentException("unknown value")
        }
    }
}

public class GestureGroupInterop <: GestureTypeInterop {
    private let mode: GestureModeInterop
    private let gesture: Array<GestureTypeInterop>
    private var onCancelCallback: Option<() -> Unit> = Option.None

    public init(mode: GestureModeInterop, gesture: Array<GestureTypeInterop>) {
        this.mode = mode
        this.gesture = gesture
    }

    public func onCancel(callback: () -> Unit): This {
        this.onCancelCallback = callback
        this
    }

    protected func create(): Unit {
        jsObjApiCallNotT(getGlobalObject("GestureGroup"), "create", {ctx => [mode.toJSValue(ctx)]})
        for (item in gesture) {
            item.create()
            item.pop()
        }
        match (this.onCancelCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback()
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("GestureGroup"), "onCancel", {ctx => [argFunc]})
            case None => ()
        }
    }

    protected func pop(): Unit {
        jsObjApiCallNotT(getGlobalObject("GestureGroup"), "pop")
    }
}

public enum GestureMaskInterop {
    | Normal
    | IgnoreInternal

    func toJSValue(context: JSContext) {
        match (this) {
            case Normal => 0.toJSValue(context)
            case IgnoreInternal => 1.toJSValue(context)
            case _ => throw Exception("not support type")
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): GestureMaskInterop {
        match (Int32.fromJSValue(context, input)) {
            case 0 => Normal
            case 1 => IgnoreInternal
            case _ => throw IllegalArgumentException("unknown value")
        }
    }
}

public class TapGestureInterop <: GestureTypeInterop {
    private let count: Int32
    private let fingers: Int32
    private var onActionCallback: Option<(GestureEventInterop) -> Unit> = Option.None

    public init(count!: Int32 = 1, fingers!: Int32 = 1) {
        this.count = count
        this.fingers = fingers
    }

    public func tag(tag: String): This {
        jsObjApiCallNotT(getGlobalObject("TapGesture"), "tag", {ctx => [tag.toJSValue(getCtx())]})
        this
    }

    public func onAction(callback: (GestureEventInterop) -> Unit): This {
        this.onActionCallback = callback
        this
    }

    protected func create(): Unit {
        let obj = getCtx().object()
        obj["fingers"] = this.fingers.toJSValue(getCtx())
        obj["count"] = this.count.toJSValue(getCtx())

        jsObjApiCallNotT(getGlobalObject("TapGesture"), "create", {ctx => [obj.toJSValue()]})
        match (this.onActionCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("TapGesture"), "onAction", {ctx => [argFunc]})
            case None => ()
        }
    }

    protected func pop(): Unit {
        jsObjApiCallNotT(getGlobalObject("TapGesture"), "pop")
    }
}

public open class BaseEventInterop <: InteropObjectBase {

    protected BaseEventInterop(obj: JSObject) {
        super(obj)
    }

    public prop target: EventTarget {
        get() {
            EventTarget.fromJSValue(getCtx(), getProp("target"))
        }
    }

    public prop timestamp: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("timestamp"))
        }
    }

    public prop source: SourceType {
        get() {
            SourceType.fromJSValue(getCtx(), getProp("source"))
        }
    }

    public prop axisHorizontal: Option<Float64> {
        get() {
            if (getProp("axisHorizontal").isUndefined()) {
                None
            } else {
                Float64.fromJSValue(getCtx(), getProp("axisHorizontal"))
            }
        }
    }

    public prop axisVertical: Option<Float64> {
        get() {
            if (getProp("axisVertical").isUndefined()) {
                None
            } else {
                Float64.fromJSValue(getCtx(), getProp("axisVertical"))
            }
        }
    }

    public prop pressure: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("pressure"))
        }
    }

    public prop tiltX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("tiltX"))
        }
    }

    public prop tiltY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("tiltY"))
        }
    }

    public prop sourceTool: SourceToolInterop {
        get() {
            SourceToolInterop.fromJSValue(getCtx(), getProp("sourceTool"))
        }
    }

    public prop deviceId: Option<Float64> {
        get() {
            if (getProp("deviceId").isUndefined()) {
                None
            } else {
                Float64.fromJSValue(getCtx(), getProp("deviceId"))
            }
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): BaseEventInterop {
        BaseEventInterop(input.asObject(context))
    }
}

extend EventTarget {
    static func fromJSValue(_: JSContext, input: JSValue): EventTarget {
        let obj = input.asObject()
        EventTarget(Area.fromJSValue(getCtx(), obj["area"]))
    }
}

extend SourceType {
    func toJSValue(context: JSContext) {
        match (this) {
            case Unknown => 0.toJSValue(context)
            case Mouse => 1.toJSValue(context)
            case TouchScreen => 2.toJSValue(context)
            case _ => throw Exception("not support type")
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): SourceType {
        match (Int32.fromJSValue(context, input)) {
            case 0 => Unknown
            case 1 => Mouse
            case 2 => TouchScreen
            case _ => throw IllegalArgumentException("unknown value")
        }
    }
}

extend Area {
    static func fromJSValue(_: JSContext, input: JSValue): Area {
        let obj = input.asObject()
        Area(
            convertJSValueToLength(getCtx(), obj["width"]).value,
            convertJSValueToLength(getCtx(), obj["height"]).value,
            Position.fromJSValue(getCtx(), obj["position"]),
            Position.fromJSValue(getCtx(), obj["globalPosition"])
        )
    }
}

extend Position {
    func toJSValue(_: JSContext) {
        let ret: JSObject = getCtx().object()
        ret["x"] = this.x.toJSValue(getCtx())
        ret["y"] = this.y.toJSValue(getCtx())
        ret.toJSValue()
    }
    static func fromJSValue(context: JSContext, input: JSValue): Position {
        if (input.isUndefined() || input.isNull()) {
            Position(0.0, 0.0)
        } else {
            let obj: JSObject = input.asObject(context)
            Position(
                Float64.fromJSValue(getCtx(), obj["x"]),
                Float64.fromJSValue(getCtx(), obj["y"])
            )
        }
    }
}

public enum SourceToolInterop {
    | Unknown
    | Finger
    | Pen
    | Mouse
    | Touchpad
    | Joystick

    func toJSValue(context: JSContext) {
        match (this) {
            case Unknown => 0.toJSValue(context)
            case Finger => 1.toJSValue(context)
            case Pen => 2.toJSValue(context)
            case Mouse => 7.toJSValue(context)
            case Touchpad => 9.toJSValue(context)
            case Joystick => 10.toJSValue(context)
            case _ => throw Exception("not support type")
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): SourceToolInterop {
        match (Int32.fromJSValue(context, input)) {
            case 0 => Unknown
            case 1 => Finger
            case 2 => Pen
            case 7 => Mouse
            case 9 => Touchpad
            case 10 => Joystick
            case _ => throw IllegalArgumentException("unknown value")
        }
    }
}

public class GestureEventInterop <: BaseEventInterop {
    protected init(obj: JSObject) {
        super(obj)
    }

    public prop repeat: Bool {
        get() {
            Bool.fromJSValue(getCtx(), getProp("repeat"))
        }
    }
    public prop fingerList: ArrayList<FingerInfoInterop> {
        get() {
            let res = ArrayList<FingerInfoInterop>([])
            let jsArray = getProp("fingerList").asArray()
            for (i in 0..jsArray.size) {
                res.add(FingerInfoInterop.fromJSValue(getCtx(), jsArray[i]))
            }
            res
        }
    }
    public prop offsetX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("offsetX"))
        }
    }
    public prop offsetY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("offsetY"))
        }
    }
    public prop angle: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("angle"))
        }
    }
    public prop speed: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("speed"))
        }
    }
    public prop scale: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("scale"))
        }
    }
    public prop pinchCenterX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("pinchCenterX"))
        }
    }
    public prop pinchCenterY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("pinchCenterY"))
        }
    }
    public prop velocityX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("velocityX"))
        }
    }
    public prop velocityY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("velocityY"))
        }
    }
    public prop velocity: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("velocity"))
        }
    }

    protected static func fromJSValue(context: JSContext, input: JSValue): GestureEventInterop {
        GestureEventInterop(input.asObject(context))
    }
}

public class TapGestureEventInterop <: BaseGestureEventInterop {
    protected init(obj: JSObject) {
        super(obj)
    }

    static func fromJSValue(context: JSContext, input: JSValue): TapGestureEventInterop {
        TapGestureEventInterop(input.asObject(context))
    }
}

public open class BaseGestureEventInterop <: BaseEventInterop {
    protected init(obj: JSObject) {
        super(obj)
    }

    public prop fingerList: ArrayList<FingerInfoInterop> {
        get() {
            let res = ArrayList<FingerInfoInterop>([])
            let jsArray = getProp("fingerList").asArray()
            for (i in 0..jsArray.size) {
                res.add(FingerInfoInterop.fromJSValue(getCtx(), jsArray[i]))
            }
            res
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): BaseGestureEventInterop {
        BaseGestureEventInterop(input.asObject(context))
    }

    static func CastFromJSValue(context: JSContext, input: JSValue, `type`: GestureTypesInterop): BaseGestureEventInterop {
        match (`type`) {
            case TAP_GESTURE => TapGestureEventInterop(input.asObject(context))
            case LONG_PRESS_GESTURE => LongPressGestureEventInterop(input.asObject(context))
            case PAN_GESTURE => PanGestureEventInterop(input.asObject(context))
            case PINCH_GESTURE => PinchGestureEventInterop(input.asObject(context))
            case SWIPE_GESTURE => SwipeGestureEventInterop(input.asObject(context))
            case ROTATION_GESTURE => TapGestureEventInterop(input.asObject(context))
            case DRAG => BaseGestureEventInterop(input.asObject(context))
            case CLICK => BaseGestureEventInterop(input.asObject(context))
            case _ => BaseGestureEventInterop(input.asObject(context))
        }
    }
}

public enum GestureTypesInterop {
    | TAP_GESTURE
    | LONG_PRESS_GESTURE
    | PAN_GESTURE
    | PINCH_GESTURE
    | SWIPE_GESTURE
    | ROTATION_GESTURE
    | DRAG
    | CLICK

    func toJSValue(context: JSContext) {
        match (this) {
            case TAP_GESTURE => 0.toJSValue(context)
            case LONG_PRESS_GESTURE => 1.toJSValue(context)
            case PAN_GESTURE => 2.toJSValue(context)
            case PINCH_GESTURE => 3.toJSValue(context)
            case SWIPE_GESTURE => 4.toJSValue(context)
            case ROTATION_GESTURE => 5.toJSValue(context)
            case DRAG => 6.toJSValue(context)
            case CLICK => 7.toJSValue(context)
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): GestureTypesInterop {
        match (Int32.fromJSValue(context, input)) {
            case 0 => TAP_GESTURE
            case 1 => LONG_PRESS_GESTURE
            case 2 => PAN_GESTURE
            case 3 => PINCH_GESTURE
            case 4 => SWIPE_GESTURE
            case 5 => ROTATION_GESTURE
            case 6 => DRAG
            case 7 => CLICK
            case _ => throw IllegalArgumentException("unknown value")
        }
    }
}

public class FingerInfoInterop <: InteropObjectBase {
    public FingerInfoInterop(
        id: Float64,
        globalX: Float64,
        globalY: Float64,
        localX: Float64,
        localY: Float64,
        displayX: Float64,
        displayY: Float64
    ) {
        super(getCtx().object())
        setProp("id", id.toJSValue(getCtx()))
        setProp("globalX", globalX.toJSValue(getCtx()))
        setProp("globalY", globalY.toJSValue(getCtx()))
        setProp("localX", localX.toJSValue(getCtx()))
        setProp("localY", localY.toJSValue(getCtx()))
        setProp("displayX", displayX.toJSValue(getCtx()))
        setProp("displayY", displayY.toJSValue(getCtx()))
    }

    init(obj: JSObject) {
        super(obj)
    }

    public prop id: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("id"))
        }
    }
    public prop globalX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("globalX"))
        }
    }
    public prop globalY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("globalY"))
        }
    }
    public prop localX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("localX"))
        }
    }
    public prop localY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("localY"))
        }
    }
    public prop displayX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("displayX"))
        }
    }
    public prop displayY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("displayY"))
        }
    }
    static func fromJSValue(context: JSContext, input: JSValue): FingerInfoInterop {
        FingerInfoInterop(input.asObject(context))
    }
}

extend Flex <: CommonInteropMethod<Flex> {}

public class LongPressGestureEventInterop <: BaseGestureEventInterop {
    protected init(obj: JSObject) {
        super(obj)
    }

    public prop repeat: Bool {
        get() {
            Bool.fromJSValue(getCtx(), getProp("repeat"))
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): LongPressGestureEventInterop {
        LongPressGestureEventInterop(input.asObject(context))
    }
}

public class PanGestureEventInterop <: BaseGestureEventInterop {
    protected init(obj: JSObject) {
        super(obj)
    }

    public prop offsetX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("offsetX"))
        }
    }
    public prop offsetY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("offsetY"))
        }
    }
    public prop velocityX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("velocityX"))
        }
    }
    public prop velocityY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("velocityY"))
        }
    }
    public prop velocity: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("velocity"))
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): PanGestureEventInterop {
        PanGestureEventInterop(input.asObject(context))
    }
}

public class PinchGestureEventInterop <: BaseGestureEventInterop {
    protected init(obj: JSObject) {
        super(obj)
    }

    public prop scale: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("scale"))
        }
    }
    public prop pinchCenterX: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("pinchCenterX"))
        }
    }
    public prop pinchCenterY: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("pinchCenterY"))
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): PinchGestureEventInterop {
        PinchGestureEventInterop(input.asObject(context))
    }
}

public class SwipeGestureEventInterop <: BaseGestureEventInterop {
    protected init(obj: JSObject) {
        super(obj)
    }

    public prop angle: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("angle"))
        }
    }
    public prop speed: Float64 {
        get() {
            Float64.fromJSValue(getCtx(), getProp("speed"))
        }
    }

    static func fromJSValue(context: JSContext, input: JSValue): SwipeGestureEventInterop {
        SwipeGestureEventInterop(input.asObject(context))
    }
}

public class PanGestureInterop <: GestureTypeInterop {
    private var fingers: Option<Int32> = Option.None
    private var direction: Option<PanDirectionInterop> = Option.None
    private var distance: Option<Float64> = Option.None
    private var panGestureOptions: Option<PanGestureOptionsInterop> = Option.None
    private var onActionStartCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionUpdateCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionEndCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionCancelCallback: Option<() -> Unit> = Option.None

    public init(fingers!: Int32 = 1, direction!: PanDirectionInterop = PanDirectionInterop.All, distance!: Float64 = 5.0) {
        this.fingers = fingers
        this.direction = direction
        this.distance = distance
    }

    public func tag(tag: String): This {
        jsObjApiCallNotT(getGlobalObject("PanGesture"), "tag", {ctx => [tag.toJSValue(getCtx())]})
        this
    }

    public init(panGestureOptions: PanGestureOptionsInterop) {
        this.panGestureOptions = panGestureOptions
    }

    public func onActionStart(callback: (GestureEventInterop) -> Unit): This {
        this.onActionStartCallback = callback
        this
    }

    public func onActionUpdate(callback: (GestureEventInterop) -> Unit): This {
        this.onActionUpdateCallback = callback
        this
    }

    public func onActionEnd(callback: (GestureEventInterop) -> Unit): This {
        this.onActionEndCallback = callback
        this
    }

    public func onActionCancel(callback: () -> Unit): This {
        this.onActionCancelCallback = callback
        this
    }

    protected func create(): Unit {
        match (this.panGestureOptions) {
            case Some(val) => jsObjApiCallNotT(getGlobalObject("PanGesture"), "create", {ctx => [val.toJSValue(getCtx())]})
            case None =>
                let obj = getCtx().object()
                obj["fingers"] = this.fingers.getOrThrow().toJSValue(getCtx())
                obj["direction"] = this.direction.getOrThrow().toJSValue(getCtx())
                obj["distance"] = this.distance.getOrThrow().toJSValue(getCtx())
                jsObjApiCallNotT(getGlobalObject("PanGesture"), "create", {ctx => [obj.toJSValue()]})
        }

        match (this.onActionStartCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PanGesture"), "onActionStart", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionUpdateCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PanGesture"), "onActionUpdate", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionEndCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PanGesture"), "onActionEnd", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionCancelCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback()
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PanGesture"), "onActionCancel", {ctx => [argFunc]})
            case None => ()
        }
    }

    protected func pop(): Unit {
        jsObjApiCallNotT(getGlobalObject("PanGesture"), "pop")
    }
}

public class LongPressGestureInterop <: GestureTypeInterop {
    private var fingers: Int32
    private var repeat: Bool
    private var duration: Int32
    private var onActionCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionEndCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionCancelCallback: Option<() -> Unit> = Option.None

    public init(fingers!: Int32 = 1, repeat!: Bool = false, duration!: Int32 = 500) {
        this.fingers = fingers
        this.repeat = repeat
        this.duration = duration
    }

    public func tag(tag: String): This {
        jsObjApiCallNotT(getGlobalObject("LongPressGesture"), "tag", {ctx => [tag.toJSValue(getCtx())]})
        this
    }

    public func onAction(callback: (GestureEventInterop) -> Unit): This {
        this.onActionCallback = callback
        this
    }

    public func onActionEnd(callback: (GestureEventInterop) -> Unit): This {
        this.onActionEndCallback = callback
        this
    }

    public func onActionCancel(callback: () -> Unit): This {
        this.onActionCancelCallback = callback
        this
    }

    protected func create(): Unit {
        let obj = getCtx().object()
        obj["fingers"] = this.fingers.toJSValue(getCtx())
        obj["repeat"] = this.repeat.toJSValue(getCtx())
        obj["duration"] = this.duration.toJSValue(getCtx())
        jsObjApiCallNotT(getGlobalObject("LongPressGesture"), "create", {ctx => [obj.toJSValue()]})

        match (this.onActionCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("LongPressGesture"), "onAction", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionEndCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("LongPressGesture"), "onActionEnd", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionCancelCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback()
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("LongPressGesture"), "onActionCancel", {ctx => [argFunc]})
            case None => ()
        }
    }

    protected func pop(): Unit {
        jsObjApiCallNotT(getGlobalObject("LongPressGesture"), "pop")
    }
}

public class PinchGestureInterop <: GestureTypeInterop {
    private var fingers: Int32
    private var distance: Float64
    private var onActionStartCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionUpdateCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionEndCallback: Option<(GestureEventInterop) -> Unit> = Option.None
    private var onActionCancelCallback: Option<() -> Unit> = Option.None

    public init(fingers!: Int32 = 2, distance!: Float64 = 5.0) {
        this.fingers = fingers
        this.distance = distance
    }

    public func tag(tag: String): This {
        jsObjApiCallNotT(getGlobalObject("PinchGesture"), "tag", {ctx => [tag.toJSValue(getCtx())]})
        this
    }

    public func onActionStart(callback: (GestureEventInterop) -> Unit): This {
        this.onActionStartCallback = callback
        this
    }

    public func onActionUpdate(callback: (GestureEventInterop) -> Unit): This {
        this.onActionUpdateCallback = callback
        this
    }

    public func onActionEnd(callback: (GestureEventInterop) -> Unit): This {
        this.onActionEndCallback = callback
        this
    }

    public func onActionCancel(callback: () -> Unit): This {
        this.onActionCancelCallback = callback
        this
    }

    protected func create(): Unit {
        let obj = getCtx().object()
        obj["fingers"] = this.fingers.toJSValue(getCtx())
        obj["distance"] = this.distance.toJSValue(getCtx())
        jsObjApiCallNotT(getGlobalObject("PinchGesture"), "create", {ctx => [obj.toJSValue()]})

        match (this.onActionStartCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PinchGesture"), "onActionStart", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionUpdateCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PinchGesture"), "onActionUpdate", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionEndCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PinchGesture"), "onActionEnd", {ctx => [argFunc]})
            case None => ()
        }

        match (this.onActionCancelCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback()
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("PinchGesture"), "onActionCancel", {ctx => [argFunc]})
            case None => ()
        }
    }

    protected func pop(): Unit {
        jsObjApiCallNotT(getGlobalObject("PinchGesture"), "pop")
    }
}

public class SwipeGestureInterop <: GestureTypeInterop {
    private let fingers: Int32
    private let direction: SwipeDirectionInterop
    private let speed: Float64
    private var onActionCallback: Option<(GestureEventInterop) -> Unit> = Option.None

    public init(fingers!: Int32 = 1, direction!: SwipeDirectionInterop = SwipeDirectionInterop.All, speed!: Float64 = 100.0) {
        this.fingers = fingers
        this.direction = direction
        this.speed = speed
    }

    public func tag(tag: String): This {
        jsObjApiCallNotT(getGlobalObject("SwipeGesture"), "tag", {ctx => [tag.toJSValue(getCtx())]})
        this
    }

    public func onAction(callback: (GestureEventInterop) -> Unit): This {
        this.onActionCallback = callback
        this
    }

    protected func create(): Unit {
        let obj = getCtx().object()
        obj["fingers"] = this.fingers.toJSValue(getCtx())
        obj["direction"] = this.direction.toJSValue(getCtx())
        obj["speed"] = this.speed.toJSValue(getCtx())

        jsObjApiCallNotT(getGlobalObject("SwipeGesture"), "create", {ctx => [obj.toJSValue()]})
        match (this.onActionCallback) {
            case Some(callback) =>
                let argFunc = getCtx().function(
                    {
                        context: JSContext, callInfo: JSCallInfo =>
                        callback(GestureEventInterop.fromJSValue(context, callInfo[0]))
                        getCtx().undefined().toJSValue()
                    }
                ).toJSValue()
                jsObjApiCallNotT(getGlobalObject("SwipeGesture"), "onAction", {ctx => [argFunc]})
            case None => ()
        }
    }

    protected func pop(): Unit {
        jsObjApiCallNotT(getGlobalObject("SwipeGesture"), "pop")
    }
}

