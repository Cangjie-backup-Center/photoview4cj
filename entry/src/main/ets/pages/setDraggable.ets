import { PhotoView, PhotoViewModel } from '@cangjie-tpc/photoView';

@Entry
@Component
struct setDraggable {
  @State cjPhotoViewModel1: PhotoViewModel = new PhotoViewModel()

  aboutToAppear(): void {
    this.cjPhotoViewModel1.setImageURI('https://images.unsplash.com/photo-1750345582709-e88df4c18016?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764')
    this.cjPhotoViewModel1.setOnComplete((loadingStatus) => {
      console.error("cjPhotoViewModel1.loadingStatus  ==========>" + loadingStatus)
    })
    this.cjPhotoViewModel1.setDraggable(true)
  }

  build() {
    Column() {
      PhotoView({ model: this.cjPhotoViewModel1 })
    }
    .width('100%')
    .height('100%')
  }
}

