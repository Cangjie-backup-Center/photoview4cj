import { PhotoView, PhotoViewModel } from '@cangjie-tpc/photoView';

@Entry
@Component
struct setElement {
  @State cjPhotoViewModel: PhotoViewModel = new PhotoViewModel()
  @State ready: boolean = false

  async aboutToAppear(): Promise<void> {
    const res = $r("app.media.a8820_4860");
    let array = await this.getUIContext().getHostContext()?.resourceManager?.getMediaContent(res.id)
    if (array) {
      this.cjPhotoViewModel.setImageElement(array)
    }
    this.cjPhotoViewModel.setImageError($r('app.media.fail'))
    this.ready = true
  }

  build() {
    Row() {
      Column() {
        if (this.ready) {
          PhotoView({ model: this.cjPhotoViewModel })
        }
      }
      .width('100%')
    }
    .height('100%')
  }
}

