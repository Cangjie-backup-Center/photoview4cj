import { PhotoView, PhotoViewModel } from '@cangjie-tpc/photoView';

@Entry
@Component
struct setImageResource2 {
  @State cjPhotoViewModel: PhotoViewModel = new PhotoViewModel()

  aboutToAppear(): void {
    const res = $r('app.media.layered_image');
    res.bundleName = 'com.cangjie.photoview4cj';
    res.moduleName = 'entry';
    this.cjPhotoViewModel.setImageResource(res)
    this.cjPhotoViewModel.setImageError($r('app.media.fail'))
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

