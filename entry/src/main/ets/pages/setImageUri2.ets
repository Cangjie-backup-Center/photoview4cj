import { PhotoView, PhotoViewModel } from '@cangjie-tpc/photoView';
import { matrix4 } from '@kit.ArkUI';

@Entry
@Component
struct setImageUri2 {
  @State cjPhotoViewModel: PhotoViewModel = new PhotoViewModel()
  @State cjPhotoViewModel2: PhotoViewModel = new PhotoViewModel()
  @State cjPhotoViewModel3: PhotoViewModel = new PhotoViewModel()
  martix: matrix4.Matrix4Transit = matrix4.identity().scale({x: 0.3, y: 0.3}).rotate({x: 1.0, y: 1.0, z: 2.0, angle: 30}).translate({x: 20, y: 20})

  aboutToAppear(): void {
    this.cjPhotoViewModel.setImageURI('https://images.unsplash.com/photo-1750345582709-e88df4c18016?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764')
    this.cjPhotoViewModel.setImageError($r('app.media.fail'))
    this.cjPhotoViewModel.setOnComplete((loadingStatus) => {
      console.error("==========>" + loadingStatus)
    })

    this.cjPhotoViewModel2.setImageURI('https://images.unsplash.com/photo-1750345582709-e88df4c18016?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764')
    this.cjPhotoViewModel2.setOnComplete((loadingStatus) => {
      console.error("==========>" + loadingStatus)
    })

    this.cjPhotoViewModel3.setImageURI('https://images.unsplash.com/photo-1750345582709-e88df4c18016?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764')
    this.cjPhotoViewModel3.setOnComplete((loadingStatus) => {
      console.error("==========>" + loadingStatus)
    })
  }

  build() {
    Column() {
      PhotoView({ model: this.cjPhotoViewModel })
        .width(100)
        .height(100)
      PhotoView({ model: this.cjPhotoViewModel2 })
        .width(100)
        .height(100)
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
        .transform(this.martix)
      PhotoView({ model: this.cjPhotoViewModel3 })
        .width(100)
        .height(100)
        .expandSafeArea([SafeAreaType.SYSTEM], [SafeAreaEdge.TOP, SafeAreaEdge.BOTTOM])
        .translate({x: 20, y: 20})
    }
    .width('100%')
    .height('100%')
  }
}

