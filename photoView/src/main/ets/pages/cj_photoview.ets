import { NodeController, FrameNode } from '@kit.ArkUI';
import { requireCJLib } from 'libark_interop_loader.so'
import { CustomLib, CJPhotoviewModel } from 'libphotoView.so';

export const global_customLib: CustomLib = requireCJLib("libphotoView.so") as CustomLib

export const global_cjLib: CJLib = requireCJLib("libphotoView.so") as CJLib

export interface CJLib {
  getCJResource(imageResource?: Resource, errorResource?: Resource): void
}

class CJNodeController extends NodeController {
  rootNode?: FrameNode = undefined
  model?: CJPhotoviewModel

  constructor(model?: CJPhotoviewModel) {
    super()
    this.model = model
  }

  makeNode(ctx: UIContext): FrameNode | null {
    if (this.rootNode === undefined) {
      this.rootNode = new FrameNode(ctx)
      global_customLib.getLoadCJPage(this.model)
    }
    return this.rootNode
  }
}

@Component
export struct PhotoView {
  private photoViewNode: CJNodeController | null = null
  @State model?: PhotoViewModel = undefined

  async aboutToAppear(): Promise<void> {
    this.photoViewNode = new CJNodeController(await this.getModel())
  }

  build() {
    NodeContainer(this.photoViewNode)
  }

  async convertPixelMapToArrayBuffer(pixelMap: PixelMap): Promise<ArrayBuffer> {
    const imageInfo = await pixelMap.getImageInfo()
    const bufferSize = imageInfo.size.height * imageInfo.size.width * 4 // RGBA 每像素4字节
    const arrayBuffer = new ArrayBuffer(bufferSize)
    await pixelMap.readPixelsToBuffer(arrayBuffer)
    return arrayBuffer
}

  async getModel(): Promise<CJPhotoviewModel> {
    let cjSVGImageViewModel: CJPhotoviewModel = new global_customLib.CJPhotoviewModel()
    if (this.model !== undefined) {
      if (this.model.resource !== undefined || this.model.errorSource !== undefined) {
        global_cjLib.getCJResource(this.model.resource, this.model.errorSource)
      }
      if (this.model.src != '') {
        cjSVGImageViewModel.setImageURI(this.model.src)
      }
      if (this.model.pixelMap !== undefined) {
        cjSVGImageViewModel.setImageElement(this.model.pixelMap)
      }
      if (this.model.imageFit != '') {
        cjSVGImageViewModel.setImageFit(this.model.imageFit)
      }
      cjSVGImageViewModel.setZoom(this.model.isZoom)
      if (this.model.imageSourceSizeWidth > 0 && this.model.imageSourceSizeHeight > 0) {
        cjSVGImageViewModel.setSourceSize(this.model.imageSourceSizeWidth, this.model.imageSourceSizeHeight)
      }
      cjSVGImageViewModel.setDraggable(this.model.draggable)
      if (this.model.onCompleteCallback !== undefined) {
        cjSVGImageViewModel.setCompleteCallback(this.model.onCompleteCallback)
      }
      if (this.model.onErrorCallback!== undefined) {
        cjSVGImageViewModel.setErrorCallback(this.model.onErrorCallback)
      }
    }
    return cjSVGImageViewModel
  }
}

export class PhotoViewModel {
  src: string = ''
  resource?: Resource = undefined
  pixelMap?: Uint8Array = undefined
  imageFit: string = ''
  isZoom: boolean = true
  errorSource?: Resource = undefined
  imageSourceSizeWidth: number = 0
  imageSourceSizeHeight: number = 0
  draggable: boolean = false
  loadingStatus: number = 0
  errorComponentWidth: number = 0
  errorComponentHeight: number = 0
  errorMessage: string = ""
  onCompleteCallback?: (loadingStatus: number) => void = undefined
  onErrorCallback?: (errorComponentWidth: number, errorComponentHeight: number, message: string) => void

  public setImageResource(resource: Resource): PhotoViewModel {
    this.resource = resource
    return this
  }

  public setImageURI(src: string): PhotoViewModel {
    this.src = src
    return this
  }

  public setImageElement(pixelMap: Uint8Array): PhotoViewModel {
    this.pixelMap = pixelMap
    return this
  }

  public setImageFit(imageFit: string): PhotoViewModel {
    this.imageFit = imageFit
    return this
  }

  public setZoom(isZoom: boolean): PhotoViewModel {
    this.isZoom = isZoom
    return this
  }

  public setImageError(res: Resource): PhotoViewModel {
    this.errorSource = res
    return this
  }

  public setSourceSize(width: number, height: number): PhotoViewModel {
    this.imageSourceSizeWidth = width
    this.imageSourceSizeHeight = height
    return this
  }

  public setDraggable(draggable: boolean): PhotoViewModel {
    this.draggable = draggable
    return this
  }

  public setOnComplete(callback: (loadingStatus: number) => void): PhotoViewModel {
    this.onCompleteCallback = callback
    return this
  }

  public setOnError(callback: (errorComponentWidth: number, errorComponentHeight: number, message: string) => void): PhotoViewModel {
    this.onErrorCallback = callback
    return this
  }
}

