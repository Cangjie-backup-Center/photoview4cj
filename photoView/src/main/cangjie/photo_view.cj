/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package photoView

import ohos.state_macro_manage.*

@Component
public class PhotoView {
    @Prop
    var model: PhotoViewModel
    @State var isImageLoading: Bool = true
    @State var isImageError: Bool = false
    // 是否展示原图，默认是对图源自动缩放，低插值
    @State var showOriginal: Bool = false
    var onCompleteCallback: ?(Int32) -> Unit = None
    var onErrorCallback: ?(Float64, Float64, String) -> Unit = None

    func build() {
        if (DeviceInfo.sdkApiVersion >= 19) {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                if (!model.strSrc.isEmpty()) {
                    if (isImageError) {
                        if (let Some(v) <- errorResource) {
                            Image(v)
                                .width(100.percent)
                                .height(100.percent)
                                .objectFit(model.imageFit)
                        } else {
                            Image(@r(app.media.fail))
                                .width(100.percent)
                                .height(100.percent)
                                .objectFit(model.imageFit)
                        }
                    } else {
                    Image(model.strSrc)
                        .alt(model.previewImageStr)
                        .objectFit(model.imageFit)
                        .transform(model.matrix19)
                        .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                        .draggable(if (model.draggable) { true } else { false })
                        .autoResize(!this.showOriginal)
                        .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                        .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                        .onComplete({
                            event =>
                                this.isImageLoading = false
                                this.isImageError = false
                                let screen = getDefaultDisplaySync()
                                model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                model.sWidth = event.width
                                model.sHeight = event.height
                                model.componentWidth = event.componentWidth
                                model.componentHeight = event.componentHeight
                                model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                model.contentOffSetX = event.contentOffsetX
                                model.contentOffSetY = event.contentOffsetY
                                let left: Float64 = event.contentOffsetX
                                let top: Float64 = event.contentOffsetY
                                let right: Float64 = event.contentOffsetX + event.contentWidth
                                let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                model.rect = RectF(left, top, right, bottom)
                                if (let Some(cb) <- this.onCompleteCallback) {
                                    cb(Int32(event.loadingStatus))
                                }
                        })
                        .onError({
                            event =>
                                this.isImageError = true
                                this.isImageLoading = false
                                model.isZoom = false
                                if (let Some(cb) <- this.onErrorCallback) {
                                    cb(event.componentWidth, event.componentHeight, event.message)
                                }
                        })
                        if (this.isImageLoading && !this.isImageError) {
                            Row() {
                                Progress(value: 0.0, `type`: ProgressType.Ring)
                                    .width(100)
                                    .style()
                                    .color(Color.BLUE)
                            }
                            .width(100.percent)
                            .justifyContent(FlexAlign.Center)
                        }
                    }
                } else if (let Some(v) <- this.model.resourceSrc) {
                    if (let Some(j) <- this.model.previewImageResource) {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(v)
                            .alt(j)
                            .objectFit(model.imageFit)
                            .transform(model.matrix19)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .draggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .onComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .onError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    } else {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(v)
                            .objectFit(model.imageFit)
                            .transform(model.matrix19)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .draggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .onComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .onError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    }
                } else if (let Some(k) <- this.model.pixelSrc) {
                    if (let Some(p) <- model.previewImagePixelMap) {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(k)
                            .alt(p)
                            .objectFit(model.imageFit)
                            .transform(model.matrix19)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .draggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .onComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .onError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    } else {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(k)
                            .objectFit(model.imageFit)
                            .transform(model.matrix19)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .draggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .onComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .onError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    }
                } else {
                    return
                }
            }
                .gesture(
                    GestureGroup(
                        GestureMode.Parallel,
                        [
                            TapGesture(count: 2, fingers: 1).onAction(
                                {
                                    event =>
                                        if (model.isZoom) {
                                            let xScale = this.model.screenWidth / this.model.contentWidth
                                            let yScale = this.model.screenHeight / this.model.contentHeight
                                            let scale = if (xScale > yScale) {
                                                xScale
                                            } else {
                                                yScale
                                            }
                                            if (this.model.scale >= scale) {
                                                this.model.childSpan = false
                                                animateTo(
                                                    AnimateParam(
                                                        duration: 500,
                                                        tempo: 0.5,
                                                        curve: Curve.LinearOutSlowIn,
                                                        delay: 0,
                                                        iterations: 1,
                                                        playMode: PlayMode.Normal,
                                                        onFinish: {
                                                            =>
                                                        }
                                                    ),
                                                    {
                                                        =>
                                                            // 在动画过程中执行重置
                                                            this.model.scale = 1.0
                                                            this.model.currentScale = 1.0
                                                            this.model.offsetX = 0.0
                                                            this.model.offsetY = 0.0
                                                            this.model.rotateAngle = 0.0
                                                            this.model.panDirection19 = PanDirection.None
                                                            this.model.swipeDirection19 = this.model.cacheSwipeDirection19
                                                            this.model.updateMatrix(false)
                                                    }
                                                )
                                            } else {
                                                this.model.scale = scale
                                                if (xScale > yScale) {
                                                    this.model.offsetX = 0.0
                                                    this.model.offsetY = (xScale * this.model.contentHeight - this.model.screenHeight) / 2.0 / xScale
                                                } else {
                                                    this.model.offsetY = 0.0
                                                    this.model.offsetX = (yScale * this.model.contentWidth - this.model.screenWidth) / 2.0 / yScale
                                                }
                                            }
                                            animateTo(
                                                AnimateParam(
                                                    duration: 500,
                                                    tempo: 0.5,
                                                    curve: Curve.LinearOutSlowIn,
                                                    delay: 0,
                                                    iterations: 1,
                                                    playMode: PlayMode.Normal,
                                                    onFinish: {
                                                        =>
                                                    }
                                                ),
                                                {
                                                    => model.updateMatrix(false)
                                                }
                                            )
                                        }
                                        if (let Some(v) <- model.matrixChangedListener) {
                                            v.onMatrixChanged(model.rect)
                                        }
                                        if (let Some(v) <- model.scaleChangeListener) {
                                            v.onScaleChange(model.scale, 0.0, 0.0)
                                        }
                                        if (let Some(v) <- model.doubleTapListener) {
                                            v.onDoubleTap19(event)
                                        }
                                }
                            ),
                            TapGesture(count: 1, fingers: 1).onAction(
                                {
                                    event =>
                                        if (let Some(v) <- model.clickListener) {
                                            v.onClick19(event)
                                        }
                                        if (event.fingerList.isEmpty()) {
                                            return
                                        }
                                        if (let Some(v) <- model.viewTapListener) {
                                            v.onViewTap(vp2px(event.fingerList[0].globalX.vp).getOrThrow().value, vp2px(event.fingerList[0].globalY.vp).getOrThrow().value)
                                        }
                                        if (let Some(v) <- model.rect) {
                                            // Check to see if the user tapped on the photo
                                            if (v.contains(vp2px(event.fingerList[0].globalX.vp).getOrThrow().value, vp2px(event.fingerList[0].globalY.vp).getOrThrow().value)) {
                                                let xResult: Float64 = (vp2px(event.fingerList[0].globalX.vp).getOrThrow().value - v.left) / v.getWidth()
                                                let yResult: Float64 = (vp2px(event.fingerList[0].globalY.vp).getOrThrow().value - v.top) / v.getHeight()
                                                if (let Some(v) <- model.photoTapListener) {
                                                    v.onPhotoTap(xResult, yResult)
                                                }
                                            } else {
                                                if (let Some(v) <- model.outsidePhotoTapListener) {
                                                    v.onOutsidePhotoTap()
                                                }
                                            }
                                        }
                                }
                            ),
                            LongPressGesture()
                                .onAction({
                                    event => if (let Some(v) <- model.longPressListener) {
                                        v.onLongPress19(event)
                                    }
                                })
                                .onActionEnd({event =>}),
                            PinchGesture(fingers: 2)
                                .onActionStart(
                                    {
                                        event =>
                                            let displayWidth = this.model.contentWidth * this.model.scale
                                            let displayHeight = this.model.contentHeight * this.model.scale
                                            let left = (this.model.screenWidth - displayWidth) / 2.0 + this.model.offsetX
                                            let top = (this.model.screenHeight - displayHeight) / 2.0 + this.model.offsetY
                                            this.model.pntX = (event.pinchCenterX - left) / displayWidth
                                            this.model.pntY = (event.pinchCenterY - top) / displayHeight
                                            this.model.preScale = this.model.scale
                                    }
                                )
                                .onActionUpdate({
                                    event =>
                                        if (this.model.isZoom) {
                                            this.model.isPinch = true
                                            this.model.scale = this.model.preScale * event.scale
                                            let targetDisplayWidth = this.model.contentWidth * this.model.scale
                                            let targetDisplayHeight = this.model.contentHeight * this.model.scale
                                            let pointX = (this.model.screenWidth - targetDisplayWidth) / 2.0 + targetDisplayWidth * this.model.pntX
                                            let pointY = (this.model.screenHeight - targetDisplayHeight) / 2.0 + targetDisplayHeight * this.model.pntY
                                            if (event.fingerList.size >= 1) {
                                                let fingerCenterX = (event.fingerList[0].localX + event.fingerList[1].localX) / 2.0
                                                let fingerCenterY = (event.fingerList[0].localY + event.fingerList[1].localY) / 2.0
                                                this.model.offsetX = fingerCenterX - pointX
                                                this.model.offsetY = fingerCenterY - pointY
                                            }
                                            this.model.updateMatrix(false)
                                        }
                                })
                                .onActionEnd(
                                    {
                                        event =>
                                            this.model.isPinch = false
                                            if (this.model.scale < this.model.scaleMin) {
                                                this.model.scale = this.model.scaleMin
                                            }
                                            if (this.model.scale > this.model.scaleMax) {
                                                this.model.scale = this.model.scaleMax
                                            }
                                            let targetDisplayWidth = this.model.contentWidth * this.model.scale
                                            let targetDisplayHeight = this.model.contentHeight * this.model.scale
                                            let pointX = (this.model.screenWidth - targetDisplayWidth) / 2.0 + targetDisplayWidth * this.model.pntX
                                            let pointY = (this.model.screenHeight - targetDisplayHeight) / 2.0 + targetDisplayHeight * this.model.pntY
                                            let fingerCenterX = (event.fingerList[0].localX + event.fingerList[1].localX) / 2.0
                                            let fingerCenterY = (event.fingerList[0].localY + event.fingerList[1].localY) / 2.0
                                            this.model.setOffset(fingerCenterX - pointX, fingerCenterY - pointY)
                                            animateTo(
                                                AnimateParam(
                                                    duration: 200,
                                                    tempo: 0.5,
                                                    curve: Curve.LinearOutSlowIn,
                                                    delay: 0,
                                                    iterations: 1,
                                                    playMode: PlayMode.Normal,
                                                    onFinish: {
                                                        =>
                                                    }
                                                ),
                                                {
                                                    => model.updateMatrix(false)
                                                }
                                            )
                                            if (let Some(v) <- model.matrixChangedListener) {
                                                v.onMatrixChanged(model.rect)
                                            }
                                            if (let Some(v) <- model.scaleChangeListener) {
                                                v.onScaleChange(model.scale, 0.0, 0.0)
                                            }
                                    }
                                ),
                            PanGesture(model.panOption19)
                                .onActionStart(
                                    {
                                        event =>
                                            this.model.preOffsetX = this.model.offsetX
                                            this.model.preOffsetY = this.model.offsetY
                                    }
                                )
                                .onActionUpdate(
                                    {
                                        event =>
                                            this.model.setOffset(this.model.preOffsetX + event.offsetX, this.model.preOffsetY + event.offsetY)
                                            this.model.updateMatrix(false)
                                    }
                                )
                                .onActionEnd(
                                    {
                                        event =>
                                            this.model.setOffset(this.model.offsetX + event.velocityX, this.model.offsetY + event.velocityY)
                                            animateTo(
                                                AnimateParam(
                                                    duration: 500,
                                                    tempo: 0.5,
                                                    curve: Curve.LinearOutSlowIn,
                                                    delay: 0,
                                                    iterations: 1,
                                                    playMode: PlayMode.Normal,
                                                    onFinish: {
                                                        =>
                                                    }
                                                ),
                                                {
                                                    => model.updateMatrix(true)
                                                }
                                            )
                                            if (let Some(v) <- model.viewDragListener) {
                                                v.onDrag(model.offsetX, model.offsetY)
                                            }
                                            if (let Some(v) <- model.matrixChangedListener) {
                                                v.onMatrixChanged(model.rect)
                                            }
                                    }
                                ),
                            SwipeGesture(direction: model.swipeDirection19).onAction({
                                event =>
                            })
                        ]
                    )
                )
            .onTouch({
                event => if (event.eventType.toString() == TouchType.Up.toString()) {
                    //放大图片拖拽到边界后，启动滑动手势，将拖拽手势方向调整
                    if (!model.vertical && model.enableSwipe) {
                        if (model.isBoundary_X) {
                            model.isBoundary_X = false
                            model.gestureConversion19(PanDirection.Vertical, SwipeDirection.Horizontal, Option<Bool>.None)
                        }
                    } else if (model.vertical && model.enableSwipe) {
                        if (model.isBoundary_Y) {
                            model.isBoundary_Y = false
                            model.gestureConversion19(PanDirection.Horizontal, SwipeDirection.Vertical, Option<Bool>.None)
                        }
                    }
                }
            })
        } else {
            Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)) {
                if (!model.strSrc.isEmpty()) {
                    if (isImageError) {
                        if (let Some(v) <- errorResource) {
                            Image(v)
                                .width(100.percent)
                                .height(100.percent)
                                .objectFit(model.imageFit)
                        } else {
                            Image(@r(app.media.fail))
                                .width(100.percent)
                                .height(100.percent)
                                .objectFit(model.imageFit)
                        }
                    } else {
                    Image(model.strSrc)
                        .alt(model.previewImageStr)
                        .objectFit(model.imageFit)
                        .interopTransform(model.matrix)
                        .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                        .interopDraggable(if (model.draggable) { true } else { false })
                        .autoResize(!this.showOriginal)
                        .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                        .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                        .interopOnComplete({
                            event =>
                                this.isImageLoading = false
                                this.isImageError = false
                                let screen = getDefaultDisplaySync()
                                model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                model.sWidth = event.width
                                model.sHeight = event.height
                                model.componentWidth = event.componentWidth
                                model.componentHeight = event.componentHeight
                                model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                model.contentOffSetX = event.contentOffsetX
                                model.contentOffSetY = event.contentOffsetY
                                let left: Float64 = event.contentOffsetX
                                let top: Float64 = event.contentOffsetY
                                let right: Float64 = event.contentOffsetX + event.contentWidth
                                let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                model.rect = RectF(left, top, right, bottom)
                                if (let Some(cb) <- this.onCompleteCallback) {
                                	cb(Int32(event.loadingStatus))
                                }
                        })
                        .interopOnError({
                            event =>
                                this.isImageError = true
                                this.isImageLoading = false
                                model.isZoom = false
                                if (let Some(cb) <- this.onErrorCallback) {
                                    cb(event.componentWidth, event.componentHeight, event.message)
                                }
                        })
                        if (this.isImageLoading && !this.isImageError) {
                            Row() {
                                Progress(value: 0.0, `type`: ProgressType.Ring)
                                    .width(100)
                                    .style()
                                    .color(Color.BLUE)
                            }
                            .width(100.percent)
                            .justifyContent(FlexAlign.Center)
                        }
                    }
                } else if (let Some(v) <- this.model.resourceSrc) {
                    if (let Some(j) <- this.model.previewImageResource) {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(v)
                            .alt(j)
                            .objectFit(model.imageFit)
                            .interopTransform(model.matrix)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .interopDraggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .interopOnComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .interopOnError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    } else {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(v)
                            .objectFit(model.imageFit)
                            .interopTransform(model.matrix)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .interopDraggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .interopOnComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .interopOnError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    }
                } else if (let Some(k) <- this.model.pixelSrc) {
                    if (let Some(p) <- model.previewImagePixelMap) {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(k)
                            .interopAlt(model.previewImagePixelMapValue)
                            .objectFit(model.imageFit)
                            .interopTransform(model.matrix)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .interopDraggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .interopOnComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .interopOnError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    } else {
                        if (isImageError) {
                            if (let Some(v) <- errorResource) {
                                Image(v)
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            } else {
                                Image(@r(app.media.fail))
                                    .width(100.percent)
                                    .height(100.percent)
                                    .objectFit(model.imageFit)
                            }
                        } else {
                        Image(k)
                            .objectFit(model.imageFit)
                            .interopTransform(model.matrix)
                            .interpolation(if (this.showOriginal) { ImageInterpolation.High } else { ImageInterpolation.Low })
                            .interopDraggable(if (model.draggable) { true } else { false })
                            .autoResize(!this.showOriginal)
                            .sourceSize(model.imageSourceSizeWidth, model.imageSourceSizeHeight)
                            .visibility(if(this.isImageLoading) {Visibility.Hidden} else {Visibility.Visible})
                            .interopOnComplete({
                                event =>
                                    this.isImageLoading = false
                                    this.isImageError = false
                                    let screen = getDefaultDisplaySync()
                                    model.screenWidth = px2vp(Float64(screen.width).px).getOrThrow().value
                                    model.screenHeight = px2vp(Float64(screen.height).px).getOrThrow().value
                                    model.sWidth = event.width
                                    model.sHeight = event.height
                                    model.componentWidth = event.componentWidth
                                    model.componentHeight = event.componentHeight
                                    model.contentHeight = px2vp(event.contentHeight.px).getOrThrow().value
                                    model.contentWidth = px2vp(event.contentWidth.px).getOrThrow().value
                                    model.contentOffSetX = event.contentOffsetX
                                    model.contentOffSetY = event.contentOffsetY
                                    let left: Float64 = event.contentOffsetX
                                    let top: Float64 = event.contentOffsetY
                                    let right: Float64 = event.contentOffsetX + event.contentWidth
                                    let bottom: Float64 = event.contentOffsetY + event.contentHeight
                                    model.rect = RectF(left, top, right, bottom)
                                    if (let Some(cb) <- this.onCompleteCallback) {
                                        cb(Int32(event.loadingStatus))
                                    }
                            })
                            .interopOnError({
                                event =>
                                    isImageError = true
                                    isImageLoading = false
                                    model.isZoom = false
                                    if (let Some(cb) <- this.onErrorCallback) {
                                        cb(event.componentWidth, event.componentHeight, event.message)
                                    }
                            })
                            if (this.isImageLoading && !this.isImageError) {
                                Row() {
                                    Progress(value: 0.0, `type`: ProgressType.Ring)
                                        .width(100)
                                        .style()
                                        .color(Color.BLUE)
                                }
                                .width(100.percent)
                                .justifyContent(FlexAlign.Center)
                            }
                        }
                    }
                } else {
                    return
                }
            }
                .gestureInterop(
                    GestureGroupInterop(
                        GestureModeInterop.Exclusive,
                        [
                            TapGestureInterop(count: 2, fingers: 1).onAction(
                                {
                                    event =>
                                        if (model.isZoom) {
                                            let xScale = this.model.screenWidth / this.model.contentWidth
                                            let yScale = this.model.screenHeight / this.model.contentHeight
                                            let scale = if (xScale > yScale) {
                                                xScale
                                            } else {
                                                yScale
                                            }
                                            if (this.model.scale >= scale) {
                                                this.model.childSpan = false
                                                animateTo(
                                                    AnimateParam(
                                                        duration: 500,
                                                        tempo: 0.5,
                                                        curve: Curve.LinearOutSlowIn,
                                                        delay: 0,
                                                        iterations: 1,
                                                        playMode: PlayMode.Normal,
                                                        onFinish: {
                                                            =>
                                                        }
                                                    ),
                                                    {
                                                        =>
                                                            // 在动画过程中执行重置
                                                            this.model.scale = 1.0
                                                            this.model.currentScale = 1.0
                                                            this.model.offsetX = 0.0
                                                            this.model.offsetY = 0.0
                                                            this.model.rotateAngle = 0.0
                                                            this.model.panDirection = PanDirectionInterop.None
                                                            this.model.swipeDirection = this.model.cacheSwipeDirection
                                                            this.model.updateMatrix(false)
                                                    }
                                                )
                                            } else {
                                                this.model.scale = scale
                                                if (xScale > yScale) {
                                                    this.model.offsetX = 0.0
                                                    this.model.offsetY = (xScale * this.model.contentHeight - this.model.screenHeight) / 2.0 / xScale
                                                } else {
                                                    this.model.offsetY = 0.0
                                                    this.model.offsetX = (yScale * this.model.contentWidth - this.model.screenWidth) / 2.0 / yScale
                                                }
                                            }
                                            animateTo(
                                                AnimateParam(
                                                    duration: 500,
                                                    tempo: 0.5,
                                                    curve: Curve.LinearOutSlowIn,
                                                    delay: 0,
                                                    iterations: 1,
                                                    playMode: PlayMode.Normal,
                                                    onFinish: {
                                                        =>
                                                    }
                                                ),
                                                {
                                                    => model.updateMatrix(false)
                                                }
                                            )
                                        }
                                        if (let Some(v) <- model.matrixChangedListener) {
                                            v.onMatrixChanged(model.rect)
                                        }
                                        if (let Some(v) <- model.scaleChangeListener) {
                                            v.onScaleChange(model.scale, 0.0, 0.0)
                                        }
                                        if (let Some(v) <- model.doubleTapListener) {
                                            v.onDoubleTap(event)
                                        }
                                }
                            ),
                            TapGestureInterop(count: 1, fingers: 1).onAction(
                                {
                                    event =>
                                        if (let Some(v) <- model.clickListener) {
                                            v.onClick(event)
                                        }
                                        if (event.fingerList.isEmpty()) {
                                            return
                                        }
                                        if (let Some(v) <- model.viewTapListener) {
                                            v.onViewTap(vp2px(event.fingerList[0].globalX.vp).getOrThrow().value, vp2px(event.fingerList[0].globalY.vp).getOrThrow().value)
                                        }
                                        if (let Some(v) <- model.rect) {
                                            // Check to see if the user tapped on the photo
                                            if (v.contains(vp2px(event.fingerList[0].globalX.vp).getOrThrow().value, vp2px(event.fingerList[0].globalY.vp).getOrThrow().value)) {
                                                let xResult: Float64 = (vp2px(event.fingerList[0].globalX.vp).getOrThrow().value - v.left) / v.getWidth()
                                                let yResult: Float64 = (vp2px(event.fingerList[0].globalY.vp).getOrThrow().value - v.top) / v.getHeight()
                                                if (let Some(v) <- model.photoTapListener) {
                                                    v.onPhotoTap(xResult, yResult)
                                                }
                                            } else {
                                                if (let Some(v) <- model.outsidePhotoTapListener) {
                                                    v.onOutsidePhotoTap()
                                                }
                                            }
                                        }
                                }
                            ),
                            LongPressGestureInterop()
                                .onAction({
                                    event => if (let Some(v) <- model.longPressListener) {
                                        v.onLongPress(event)
                                    }
                                })
                                .onActionEnd({event =>}),
                            PinchGestureInterop(fingers: 2)
                                .onActionStart(
                                    {
                                        event =>
                                            let displayWidth = this.model.contentWidth * this.model.scale
                                            let displayHeight = this.model.contentHeight * this.model.scale
                                            let left = (this.model.screenWidth - displayWidth) / 2.0 + this.model.offsetX
                                            let top = (this.model.screenHeight - displayHeight) / 2.0 + this.model.offsetY
                                            this.model.pntX = (event.pinchCenterX - left) / displayWidth
                                            this.model.pntY = (event.pinchCenterY - top) / displayHeight
                                            this.model.preScale = this.model.scale
                                    }
                                )
                                .onActionUpdate({
                                    event =>
                                        if (this.model.isZoom) {
                                            this.model.isPinch = true
                                            this.model.scale = this.model.preScale * event.scale
                                            let targetDisplayWidth = this.model.contentWidth * this.model.scale
                                            let targetDisplayHeight = this.model.contentHeight * this.model.scale
                                            let pointX = (this.model.screenWidth - targetDisplayWidth) / 2.0 + targetDisplayWidth * this.model.pntX
                                            let pointY = (this.model.screenHeight - targetDisplayHeight) / 2.0 + targetDisplayHeight * this.model.pntY
                                            if (event.fingerList.size >= 1) {
                                                let fingerCenterX = (event.fingerList[0].localX + event.fingerList[1].localX) / 2.0
                                                let fingerCenterY = (event.fingerList[0].localY + event.fingerList[1].localY) / 2.0
                                                this.model.offsetX = fingerCenterX - pointX
                                                this.model.offsetY = fingerCenterY - pointY
                                            }
                                            this.model.updateMatrix(false)
                                        }
                                })
                                .onActionEnd(
                                    {
                                        event =>
                                            this.model.isPinch = false
                                            if (this.model.scale < this.model.scaleMin) {
                                                this.model.scale = this.model.scaleMin
                                            }
                                            if (this.model.scale > this.model.scaleMax) {
                                                this.model.scale = this.model.scaleMax
                                            }
                                            let targetDisplayWidth = this.model.contentWidth * this.model.scale
                                            let targetDisplayHeight = this.model.contentHeight * this.model.scale
                                            let pointX = (this.model.screenWidth - targetDisplayWidth) / 2.0 + targetDisplayWidth * this.model.pntX
                                            let pointY = (this.model.screenHeight - targetDisplayHeight) / 2.0 + targetDisplayHeight * this.model.pntY
                                            let fingerCenterX = (event.fingerList[0].localX + event.fingerList[1].localX) / 2.0
                                            let fingerCenterY = (event.fingerList[0].localY + event.fingerList[1].localY) / 2.0
                                            this.model.setOffset(fingerCenterX - pointX, fingerCenterY - pointY)
                                            animateTo(
                                                AnimateParam(
                                                    duration: 200,
                                                    tempo: 0.5,
                                                    curve: Curve.LinearOutSlowIn,
                                                    delay: 0,
                                                    iterations: 1,
                                                    playMode: PlayMode.Normal,
                                                    onFinish: {
                                                        =>
                                                    }
                                                ),
                                                {
                                                    => model.updateMatrix(false)
                                                }
                                            )
                                            if (let Some(v) <- model.matrixChangedListener) {
                                                v.onMatrixChanged(model.rect)
                                            }
                                            if (let Some(v) <- model.scaleChangeListener) {
                                                v.onScaleChange(model.scale, 0.0, 0.0)
                                            }
                                    }
                                ),
                            PanGestureInterop(model.panOption)
                                .onActionStart(
                                    {
                                        event =>
                                            this.model.preOffsetX = this.model.offsetX
                                            this.model.preOffsetY = this.model.offsetY
                                    }
                                )
                                .onActionUpdate(
                                    {
                                        event =>
                                            this.model.setOffset(this.model.preOffsetX + event.offsetX, this.model.preOffsetY + event.offsetY)
                                            this.model.updateMatrix(false)
                                    }
                                )
                                .onActionEnd(
                                    {
                                        event =>
                                            this.model.setOffset(this.model.offsetX + event.velocityX, this.model.offsetY + event.velocityY)
                                            animateTo(
                                                AnimateParam(
                                                    duration: 500,
                                                    tempo: 0.5,
                                                    curve: Curve.LinearOutSlowIn,
                                                    delay: 0,
                                                    iterations: 1,
                                                    playMode: PlayMode.Normal,
                                                    onFinish: {
                                                        =>
                                                    }
                                                ),
                                                {
                                                    => model.updateMatrix(true)
                                                }
                                            )
                                            if (let Some(v) <- model.viewDragListener) {
                                                v.onDrag(model.offsetX, model.offsetY)
                                            }
                                            if (let Some(v) <- model.matrixChangedListener) {
                                                v.onMatrixChanged(model.rect)
                                            }
                                    }
                                ),
                            SwipeGestureInterop(direction: model.swipeDirection).onAction({
                                event =>
                            })
                        ]
                    )
                )
            .onTouch({
                event => if (event.eventType.toString() == TouchType.Up.toString()) {
                    //放大图片拖拽到边界后，启动滑动手势，将拖拽手势方向调整
                    if (!model.vertical && model.enableSwipe) {
                        if (model.isBoundary_X) {
                            model.isBoundary_X = false
                            model.gestureConversion(PanDirectionInterop.Vertical, SwipeDirectionInterop.Horizontal, Option<Bool>.None)
                        }
                    } else if (model.vertical && model.enableSwipe) {
                        if (model.isBoundary_Y) {
                            model.isBoundary_Y = false
                            model.gestureConversion(PanDirectionInterop.Horizontal, SwipeDirectionInterop.Vertical, Option<Bool>.None)
                        }
                    }
                }
            })
        }
    }
}

@Observed
public class MyImageSize {
    @Publish
    var width: Float64 = 0.0
    @Publish
    var height: Float64 = 0.0
}
