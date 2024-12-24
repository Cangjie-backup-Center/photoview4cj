/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
public class Launcher {
    func build() {
        Flex(FlexParams(direction: FlexDirection.Column)) {
            Column() {
                Row(5) {
                    Text("PhotoView Sample")
                        .width(100.percent)
                        .fontColor(0xffffff)
                        .fontSize(20)
                        .margin(left: 10, top: 4)
                }
                    .width(100.percent)
                    .height(44)
                    .backgroundColor(0x3d3d3d)
                Text("Simple Sample")
                    .width(100.percent)
                    .height(80)
                    .fontColor(0xffffff)
                    .fontSize(30)
                    .textAlign(TextAlign.Center)
                    .margin(top: 4)
                    .onClick({
                        event => Router.push(url: "SimpleSample")
                    })

                Text("ViewPager Sample")
                    .width(100.percent)
                    .height(80)
                    .fontColor(0xffffff)
                    .fontSize(30)
                    .textAlign(TextAlign.Center)
                    .onClick({
                        event => Router.push(url: "ViewPager")
                    })

                Text("Rotation Sample")
                    .width(100.percent)
                    .height(80)
                    .fontColor(0xffffff)
                    .fontSize(30)
                    .textAlign(TextAlign.Center)
                    .onClick({
                        event => Router.push(url: "RotationSample")
                    })

                Text("Picasso Sample")
                    .width(100.percent)
                    .height(80)
                    .fontColor(0xffffff)
                    .fontSize(30)
                    .textAlign(TextAlign.Center)
                    .onClick({
                        event => Router.push(url: "PicassoSample")
                    })

                Text("Coil Sample")
                    .width(100.percent)
                    .height(80)
                    .fontColor(0xffffff)
                    .fontSize(30)
                    .textAlign(TextAlign.Center)
                    .onClick({
                        event => Router.push(url: "CoilSample")
                    })

                Text("Activity Transition Sample")
                    .width(100.percent)
                    .height(80)
                    .fontColor(0xffffff)
                    .fontSize(30)
                    .textAlign(TextAlign.Center)
                    .onClick({
                        event => Router.push(url: "TransitionSample")
                    })

                Text("Immersive Sample")
                    .width(100.percent)
                    .height(80)
                    .fontColor(0xffffff)
                    .fontSize(30)
                    .textAlign(TextAlign.Center)
                    .onClick({
                        event => Router.push(url: "Immersive")
                    })
            }
                .height(100.percent)
                .width(100.percent)
                .backgroundColor(0x3d3d3d)
        }.backgroundColor(0x000000)
    }
}
