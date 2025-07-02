/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2025-2025. All rights reserved.
 */
package photoView

import ohos.state_macro_manage.*
import ohos.ark_interop_macro.Interop

@Component
class CJPhotoView {

    var cjmodel: ?CJPhotoviewModel

    protected override func aboutToAppear() {
        if (let Some(v) <- cjmodel) {
            v.model = PhotoViewModel()
            if (DeviceInfo.sdkApiVersion >= 19) {
                v.model.matrix19
                    .rotate(RotateOption(x: 0.0, y: 0.0, z: 1.0, angle: Float32(v.model.rotateAngle)))
                    .translate(TranslateOption(x: Float32(v.model.offsetX), y: Float32(v.model.offsetY)))
                    .scale(ScaleOption(x: Float32(v.model.scale), y: Float32(v.model.scale)))
            } else {
                v.model.matrix
                    .rotate(RotateOptionInterop(x: 0.0, y: 0.0, z: 1.0, angle: v.model.rotateAngle))
                    .translate(TranslateOptionInterop(x: v.model.offsetX, y: v.model.offsetY))
                    .scale(ScaleOptionInterop(x: v.model.scale, y: v.model.scale))
            }
            if (let Some(k) <- v.pixelmapValue) {
                try {
                    let pixelMap = createImageSource(k).createPixelMap()
            	    v.model.setImageElement(pixelMap)
                    // zoomable 内部会将 ImageFit 设置为 None，所以设置在 setImageFit 前面防止被覆盖
                    v.model.setZoomable(v.isZoom)
                    v.model.setImageFit(checkImageFit(v.imageFit))
                    v.model.setSourceSize(v.imageSourceSizeWidth, v.imageSourceSizeHeight)
                    v.model.setDraggable(v.draggable)
                    return
                } catch (e: BusinessException) {
                    AppLog.error("传入的 pixelMap 数据错误...请重新传入正确的 pixelmap")
                }
            }
            if (!v.src.isEmpty()) {
            	v.model.setImageURI(v.src)
                // zoomable 内部会将 ImageFit 设置为 None，所以设置在 setImageFit 前面防止被覆盖
                v.model.setZoomable(v.isZoom)
                v.model.setImageFit(checkImageFit(v.imageFit))
                v.model.setSourceSize(v.imageSourceSizeWidth, v.imageSourceSizeHeight)
                v.model.setDraggable(v.draggable)
                return
            }
            if (let Some(j) <- imageResource) {
        	    v.model.setImageResource(j)
                // zoomable 内部会将 ImageFit 设置为 None，所以设置在 setImageFit 前面防止被覆盖
                v.model.setZoomable(v.isZoom)
                v.model.setImageFit(checkImageFit(v.imageFit))
                v.model.setSourceSize(v.imageSourceSizeWidth, v.imageSourceSizeHeight)
                v.model.setDraggable(v.draggable)
                return
            }
        }
    }

    func checkImageFit(imageFit: String): ImageFit {
        let fit = imageFit.toAsciiLower()
        if (!fit.isEmpty()) {
        	if (fit == "fill") {
                return ImageFit.Fill
        	} else if (fit == "contain") {
                return ImageFit.Contain
        	} else if (fit == "cover") {
                return ImageFit.Cover
        	} else {
                return ImageFit.Contain
        	}
        }
        return ImageFit.Contain
    }

    func build() {
        Column() {
            if (let Some(v) <- this.cjmodel) {
                PhotoView(model: v.model, onCompleteCallback: v.onCompleteCallback, onErrorCallback: v.onErrorCallback)
            }
        }
    }
}

@Interop[ArkTS]
public class CJPhotoviewModel {
    var model: PhotoViewModel = PhotoViewModel()
    var src: String = ""
    var pixelmapValue: ?Array<Byte> = None
    var imageFit: String = ""
    var isZoom: Bool = true
    var imageSourceSizeWidth: Float64 = 0.0
    var imageSourceSizeHeight: Float64 = 0.0
    var draggable: Bool = false
    var onCompleteCallback: ?(Int32) -> Unit = None
    var onErrorCallback: ?(Float64, Float64, String) -> Unit = None
    public init() {
    }
    public func setImageURI(src: String): Unit {
        this.src = src
    }
    public func setImageElement(pixelmapValue: Array<Byte>): Unit {
        this.pixelmapValue = pixelmapValue
    }
    public func setImageFit(imageFit: String): Unit {
        this.imageFit = imageFit
    }
    public func setZoom(isZoom: Bool): Unit {
        this.isZoom = isZoom
    }
    public func setSourceSize(width: Float64, height: Float64): Unit {
        this.imageSourceSizeWidth = width
        this.imageSourceSizeHeight = height
    }
    public func setDraggable(draggable: Bool): Unit {
        this.draggable = draggable
    }
    public func setCompleteCallback(callback: (Int32) -> Unit): Unit {
        this.onCompleteCallback = callback
    }
    public func setErrorCallback(callback: (Float64, Float64, String) -> Unit): Unit {
        this.onErrorCallback = callback
    }
}