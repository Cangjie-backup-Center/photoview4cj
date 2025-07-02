import { PhotoView, PhotoViewModel } from '@cangjie-tpc/photoView';

@Entry
@Component
struct setSourceSize {
  @State cjPhotoViewModel1: PhotoViewModel = new PhotoViewModel()
  @State cjPhotoViewModel2: PhotoViewModel = new PhotoViewModel()
  @State cjPhotoViewModel3: PhotoViewModel = new PhotoViewModel()

  aboutToAppear(): void {
    this.cjPhotoViewModel1.setImageURI('https://images.unsplash.com/photo-1750345582709-e88df4c18016?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764')
    this.cjPhotoViewModel1.setOnComplete((loadingStatus) => {
      console.error("cjPhotoViewModel1.loadingStatus  ==========>" + loadingStatus)
    })
    this.cjPhotoViewModel2.setImageURI('https://images.unsplash.com/photo-1750345582709-e88df4c18016?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764')
    this.cjPhotoViewModel2.setImageError($r('app.media.fail'))
    this.cjPhotoViewModel2.setOnComplete((loadingStatus) => {
      console.error("cjPhotoViewModel2.loadingStatus  ==========>" + loadingStatus)
    })
    this.cjPhotoViewModel2.setSourceSize(50, 50)

    this.cjPhotoViewModel3.setImageURI('https://images.unsplash.com/photo-1750345582709-e88df4c18016?ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&q=80&w=764')
    this.cjPhotoViewModel3.setOnComplete((loadingStatus) => {
      console.error("cjPhotoViewModel3.loadingStatus ==========>" + loadingStatus)
    })
    this.cjPhotoViewModel3.setSourceSize(10, 10)
  }

  build() {
    Column() {
      PhotoView({ model: this.cjPhotoViewModel1 })
        .width(200)
        .height(200)
      PhotoView({ model: this.cjPhotoViewModel2  })
        .width(200)
        .height(200)
        .borderWidth(1)
      PhotoView({ model: this.cjPhotoViewModel3  })
        .width(200)
        .height(200)
        .borderWidth(1)
    }
    .width('100%')
    .height('100%')
  }
}

