export declare class CJPhotoviewModel {
    setImageURI(src: string): void
    setImageElement(pixelmapValue: ArrayBuffer): void
    setImageFit(imageFit: string): void
    setZoom(isZoom: boolean): void
    setSourceSize(width: number, height: number): void
    setDraggable(draggable: boolean): void
    setCompleteCallback(callback: (funcArg0: number) => void): void
    setErrorCallback(callback: (funcArg0: number, funcArg1: number, funcArg2: string) => void): void
    constructor ()
}
import { Context } from "@kit.AbilityKit"

export declare interface CustomLib {
    CJPhotoviewModel: {new (): CJPhotoviewModel}
    getLoadCJPage(model: CJPhotoviewModel): void
}

