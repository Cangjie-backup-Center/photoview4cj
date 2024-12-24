/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
public class TransitionSample {
    @State
    var data: PhotoViewModel = PhotoViewModel()
    @State
    var numbers: Array<Int64> = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]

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
                Text("ActivityTransition Sample")
                    .width(75.percent)
                    .fontColor(0xffffff)
                    .fontSize(20)
                    .margin(top: 4)
            }
                .width(100.percent)
                .height(60)
                .backgroundColor(0x3d3d3d)
            Grid() {
                ForEach(
                    numbers,
                    itemGeneratorFunc: {
                        number: Int64, _: Int64 => GridItem() {
                            Image(@r(app.media.wallpaper))
                                .width(100.percent)
                                .height(200)
                        }.onClick({
                            event => Router.push(url: "TransitionSampleTo")
                        })
                    }
                )
            }
                .columnsTemplate("1fr 1fr")
                .width(100.percent)
                .backgroundColor(0xFAEEE0)
        }
            .height(100.percent)
            .width(100.percent)
            .backgroundColor(0x3d3d3d)
    }
}
