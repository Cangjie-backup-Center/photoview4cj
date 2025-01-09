/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class Immersive {
    @State
    var data: PhotoViewModel = PhotoViewModel()

    var pageInfo: NavPathStack = NavPathStack()

    func build() {
        NavDestination() {
            Column() {
                Row(5) {
                    Image(@r(app.media.back)).width(50).height(50).margin(left: 5).onClick({
                        event => pageInfo.pop()
                    })
                    Text("Immersive Sample").width(75.percent).fontColor(0xffffff).fontSize(20).margin(top: 4)
                }.width(100.percent).height(60).backgroundColor(0x3d3d3d)
                PhotoView(model: getData())
            }.height(100.percent).width(100.percent).backgroundColor(0x3d3d3d)
        }.onReady({
            context => pageInfo = context.pathStack
        }).hideTitleBar(true)
    }

    public func getData(): PhotoViewModel {
        data.initMatrix()
        return data.setImageURI("https://youjia-image.cdn.bcebos.com/yiche/b60f905d94743358bc041671edbb67a1.jpg")
    }
}
