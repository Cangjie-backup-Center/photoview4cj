/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry.pages

import ohos.state_macro_manage.*

@Component
public class ViewPager {
    @State
    var data: PhotoViewModel = PhotoViewModel()
    @State
    var data1: PhotoViewModel = PhotoViewModel()
    @State
    var data2: PhotoViewModel = PhotoViewModel()
    private var swiperController: SwiperController = SwiperController()
    @State
    var disableSwipe: Bool = false
    @State
    var currentIndex: Int32 = 0

    var pageInfo: NavPathStack = NavPathStack()

    func getData2(): PhotoViewModel {
        data2
            .setImageResource(@r(app.media.wallpaper))
            .setSwipeDirection(SwipeDirection.Horizontal)
            .isParentSwiper(true)
        data2.setOnSwipeListener(MyOnSwipeListener())
        data2.gestureConversion(PanDirection.None, SwipeDirection.Vertical, true)
        return data2
    }

    func getData1(): PhotoViewModel {
        data1
            .setImageResource(@r(app.media.wallpaper))
            .setSwipeDirection(SwipeDirection.Horizontal)
            .isParentSwiper(true)
        data1.setOnSwipeListener(MyOnSwipeListener())
        data1.gestureConversion(PanDirection.None, SwipeDirection.Vertical, true)
        return data1
    }

    func getData(): PhotoViewModel {
        data.initMatrix()
        data
            .setImageResource(@r(app.media.wallpaper))
            .setSwipeDirection(SwipeDirection.Horizontal)
            .isParentSwiper(true)
        data.setOnSwipeListener(MyOnSwipeListener())
        data.gestureConversion(PanDirection.None, SwipeDirection.Vertical, true)
    }

    func build() {
        NavDestination() {
            Column() {
                Swiper(swiperController) {
                    PhotoView(model: data)
                    PhotoView(model: getData1())
                    PhotoView(model: getData2())
                }
                    .index(Int64(currentIndex))
                    .vertical(false) // 默认横向切换
                    .disableSwipe(disableSwipe)
                    .onChange(
                        {
                            index =>
                            data.scale = data.scaleMin
                            data.resetMatrix()
                            data1.scale = data1.scaleMin
                            data1.resetMatrix()
                            data2.scale = data2.scaleMin
                            data2.resetMatrix()
                        }
                    )
                    .onGestureSwipe({
                        index, extraInfo =>
                    })
                    .onAnimationStart({
                        index, targetIndex, extraInfo =>
                    })
                    .onAnimationEnd(
                        {
                            index, extraInfo =>
                            match (index) {
                                case 0 =>
                                    if (currentIndex == index && data.getScale() > data.getMinimumScale()) {
                                        data.gestureConversion(PanDirection.All, SwipeDirection.None, Option<Bool>.None)
                                    }
                                case 1 =>
                                    if (currentIndex == index && data1.getScale() > data.getMinimumScale()) {
                                        data1.gestureConversion(PanDirection.All, SwipeDirection.None, Option<Bool>.None
                                        )
                                    }
                                case 2 =>
                                    if (currentIndex == index && data2.getScale() > data.getMinimumScale()) {
                                        data2.gestureConversion(PanDirection.All, SwipeDirection.None, Option<Bool>.None
                                        )
                                    }
                                case _ => ()
                            }
                            currentIndex = index
                        }
                    )
            }.height(100.percent).width(100.percent).backgroundColor(0x3d3d3d)
        }.onReady({
            context => pageInfo = context.pathStack
        }).hideTitleBar(true)
    }
}

class MyOnSwipeListener <: OnSwipeListener {
    public override func onSwipeListener(ableSwipe: Bool): Bool {
        return ableSwipe
    }
}
