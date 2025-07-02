/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package photoView

import ohos.state_macro_manage.*

@Observed
public class PhotoViewModel {
    @Publish
    var screenHeight: Float64 = 0.0
    @Publish
    var screenWidth: Float64 = 0.0
    @Publish
    var pntX: Float64 = 0.0
    @Publish
    var pntY: Float64 = 0.0
    @Publish
    var strSrc: String = ""
    @Publish
    var resourceSrc: ?AppResource = Option<AppResource>.None
    @Publish
    var pixelSrc: ?PixelMap = Option<PixelMap>.None
    @Publish
    var pixelSrcValue: Array<Byte> = []
    @Publish
    var sWidth: Float64 = 0.0
    @Publish
    var sHeight: Float64 = 0.0
    @Publish
    var componentWidth: Float64 = 0.0
    @Publish
    var componentHeight: Float64 = 0.0
    @Publish
    var baseAngle: Float64 = 0.0
    @Publish
    var rotateAngle: Float64 = 0.0
    @Publish
    public var scale: Float64 = 1.0
    @Publish
    public var preScale: Float64 = 1.0
    @Publish
    var currentScale: Float64 = 1.0
    @Publish
    var animate: Bool = false //  是否可手势缩放
    @Publish
    var imageFit: ImageFit = ImageFit.Contain
    @Publish
    public var scaleMin: Float64 = 1.0
    @Publish
    var scaleMed: Float64 = 2.0
    @Publish
    var scaleMax: Float64 = 3.0
    @Publish
    var isZoom: Bool = true
    @Publish
    var centerX: Float64 = 0.0
    @Publish
    var centerY: Float64 = 0.0
    @Publish
    var centerZ: Float64 = 0.0
    @Publish
    var offsetX: Float64 = 0.0
    @Publish
    var offsetY: Float64 = 0.0
    @Publish
    var preOffsetX: Float64 = 0.0
    @Publish
    var preOffsetY: Float64 = 0.0
    @Publish
    var verticalEnd: Bool = false
    //缩放后 平移到半屏边界的填充值
    @Publish
    var startOffsetX: Float64 = 10.0
    @Publish
    var startOffsetY: Float64 = 23.0
    var photoTapListener: ?OnPhotoTapListener = Option<OnPhotoTapListener>.None
    var doubleTapListener: ?OnDoubleTapListener = Option<OnDoubleTapListener>.None
    var longPressListener: ?OnLongPressListener = Option<OnLongPressListener>.None
    var clickListener: ?OnClickListener = Option<OnClickListener>.None
    var matrixChangedListener: ?OnMatrixChangedListener = Option<OnMatrixChangedListener>.None
    var viewTapListener: ?OnViewTapListener = Option<OnViewTapListener>.None
    var viewDragListener: ?OnViewDragListener = Option<OnViewDragListener>.None
    var scaleChangeListener: ?OnScaleChangedListener = Option<OnScaleChangedListener>.None
    var outsidePhotoTapListener: ?OnOutsidePhotoTapListener = Option<OnOutsidePhotoTapListener>.None
    var onSwipeListener: ?OnSwipeListener = Option<OnSwipeListener>.None
    @Publish
    var rect: ?RectF = Option<RectF>.None
    @Publish
    var iterations: Float64 = 0.0
    @Publish
    var mZoomDuration: Int32 = 200
    @Publish
    var scaledDensity: Float64 = 0.0
    @Publish
    var isZooming: Bool = false
    @Publish
    var dragging: Bool = false
    @Publish
    var contentHeight: Float64 = 0.0
    @Publish
    var contentWidth: Float64 = 0.0
    @Publish
    var contentOffSetX: Float64 = 0.0
    @Publish
    var contentOffSetY: Float64 = 0.0
    @Publish
    var previewImageStr: String = ""
    @Publish
    var previewImageResource: ?AppResource = Option<AppResource>.None
    @Publish
    var previewImagePixelMap: ?PixelMap = Option<PixelMap>.None
    @Publish
    var previewImagePixelMapValue: Array<Byte> = []
    @Publish
    var panDirection19: PanDirection = PanDirection.None
    @Publish
    var panDirection: PanDirectionInterop = PanDirectionInterop.None
    @Publish
    var swipeDirection19: SwipeDirection = SwipeDirection.Horizontal
    @Publish
    var swipeDirection: SwipeDirectionInterop = SwipeDirectionInterop.Horizontal
    @Publish
    var cacheSwipeDirection19: SwipeDirection = SwipeDirection.Horizontal
    @Publish
    var cacheSwipeDirection: SwipeDirectionInterop = SwipeDirectionInterop.Horizontal
    @Publish
    var childSpan: Bool = false
    @Publish
    var parentIsSwiper: Bool = false
    @Publish
    var matrix19: Matrix4Transit = Matrix4.identity()
    @Publish
    var matrix: Matrix4TransitInterop = identity()
    //是否拖拽到边界
    var isBoundary_X: Bool = false
    var isBoundary_Y: Bool = false
    // 是否双指缩放
    var isPinch: Bool = false
    //是否垂直滑动
    var vertical: Bool = false
    //是否启动滑动
    var enableSwipe: Bool = true
    // 拖拽手势参数
    var panOption19: PanGestureOptions = PanGestureOptions(fingers: 1, direction: PanDirection.None)
    var panOption: PanGestureOptionsInterop = PanGestureOptionsInterop(fingers: 1, direction: PanDirectionInterop.None)
    @Publish
    var imageSourceSizeWidth: Float64 = 0.0
    @Publish
    var imageSourceSizeHeight: Float64 = 0.0
    @Publish
    var draggable: Bool = false

    public func setSourceSize(width: Float64, height: Float64): PhotoViewModel {
        this.imageSourceSizeWidth = width
        this.imageSourceSizeHeight = height
        return this
    }

    public func setDraggable(draggable: Bool): PhotoViewModel {
        this.draggable = draggable
        return this
    }

    public func setVertical(isVertical: Bool): PhotoViewModel {
        vertical = isVertical
        return this
    }

    public func setImageURI(src: String): PhotoViewModel {
        strSrc = src
        return this
    }

    public func setImageResource(src: AppResource): PhotoViewModel {
        resourceSrc = src
        return this
    }

    public func setImageElement(src: PixelMap): PhotoViewModel {
        pixelSrc = src
        return this
    }

    public func setSwipeDirection19(swipeDirection: SwipeDirection): PhotoViewModel {
        this.swipeDirection19 = swipeDirection
        cacheSwipeDirection19 = swipeDirection
        return this
    }

    public func setSwipeDirection(swipeDirection: SwipeDirectionInterop): PhotoViewModel {
        this.swipeDirection = swipeDirection
        cacheSwipeDirection = swipeDirection
        return this
    }

    public func isParentSwiper(parentIsSwiper: Bool): PhotoViewModel {
        this.parentIsSwiper = parentIsSwiper
        return this
    }

    public func setImageFit(imageFit: ImageFit): PhotoViewModel {
        this.imageFit = imageFit
        return this
    }

    public func setPreviewImageStr(src: String): PhotoViewModel {
        previewImageStr = src
        return this
    }

    public func setPreviewImageResource(src: AppResource): PhotoViewModel {
        previewImageResource = src
        return this
    }

    public func setPreviewImagePixelMap(src: PixelMap): PhotoViewModel {
        previewImagePixelMap = src
        return this
    }

    public func setPreviewImagePixelMapValue(src: Array<Byte>): PhotoViewModel {
        previewImagePixelMapValue = src
        return this
    }

    public func setScale(sca: Float64, anima: Bool): PhotoViewModel {
        scale = sca
        if (scale < scaleMin) {
            scale = scaleMin
        }
        if (scale > scaleMax) {
            scale = scaleMax
        }
        if (anima) {
            iterations = 1.0
        } else {
            iterations = 0.0
        }
        animate = anima
        return this
    }

    public func setZoomTransitionDuration(milliseconds: Int32): PhotoViewModel {
        mZoomDuration = milliseconds
        return this
    }

    public func getMinimumScale(): Float64 {
        return scaleMin
    }

    public func getMediumScale(): Float64 {
        return scaleMed
    }

    public func getMaximumScale(): Float64 {
        return scaleMax
    }

    public func getScale(): Float64 {
        return scale
    }

    public func setMinimumScale(minimumScale: Float64): PhotoViewModel {
        scaleMin = minimumScale
        return this
    }

    public func setMediumScale(mediumScale: Float64): PhotoViewModel {
        scaleMed = mediumScale
        return this
    }

    public func setMaximumScale(maximumScale: Float64): PhotoViewModel {
        scaleMax = maximumScale
        return this
    }

    public func setScaleLevels(minimumScale: Float64, mediumScale: Float64, maximumScale: Float64): PhotoViewModel {
        scaleMin = minimumScale
        scaleMed = mediumScale
        scaleMax = maximumScale
        return this
    }

    public func setBaseRotation(degrees: Int64): PhotoViewModel {
        rotateAngle = Float64(degrees % 360)
        setRotationBy(Int64(rotateAngle))
        return this
    }

    public func setRotationTo(rotationDegree: Int64): PhotoViewModel {
        rotateAngle = Float64(rotationDegree % 360)
        if (DeviceInfo.sdkApiVersion >= 19) {
            matrix19 = Matrix4.identity().rotate(RotateOption(x: 0.0, y: 0.0, z: 1.0, angle: Float32(rotateAngle)))
        } else {
            matrix = identity().rotate(RotateOptionInterop(x: 0.0, y: 0.0, z: 1.0, angle: rotateAngle))
        }
        return this
    }

    public func setRotationBy(rotationDegree: Int64): PhotoViewModel {
        rotateAngle = Float64((Int64(rotateAngle) + rotationDegree) % 360)
        if (DeviceInfo.sdkApiVersion >= 19) {
            matrix19 = Matrix4.identity().rotate(RotateOption(x: 0.0, y: 0.0, z: 1.0, angle: Float32(rotateAngle)))
        } else {
            matrix = identity().rotate(RotateOptionInterop(x: 0.0, y: 0.0, z: 1.0, angle: rotateAngle))
        }
        return this
    }

    public func setRotationCenter(x: Float64, y: Float64, z: Float64): PhotoViewModel {
        centerX = z
        centerY = y
        centerZ = z
        return this
    }

    public func setZoomable(zoomable: Bool): PhotoViewModel {
        if (!zoomable) {
            scale = scaleMin
            setImageFit(ImageFit.Contain)
            isZoom = false
            return this
        }
        isZoom = zoomable
        return this
    }

    public func isZoomEnabled(): Bool {
        return isZoom
    }

    public func setImageOffset(pointX: Float64, pointY: Float64): PhotoViewModel {
        offsetX = pointX
        offsetY = pointY
        return this
    }

    public func setOnClickListener(listener: OnClickListener): PhotoViewModel {
        clickListener = listener
        return this
    }

    public func setOnLongClickListener(listener: OnLongPressListener): PhotoViewModel {
        longPressListener = listener
        return this
    }

    public func setOnMatrixChangeListener(listener: OnMatrixChangedListener): PhotoViewModel {
        matrixChangedListener = listener
        return this
    }

    public func setOnPhotoTapListener(listener: OnPhotoTapListener): PhotoViewModel {
        photoTapListener = listener
        return this
    }

    public func setOnViewTapListener(listener: OnViewTapListener): PhotoViewModel {
        viewTapListener = listener
        return this
    }

    public func setOnViewDragListener(listener: OnViewDragListener): PhotoViewModel {
        viewDragListener = listener
        return this
    }

    public func setOnScaleChangeListener(scaleChangeListener: OnScaleChangedListener): PhotoViewModel {
        this.scaleChangeListener = scaleChangeListener
        return this
    }

    public func setOnOutsidePhotoTapListener(outsidePhotoTapListener: OnOutsidePhotoTapListener): PhotoViewModel {
        this.outsidePhotoTapListener = outsidePhotoTapListener
        return this
    }

    public func setOnDoubleTapListener(onDoubleTapListener: OnDoubleTapListener): PhotoViewModel {
        doubleTapListener = onDoubleTapListener
        return this
    }

    public func setOnSwipeListener(onSwipeListener: OnSwipeListener): PhotoViewModel {
        this.onSwipeListener = onSwipeListener
        return this
    }

    public func updateMatrix(isPanEnd: Bool): Unit {
        if (let Some(v) <- rect) {
            let scaledWidth: Float64 = this.contentWidth * this.scale
            let scaledHeight: Float64 = this.contentHeight * this.scale
            let centerXOffset = (screenWidth - scaledWidth) / 2.0
            let centerYOffset = (screenHeight - scaledHeight) / 2.0
            v.left = this.offsetX + centerXOffset
            v.top = this.offsetY + centerYOffset
            v.right = v.left + scaledWidth
            v.bottom = v.top + scaledHeight
        }

        if (enableSwipe && !isPinch && !isPanEnd) {
            //图片放大时禁用滑动手势，启动拖动手势
            //图片复原时启动滑动手势，禁用拖动手势
            if (scale == scaleMin) {
                if (!vertical) {
                    if (DeviceInfo.sdkApiVersion >= 19) {
                        gestureConversion19(PanDirection.None, SwipeDirection.Horizontal, Option<Bool>.None)
                    } else {
                        gestureConversion(PanDirectionInterop.None, SwipeDirectionInterop.Horizontal, Option<Bool>.None)
                    }
                } else {
                    if (DeviceInfo.sdkApiVersion >= 19) {
                        gestureConversion19(PanDirection.None, SwipeDirection.Vertical, Option<Bool>.None)
                    } else {
                        gestureConversion(PanDirectionInterop.None, SwipeDirectionInterop.Vertical, Option<Bool>.None)
                    }
                }
            } else {
                if (DeviceInfo.sdkApiVersion >= 19) {
                    gestureConversion19(PanDirection.All, SwipeDirection.None, Option<Bool>.None)
                } else {
                    gestureConversion(PanDirectionInterop.All, SwipeDirectionInterop.None, Option<Bool>.None)
                }
            }
        }
        if (DeviceInfo.sdkApiVersion >= 19) {
            matrix19 = Matrix4.identity()
                        .rotate(RotateOption(x: 0.0, y: 0.0, z: 1.0, angle: Float32(rotateAngle)))
                        .scale(ScaleOption(x: Float32(scale), y: Float32(scale)))
                        .translate(TranslateOption(x: Float32(vp2px(offsetX).getOrThrow().value), y: Float32(vp2px(offsetY).getOrThrow().value), z: 1.0))
        } else {
            matrix = identity()
                        .rotate(RotateOptionInterop(x: 0.0, y: 0.0, z: 1.0, angle: rotateAngle))
                        .scale(ScaleOptionInterop(x: scale, y: scale))
                        .translate(TranslateOptionInterop(x: vp2px(offsetX).getOrThrow().value, y: vp2px(offsetY).getOrThrow().value, z: 1.0))
        }

        if (let Some(v) <- onSwipeListener) {
            v.onSwipeListener(childSpan)
        }
    }

    //设置滑动手势与拖拽手势的方向
    public func gestureConversion19(panDirection: PanDirection, swipeDirection: ?SwipeDirection, vertical: ?Bool): PhotoViewModel {
        panOption19.setDirection(panDirection)
        if (let Some(v) <- swipeDirection) {
            this.swipeDirection19 = v
            if (let Some(j) <- vertical) {
                this.vertical = j
            }
            if (!enableSwipe) {
                enableSwipe = true
            }
        } else {
            enableSwipe = false
            this.swipeDirection19 = SwipeDirection.None
        }
        return this
    }

    //设置滑动手势与拖拽手势的方向
    public func gestureConversion(panDirection: PanDirectionInterop, swipeDirection: ?SwipeDirectionInterop, vertical: ?Bool): PhotoViewModel {
        panOption.setDirection(panDirection)
        if (let Some(v) <- swipeDirection) {
            this.swipeDirection = v
            if (let Some(j) <- vertical) {
                this.vertical = j
            }
            if (!enableSwipe) {
                enableSwipe = true
            }
        } else {
            enableSwipe = false
            this.swipeDirection = SwipeDirectionInterop.None
        }
        return this
    }

    public func resetMatrix(): Unit {
        scale = 1.0
        currentScale = 1.0
        centerX = 0.0
        centerY = 0.0
        offsetX = 0.0
        offsetY = 0.0
        rotateAngle = 0.0
        if (DeviceInfo.sdkApiVersion >= 19) {
            panDirection19 = PanDirection.None
            swipeDirection19 = cacheSwipeDirection19
        } else {
            panDirection = PanDirectionInterop.None
            swipeDirection = cacheSwipeDirection
        }
        updateMatrix(false)
    }

    public func getSuppMatrix19(): Matrix4Transit {
        return matrix19
    }

    public func getSuppMatrix(): Matrix4TransitInterop {
        return matrix
    }

    public func setSuppMatrix19(matrix: Matrix4Transit): PhotoViewModel {
        this.matrix19 = matrix
        return this
    }

    public func setSuppMatrix(matrix: Matrix4TransitInterop): PhotoViewModel {
        this.matrix = matrix
        return this
    }

    public func isScaling(): Bool {
        return scale != 1.0
    }

    public func isDragging(): Bool {
        return offsetX != 0.0 || offsetY != 0.0
    }

    public func getRectF(): ?RectF {
        return rect
    }

    public func setOffset(oX: Float64, oY: Float64): Unit {
        this.offsetX = oX
        let targetDisplayWidth = this.contentWidth * this.scale
        let maxOffsetX = (targetDisplayWidth - this.screenWidth) / 2.0
        if (this.screenWidth > targetDisplayWidth) {
            this.offsetX = 0.0
        } else if (this.offsetX > maxOffsetX) {
            this.offsetX = maxOffsetX
            this.isBoundary_X = true
        } else if (this.offsetX < -maxOffsetX) {
            this.isBoundary_X = true
            this.offsetX = -maxOffsetX
        }
        this.offsetY = oY
        let targetDisplayHeight = this.contentHeight * this.scale
        let maxOffsetY = (targetDisplayHeight - this.screenHeight) / 2.0
        if (this.screenHeight > targetDisplayHeight) {
            this.offsetY = 0.0
        } else if (this.offsetY > maxOffsetY) {
            this.isBoundary_Y = true
            this.offsetY = maxOffsetY
        } else if (this.offsetY < -maxOffsetY) {
            this.isBoundary_Y = true
            this.offsetY = -maxOffsetY
        }
    }
}