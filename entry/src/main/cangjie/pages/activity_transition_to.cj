/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class TransitionSampleTo {
    @State
    var data: PhotoViewModel = PhotoViewModel()

    var pageInfo: NavPathStack = NavPathStack()

    func build() {
        NavDestination() {
            Column() {
                PhotoView(model: getData())
            }.height(100.percent).width(100.percent).backgroundColor(0x3d3d3d)
        }.onReady({
            context => pageInfo = context.pathStack
        }).hideTitleBar(true)
    }

    public func getData(): PhotoViewModel {
        data.initMatrix()
        return data.setImageResource(@r(app.media.wallpaper))
    }
}
