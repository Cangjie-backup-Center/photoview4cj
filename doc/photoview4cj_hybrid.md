# photoview 互操作版本接口文档

## 介绍

photoview4cj_hybrid 是一个图片缩放浏览组件，图片支持缩放，平移，旋转，此版本为互操作版本

## 1 photoview

### 1.1 photoview

#### 1.1.1 API Description

component PhotoView 图片预览组件
```ets
export struct PhotoView
```

class PhotoViewModel 图片数据封装类
```ets
export class PhotoViewModel {
    
    /*
     * 通过图片数据源获取图片，用于后续渲染展示
     * @param 参数 resource - 本地图片源
     *
     * @return 返回 PhotoViewModel 类型，支持链式调用
     */
    public setImageResource(resource: Resource): PhotoViewModel

    /*
     * 通过图片数据源获取图片，用于后续渲染展示
     * @param 参数 src - 网络图片URI和本地图片资源
     *
     * @return 返回 PhotoViewModel 类型，支持链式调用
     */
    public setImageURI(src: string): PhotoViewModel

    /*
     * 通过图片数据源获取图片，用于后续渲染展示
     * @param 参数 pixelMap - pixelmap 图像数据
     * @Exception 如果传入的 pixelmap 图像数据无效，将会抛异常并提示错误信息：传入的 pixelMap 数据错误...请重新传入正确的 pixelmap
     *
     * @return 返回 PhotoViewModel 类型，支持链式调用
     */
    public setImageElement(pixelMap: Uint8Array): PhotoViewModel
    
    /*
     * 设置图片的填充效果
     * @param 参数 imageFit - 图片的填充效果，目前互操作版本仅支持 Fill、Contain、Cover 三种填充方法，默认值是 Contain
     * Fill 不保持宽高比进行放大缩小，使得图片或视频充满显示边界，对齐方式为水平居中
     * Contain 保持宽高比进行缩小或者放大，使得图片或视频完全显示在显示边界内，对齐方式为水平居中
     * Cover 保持宽高比进行缩小或者放大，使得图片或视频两边都大于或等于显示边界，对齐方式为水平居中
     *
     * @return 返回 PhotoViewModel 类型，支持链式调用
     */
    public setImageFit(imageFit: string): PhotoViewModel
    
    /*
     * 设置图片是否可缩放，默认值为true
     * @param isZoom - 传入图片是否支持缩放功能，若为 true，则图片可缩放、反之，图片不可缩放
     *
     * @return 返回 PhotoViewModel 类对象，支持链式调用
     */
    public setZoom(isZoom: boolean): PhotoViewModel
    
    /*
     * 设置错误图片，当图片加载失败时，可以使用错误图片当占位图
     * @param res - 本地图片资源
     *
     * @return 返回 PhotoViewModel 类对象，支持链式调用
     */
    public setImageError(res: Resource): PhotoViewModel
    
    /*
     * 设置图片解码尺寸。仅在目标尺寸小于图源尺寸时生效。SVG类型图源和PixelMap资源不支持该属性设置。
     * @param width - 图片解码尺寸宽度，默认为0
     * @param height - 图片解码尺寸高度，默认为0
     *
     * @return 返回 PhotoViewModel 类对象，支持链式调用
     */
    public setSourceSize(width: number, height: number): PhotoViewModel
    
    /*
     * 设置组件默认拖拽效果
     * @param draggable - 组件默认拖拽效果，设置为true时，组件可拖拽，绑定的长按手势不生效。若用户需要设置自定义手势，则需要将draggable设置为false,默认值为false
     *
     * @return 返回 PhotoViewModel 类对象，支持链式调用
     */
    public setDraggable(draggable: boolean): PhotoViewModel
    
    /*
     * 图片数据加载成功触发回调，返回图片加载成功的状态值
     * @param callback - 图片加载成功的回调函数，loadingStatus表示图片加载成功的状态值，当返回值为0时，表示图片数据加载成功。当返回值为1时，表示图片解码成功。
     *
     * @return 返回 PhotoViewModel 类对象，支持链式调用
     */
    public setOnComplete(callback: (loadingStatus: number) => void): PhotoViewModel
    
    /*
     * 图片加载异常时触发回调
     * @param callback - 图片加载异常的回调函数，errorComponentWidth表示组件的宽，errorComponentHeight表示组件的高，message表示报错信息
     *
     * @return 返回 PhotoViewModel 类对象，支持链式调用
     */
    public setOnError(callback: (errorComponentWidth: number, errorComponentHeight: number, message: string) => void): PhotoViewModel
}
```