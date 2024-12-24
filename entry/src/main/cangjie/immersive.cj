/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
public class Immersive {
    @State
    var data: PhotoViewModel = PhotoViewModel()

    func build() {
        Column() {
            Row(5) {
                Image(@r(app.media.back))
                    .width(50)
                    .height(50)
                    .margin(left: 5)
                    .onClick({
                        event => Router.back()
                    })
                Text("Immersive Sample")
                    .width(75.percent)
                    .fontColor(0xffffff)
                    .fontSize(20)
                    .margin(top: 4)
            }
                .width(100.percent)
                .height(60)
                .backgroundColor(0x3d3d3d)
            PhotoView(model: getData())
        }
            .height(100.percent)
            .width(100.percent)
            .backgroundColor(0x3d3d3d)
    }

    public func getData(): PhotoViewModel {
        data.initMatrix()
        return data.setImageURI("https://youjia-image.cdn.bcebos.com/yiche/b60f905d94743358bc041671edbb67a1.jpg")
    }
}
