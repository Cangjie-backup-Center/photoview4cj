import { PhotoView, PhotoViewModel } from '@cangjie-tpc/photoView';

@Entry
@Component
struct setImageUri {
  @State cjPhotoViewModel: PhotoViewModel = new PhotoViewModel()

  aboutToAppear(): void {
    this.cjPhotoViewModel.setImageURI('www.aaa.jpg')
    this.cjPhotoViewModel.setImageError($r('app.media.fail'))
    this.cjPhotoViewModel.setOnError((width, height, msg) => {
      console.error(`width=${width}, height=${height}, msg=${msg}`)
    })
  }

  build() {
    Row() {
      Column() {
        PhotoView({ model: this.cjPhotoViewModel })
      }
      .width('100%')
    }
    .height('100%')
  }
}

