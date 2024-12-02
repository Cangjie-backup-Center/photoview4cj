/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
public class CoilSample {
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
                Text("Coil Sample")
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
        return data.setImageURI(
            "https://contentcenter-drcn.dbankcdn.cn/pub_1/DevEcoSpace_1_900_9/56/v3/8MdhfSsCSMKj4sA6okUWrg/5uBx56tLTUO3RYQl-E5JiQ.jpg"
        )
    }
}
