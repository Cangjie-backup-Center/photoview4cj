/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*
import std.sync.*

@Component
public class RotationSample {
    @State
    var data: PhotoViewModel = PhotoViewModel()
    @State
    var editFlag: Bool = false
    @State
    var rotating: Bool = false
    var flag: Bool = false
    var timer: ?Timer = Option<Timer>.None
    var dialogController: CustomDialogController = CustomDialogController(
        CustomDialogControllerOptions(builder: CustomDialogExample(confirm: onAccept), alignment: DialogAlignment.Top,
            offset: COffset(100.vp, 20.vp), cancel: {
                => AppLog.info("click the callback in the blank area")
            }, autoCancel: true))

    var pageInfo: NavPathStack = NavPathStack()

    func onAccept(index: Int64): Unit {
        if (index == 0) {
            data.setRotationBy(10)
        } else if (index == 1) {
            data.setRotationBy(-10)
        } else if (index == 2) {
            if (flag) {
                timer?.cancel()
                flag = false
            } else {
                timer = Timer.repeat(
                    40 * Duration.millisecond,
                    40 * Duration.millisecond,
                    {
                        =>
                        flag = true
                        data.setRotationBy(1)
                    }
                )
            }
        } else if (index == 3) {
            data.setRotationTo(0)
        } else if (index == 4) {
            data.setRotationTo(90)
        } else if (index == 5) {
            data.setRotationTo(180)
        } else if (index == 6) {
            data.setRotationTo(270)
        }
    }

    func toogleRotation(): Unit {
        AppLog.info("photo ro:" + "${rotating}")
        if (rotating) {
        } else {
            data.setRotationBy(1)
        }
        rotating = if (rotating) {
            false
        } else {
            true
        }
        AppLog.info("photo rotating:" + "${rotating}")
    }

    func onShow() {
        AppLog.info("onAccept onShow")
    }

    func build() {
        NavDestination() {
            Stack(Alignment.Top) {
                PhotoView(model: getData())
                Row(5) {
                    Image(@r(app.media.back)).width(45).height(45).margin(left: 5).onClick({
                        event => pageInfo.pop()
                    })
                    Text("Rotation Sample")
                        .width(75.percent)
                        .fontColor(0xffffff)
                        .fontSize(20)
                        .margin(top: 10)
                        .layoutWeight(1)
                    Image(@r(app.media.more))
                        .width(45)
                        .height(45)
                        .margin(right: 5)
                        .onClick({
                            event => dialogController.`open`()
                        })
                }.width(100.percent).height(80).backgroundColor(0x3d3d3d)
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

@CustomDialog
class CustomDialogExample {
    var controller: Option<CustomDialogController> = Option.None
    var confirm: (Int64) -> Unit

    func build() {
        Column() {
            Text("Rotate 10° Right")
                .width(100.percent)
                .height(60)
                .padding(left: 20)
                .fontSize(14)
                .fontColor(0xffffff)
                .margin(top: 10)
                .onClick(
                    {
                        event =>
                        controller?.close()
                        confirm(0)
                    }
                )
            Text("Rotate 10° Left")
                .width(100.percent)
                .padding(left: 20)
                .fontSize(14)
                .height(60)
                .fontColor(0xffffff)
                .margin(top: 10)
                .onClick(
                    {
                        event =>
                        controller?.close()
                        confirm(1)
                    }
                )
            Text("Toggle Automatic Rotation")
                .width(100.percent)
                .padding(left: 20)
                .fontSize(14)
                .height(60)
                .fontColor(0xffffff)
                .margin(top: 10)
                .onClick(
                    {
                        event =>
                        controller?.close()
                        confirm(2)
                    }
                )
            Text('Reset to 0')
                .width(100.percent)
                .padding(left: 20)
                .fontSize(14)
                .height(60)
                .fontColor(0xffffff)
                .margin(top: 10)
                .onClick(
                    {
                        event =>
                        controller?.close()
                        confirm(3)
                    }
                )
            Text('Reset to 90')
                .width(100.percent)
                .padding(left: 20)
                .fontSize(14)
                .height(60)
                .fontColor(0xffffff)
                .margin(top: 10)
                .onClick(
                    {
                        event =>
                        controller?.close()
                        confirm(4)
                    }
                )
            Text('Reset to 180')
                .width(100.percent)
                .padding(left: 20)
                .fontSize(14)
                .height(60)
                .fontColor(0xffffff)
                .margin(top: 10)
                .onClick(
                    {
                        event =>
                        controller?.close()
                        confirm(5)
                    }
                )
            Text('Reset to 270')
                .width(100.percent)
                .padding(left: 20)
                .fontSize(14)
                .height(60)
                .fontColor(0xffffff)
                .margin(top: 10)
                .onClick(
                    {
                        event =>
                        controller?.close()
                        confirm(6)
                    }
                )
        }.backgroundColor(0x3d3d3d)
    }
}
