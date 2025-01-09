/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import tpc.UIKit.*
import ohos_app_cangjie_entry.pages.*

@HybridComponentEntry
@Component
public class Index {
    let routerStack: NavPathStack = NavPathStack()

    @Builder
    func pageMap(name: String) {
        if (name == "SimpleSample") {
            SimpleSample()
        } else if (name == "ViewPager") {
            ViewPager()
        } else if (name == "RotationSample") {
            RotationSample()
        } else if (name == "PicassoSample") {
            PicassoSample()
        } else if (name == "CoilSample") {
            CoilSample()
        } else if (name == "TransitionSample") {
            TransitionSample()
        } else if (name == "Immersive") {
            Immersive()
        }
    }

    func build() {
        Navigation(routerStack) {
            Flex(FlexParams(direction: FlexDirection.Column)) {
                Column() {
                    Row(5) {
                        Text("PhotoView Sample")
                            .width(100.percent)
                            .fontColor(0xffffff)
                            .fontSize(20)
                            .margin(left: 10, top: 4)
                    }.width(100.percent).height(44).backgroundColor(0x3d3d3d)
                    Text("Simple Sample")
                        .width(100.percent)
                        .height(80)
                        .fontColor(0xffffff)
                        .fontSize(30)
                        .textAlign(TextAlign.Center)
                        .margin(top: 4)
                        .onClick({
                            event => routerStack.pushPath(NavPathInfo(name: "SimpleSample", param: ""))
                        })

                    Text("ViewPager Sample")
                        .width(100.percent)
                        .height(80)
                        .fontColor(0xffffff)
                        .fontSize(30)
                        .textAlign(TextAlign.Center)
                        .onClick({
                            event => routerStack.pushPath(NavPathInfo(name: "ViewPager", param: ""))
                        })

                    Text("Rotation Sample")
                        .width(100.percent)
                        .height(80)
                        .fontColor(0xffffff)
                        .fontSize(30)
                        .textAlign(TextAlign.Center)
                        .onClick({
                            event => routerStack.pushPath(NavPathInfo(name: "RotationSample", param: ""))
                        })

                    Text("Picasso Sample")
                        .width(100.percent)
                        .height(80)
                        .fontColor(0xffffff)
                        .fontSize(30)
                        .textAlign(TextAlign.Center)
                        .onClick({
                            event => routerStack.pushPath(NavPathInfo(name: "PicassoSample", param: ""))
                        })

                    Text("Coil Sample")
                        .width(100.percent)
                        .height(80)
                        .fontColor(0xffffff)
                        .fontSize(30)
                        .textAlign(TextAlign.Center)
                        .onClick({
                            event => routerStack.pushPath(NavPathInfo(name: "CoilSample", param: ""))
                        })

                    Text("Activity Transition Sample")
                        .width(100.percent)
                        .height(80)
                        .fontColor(0xffffff)
                        .fontSize(30)
                        .textAlign(TextAlign.Center)
                        .onClick({
                            event => routerStack.pushPath(NavPathInfo(name: "TransitionSample", param: ""))
                        })

                    Text("Immersive Sample")
                        .width(100.percent)
                        .height(80)
                        .fontColor(0xffffff)
                        .fontSize(30)
                        .textAlign(TextAlign.Center)
                        .onClick({
                            event => routerStack.pushPath(NavPathInfo(name: "Immersive", param: ""))
                        })
                }.height(100.percent).width(100.percent).backgroundColor(0x3d3d3d)
            }.backgroundColor(0x000000)
        }.navDestination(bind<String>(pageMap, this))
    }
}
