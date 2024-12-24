# photoView4cj 特性文档

## 介绍

photoView4cj 是一个图片缩放浏览组件，图片支持缩放，平移，旋转

## 1 photoView4cj

### 1.1 photoView4cj

#### 1.1.1 EntryOhos Class API Description

class PhotoViewModel 图片数据封装类
```cangjie
public class PhotoViewModel {
    
    /*
     * 无参构造器
     */
    public init()
    
    /*
     * 初始化 PhotoViewModel 类对象中的 matrix 属性，前置操作。因 @Publish 修饰的属性 matrix 是可被观测的属性，当其值改变时会触发 UI 更新，因此在使用 PhotoViewModel 类对象时，为了确保所有属性都被初始化好，此方法需前置调用一次。
     */
    public func initMatrix(): Unit

    /*
     * 设置图像匹配参数
     * 
     * 参数 imageFit - 传入图片匹配参数
     * @return 返回 PhotoViewModel 类对象
     */
    public func setImageFit(imageFit: ImageFit): PhotoViewModel

    /*
     * 设置预览图像(占位图)
     * 
     * 参数 src - 传入网络图片 Uri
     * @return 返回 PhotoViewModel 类对象
     */
    public func setPreviewImageStr(src: String): PhotoViewModel
    
    /*
     * 设置预览图像(占位图)
     * 
     * 参数 src - 传入 AppResource 类
     * @return 返回 PhotoViewModel 类对象
     */
    public func setPreviewImageResource(src: AppResource): PhotoViewModel
    
    /*
     * 设置预览图像(占位图)
     * 
     * 参数 src - 传入 PixelMap 类
     * @return 返回 PhotoViewModel 类对象
     */
    public func setPreviewImagePixelMap(src: PixelMap): PhotoViewModel
    
    /*
     * 设置图片缩放比例，支持是否支持手势缩放
     * 
     * 参数 scale - 传入图片缩放值
     * 参数 animate - 是否支持手势缩放，，默认为 false
     * @return 返回 PhotoViewModel 类对象
     */
    public func setScale(scale: Float64, animate: Bool): PhotoViewModel
    
    /*
     * 从 resources 包中获取图片资源
     * 
     * 参数 src - 从 resources 包中获取图片资源，并封装到 PhotoViewModel 类对象中
     * @return 返回 PhotoViewModel 类对象
     */
    public func setImageResource(src: OhosResource): PhotoViewModel
    
    /*
     * 从 Uri 地址中获取图片资源
     * 
     * 参数 src - 从 Uri 地址中获取图片资源，并封装到 PhotoViewModel 类对象中
     * @return 返回 PhotoViewModel 类对象
     */
    public func setImageURI(src: String): PhotoViewModel
    
    /*
     * 从 PixelMap 对象中获取图片资源
     * 
     * 参数 src - 从 PixelMap 对象中获取图片资源，并封装到 PhotoViewModel 类对象中
     * @return 返回 PhotoViewModel 类对象
     */
    public func setImageElement(src: PixelMap): PhotoViewModel
    
    /*
     * 判断图片是否支持缩放
     *
     * @return 返回图片是否支持缩放
     */
    public func isZoomEnabled(): Bool

    /*
     * 设置图片是否可缩放
     * 
     * 参数 zoomable - 传入图片是否支持缩放功能，若为 true，则图片可缩放、反之，图片不可缩放
     * @return 返回 PhotoViewModel 类对象
     */
    public func setZoomable(zoomable: Bool): PhotoViewModel
    
    /*
     * 设置基础旋转值
     *
     * 参数 degrees - 基础旋转值
     * @return 返回 PhotoViewModel 类对象
     */
    public func setBaseRotation(degrees: Float64): PhotoViewModel

    /*
     * 设置旋转中心点
     *
     * 参数 x - 中心点坐标 x
     * 参数 y - 中心点坐标 y
     * 参数 z - 中心点坐标 z
     * @return 返回 PhotoViewModel 类对象
     */
    public func setRotationCenter(x: Float64, y: Float64, z: Float64): PhotoViewModel

    /*
     * 将图片旋转角度设置为目标角度值
     * 
     * 参数 rotationDegree - 传入的旋转角度值
     * @return 返回 PhotoViewModel 类对象
     */
    public func setRotationTo(rotationDegree: Float64): PhotoViewModel
    
    /*
     * 从目标角度值进行旋转
     * 
     * 参数 rotationDegree - 传入的目标旋转角度值
     * @return 返回 PhotoViewModel 类对象
     */
    public func setRotationBy(rotationDegree: Float64): PhotoViewModel
    
    /*
     * 设置图片最大缩放比
     * 
     * 参数 maximumScale - 传入的最大缩放比
     * @return 返回 PhotoViewModel 类对象
     */
    public func setMaximumScale(maximumScale: Float64): PhotoViewModel
    
    /*
     * 设置图片最小缩放比
     * 
     * 参数 maximumScale - 传入的最小缩放比
     * @return 返回 PhotoViewModel 类对象
     */
    public func setMediumScale(mediumScale: Float64): PhotoViewModel
    
    /*
     * 设置图片中间缩放比
     * 
     * 参数 maximumScale - 传入的中间缩放比
     * @return 返回 PhotoViewModel 类对象
     */
    public func setMinimumScale(minimumScale: Float64): PhotoViewModel

    /*
     * 获取当前缩放比
     *
     * @return 返回当前缩放比
     */
    public func getScale(): Float64
    
    /*
     * 获取图片最大缩放比
     *
     * @return 返回最大缩放比
     */
    public func getMaximumScale(): Float64
    
    /*
     * 获取图片最小缩放比
     *
     * @return 返回图片最小缩放比
     */
    public func getMinimumScale(): Float64
    
    /*
     * 获取图片中间缩放比
     *
     * @return 返回中间缩放比
     */
    public func getMediumScale(): Float64
    
    /*
     * 设置图片点击监听器
     *
     * 参数 listener 传入自定义点击监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnPhotoTapListener(listener: OnPhotoTapListener): PhotoViewModel
    
    /*
     * 设置查看图片时点击监听器
     *
     * 参数 listener 传入自定义点击监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnViewTapListener(listener: OnViewTapListener): PhotoViewModel
    
    /*
     * 设置视图上的拖动监听器
     *
     * 参数 listener 传入自定义拖动监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnViewDragListener(listener: OnViewDragListener): PhotoViewModel
    
    /*
     * 设置缩放比例修改监听器
     *
     * 参数 scaleChangeListener 传入自定义缩放比例修改监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnScaleChangeListener(scaleChangeListener: OnScaleChangedListener): PhotoViewModel
    
    /*
     * 设置外部图片点击监听器
     *
     * 参数 outsidePhotoTapListener 传入外部图片点击监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnOutsidePhotoTapListener(outsidePhotoTapListener: OnOutsidePhotoTapListener): PhotoViewModel
    
    /*
     * 设置图片双击监听器
     *
     * 参数 outsidePhotoTapListener 传入图片双击监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnDoubleTapListener(onDoubleTapListener: OnDoubleTapListener): PhotoViewModel
    
    /*
     * 设置单击监听器
     *
     * 参数 listener 传入自定义单击监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnClickListener(listener: OnClickListener): PhotoViewModel
    
    /*
     * 设置长按监听器
     *
     * 参数 listener 传入自定义长按监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnLongClickListener(listener: OnLongPressListener): PhotoViewModel
    
    /*
     * 设置矩阵变换监听器
     *
     * 参数 listener 传入自定义矩阵变换监听器
     * @return 返回 PhotoViewModel 类对象
     */
    public func setOnMatrixChangeListener(listener: OnMatrixChangedListener): PhotoViewModel
    
    /*
     * 更新矩阵变换属性
     */
    public func updateMatrix(): Unit
    
    /*
     * 重置矩阵变换属性
     */
    public func resetMatrix(): Unit
    
    /*
     * 获取矩阵变换内置对象
     *
     * @return 返回 Matrix4Transit 矩阵变换内置对象
     */
    public func getSuppMatrix(): Matrix4Transit
    
    /*
     * 设置矩阵变换内置对象
     *
     * 参数 matrix 传入自定义矩阵变换内置对象
     * @return 返回 PhotoViewModel 类对象
     */
    public func setSuppMatrix(matrix: Matrix4Transit): PhotoViewModel
    
    /*
     * 判断是否缩放
     *
     * @return 返回 Bool 类型
     */
    public func isScaling(): Bool
    
    /*
     * 判断是否拖动
     *
     * @return 返回 Bool 类型
     */
    public func isDragging(): Bool
    
    /*
     * 获取矩形类对象
     *
     * @return 返回 Option 类型
     */
    public func getRectF(): ?RectF
    
    /*
     * 设置图片偏移量
     *
     * 参数 offsetX 平移坐标 x
     * 参数 offsetX 平移坐标 y
     */
    public func setOffset(offsetX: Float64, offsetY: Float64): Unit
}
```