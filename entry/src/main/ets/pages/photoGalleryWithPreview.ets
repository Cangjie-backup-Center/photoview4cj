import { PhotoView, PhotoViewModel } from '@cangjie-tpc/photoView';
import { BasicDataSource, PhotoItem } from './basicDataSource';
import { router } from '@kit.ArkUI';

@Entry
@Component
struct PhotoGalleryWithPreview {
  @State photoList: BasicDataSource<PhotoItem> = new BasicDataSource<PhotoItem>([]) // 图片数据列表
  @State showPreview: boolean = false
  @State selectedItem: PhotoItem | null = null
  @State previewOpacity: number = 0
  @State previewScale: number = 0.8
  @State currentIndex: number = 0 // 当前预览索引
  @State showOriginButton: boolean = false
  scroller: Scroller = new Scroller();
  swiperController: SwiperController = new SwiperController()

  aboutToAppear(): void {
    this.photoList.pushData({
      id: '1',
      originSource: 'https://ts1.tc.mm.bing.net/th/id/R-C.a49cf27cfbee24183d88006b5841fb16?rik=TWGuugQYw6pjmg&riu=http%3a%2f%2fseopic.699pic.com%2fphoto%2f50035%2f9293.jpg_wh1200.jpg&ehk=%2btkvCKmuI1nvrpq1QuFOtjEL%2fZiegOimtcasKBEIaAU%3d&risl=&pid=ImgRaw&r=0',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '2',
      originSource: $r("app.media.snow"),
      isLocal: true,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '3',
      originSource: $r("app.media.a8820_4860"),
      isLocal: true,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '4',
      originSource: 'https://img.alicdn.com/tfs/TB1.XwmhL9l0K4jSZFqwuJ9lvXa-1024-1024.png',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '5',
      originSource: 'https://ts2.tc.mm.bing.net/th/id/OIP-C.Ii2I_R-x0iiYhL7Eti5g4QHaEK?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '6',
      originSource: 'https://file1.shop265.com/tk/2019/040662324dbb8d19957f5405e817c6ac.jpg',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '7',
      originSource: 'https://www.bizhigq.com/pc-img/2023-05/g3161.jpg',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '8',
      originSource: 'https://ts1.tc.mm.bing.net/th/id/R-C.1aa5c0105cbbd6e6f19c9a1e3960b003?rik=Eg3PLLtY5z3V4w&riu=http%3a%2f%2fn.sinaimg.cn%2fsinakd20114%2f0%2fw2048h1152%2f20220726%2f80e0-f5fffeb8b9d1231f390085dae9222120.jpg&ehk=eJhPwP8LqDSYMvC5oh7n2JrFce0fyDS%2ffXl%2b3Q%2bAlVk%3d&risl=&pid=ImgRaw&r=0',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '9',
      originSource: 'https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/5eed561ecdd66aa6e741aa406c18ad97.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '10',
      originSource: 'https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/046db072104849dbf8a921d9ac554e75.jpg?x-oss-process=image%2fresize%2cm_lfit%2cw_3840%2ch_2160',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '11',
      originSource: 'https://static.jstv.com/img/2022/9/6/2022961662446424834_468.jpg',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '12',
      originSource: 'https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/8390780941a9269cc0b641c10311b4f9.png?x-oss-process=image%2fresize%2cm_lfit%2cw_1920%2ch_1080',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '13',
      originSource: 'https://ts3.tc.mm.bing.net/th/id/OIP-C.9N6e8-23dWSkRGKGaup-fgHaHa?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '14',
      originSource: 'https://p0.qhimg.com/t019ef88291cbad5bc3.jpg',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '15',
      originSource: $r("app.media.ccc"),
      isLocal: true,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '16',
      originSource: 'https://ts1.tc.mm.bing.net/th/id/R-C.84e57b090c926b569cd2ab02f5748248?rik=4%2bgZTYY%2bmoxTmw&riu=http%3a%2f%2fwww.mjjq.com%2fblog%2fphotos%2fImage%2fmjjq-photos-908.jpg&ehk=C7pB0qEYhrEuCGM9HQ1nd3T8QF9hS9sMVhsTaqPZnF4%3d&risl=&pid=ImgRaw&r=0',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '17',
      originSource: 'https://ts3.tc.mm.bing.net/th/id/OIP-C.NEXrcqcHlPOIi1p0EX6wvQHaE7?cb=12&rs=1&pid=ImgDetMain&o=7&rm=3',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '18',
      originSource: 'https://youimg1.c-ctrip.com/target/0104j120006p3qa0gA978_D_10000_1200.jpg?proc=autoorient',
      isLocal: false,
      thumbSource: '',
      isOriginLoaded: true
    })
    this.photoList.pushData({
      id: '19',
      originSource: 'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d',
      isLocal: false,
      thumbSource: 'https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?w=200',
      isOriginLoaded: false
    })

    this.photoList.pushData({
      id: '20',
      thumbSource: '',
      originSource: 'https://ts1.tc.mm.bing.net/th/id/R-C.6c154126a24f3a41c14c6e4a0163bbfa?rik=K%2b9JCFJIwQd%2f7Q&riu=http%3a%2f%2fi1.hdslb.com%2fbfs%2farchive%2fea558e985f92689d3010802b46bc86b9464d3223.jpg&ehk=4eDyZazE0Kaz5CyimDbYY9p%2fHFkEuH2MB26ygs%2fCoW0%3d&risl=&pid=ImgRaw&r=0',
      isLocal: false,
      isOriginLoaded: true
    })

    this.photoList.pushData({
      id: '21',
      thumbSource: '',
      originSource: 'https://ts1.tc.mm.bing.net/th/id/R-C.e6c21147e66fcde23c40d7eff5bf38d8?rik=%2bik%2bnN6ob4zOOw&riu=http%3a%2f%2fa.davost.com%2fattachs%2farchive%2fimage%2f2016%2f0719%2fpatqdinlw9slzuo.jpg&ehk=Eb5o%2fThus89xYIevVcenU9QkVEIyquQl3cDaHZrPt70%3d&risl=&pid=ImgRaw&r=0',
      isLocal: false,
      isOriginLoaded: true
    })

    this.photoList.pushData({
      id: '22',
      thumbSource: 'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=200',
      originSource: 'https://images.unsplash.com/photo-1519681393784-d120267933ba',
      isLocal: false,
      isOriginLoaded: false
    })

    this.photoList.pushData({
      id: '23',
      thumbSource: '',
      originSource: 'https://pic2.zhimg.com/v2-561e8e0664897da12daeeefc855d86fd_r.jpg',
      isLocal: false,
      isOriginLoaded: true
    })

    this.photoList.pushData({
      id: '24',
      thumbSource: '',
      originSource: 'https://www.butiao.com/static/images/2023/08/02/5a207f49926f4355b5c88f7db9fbfb7c~noop_l0azk2y34g4.jpg',
      isLocal: false,
      isOriginLoaded: true
    })
  }

  build() {
    Stack() {
      Column() {
        Row({ space: 5 }) {
          Image($r('app.media.back'))
            .width(50)
            .height(50)
            .margin({ left: 5 })
            .onClick((event: ClickEvent) => {
              router.back()
            })
          Text('模拟相册示例')
            .width('75%')
            .fontColor(0xffffff)
            .fontSize(20)
            .margin({ top: 4 })
        }.width('100%').height(60).backgroundColor(0x3d3d3d)

        Grid() {
          LazyForEach(this.photoList, (item: PhotoItem, index: number) => {
            GridItem() {
              ClickablePhotoView({
                item: item,
                onItemClick: () => {
                  this.selectedItem = item
                  this.currentIndex = index
                  this.previewOpacity = 0
                  this.previewScale = 0.8
                  this.showPreview = true
                  this.showOriginButton = !!(item.thumbSource && item.originSource && !item.isOriginLoaded)
                  setTimeout(() => {
                    animateTo({ duration: 300, curve: Curve.EaseOut }, () => {
                      this.previewOpacity = 1
                      this.previewScale = 1.0
                    })
                  }, 0)
                }
              })
            }
          })
        }
        .columnsTemplate('1fr 1fr 1fr')
        .width('100%')
        .backgroundColor(0xFAEEE0)
        .layoutWeight(1)
        .cachedCount(5)
      }.height('100%').width('100%').backgroundColor(0x3d3d3d)

      if (this.showPreview && this.selectedItem !== null) {
        Stack() {
          // Swiper 预览
          Swiper(this.swiperController) {
            LazyForEach(this.photoList, (item: PhotoItem, index: number) => {
              // 懒加载 + 预加载：只渲染当前、前两张、后两张
              if (Math.abs(index - this.currentIndex) <= 2) {
                Stack() {
                  Rect().width('100%').height('100%').fill(0x3d3d3d) // 每页自己的底图颜色
                  PhotoView({ model: this.createOriginalModel(item) })
                    .width('100%').height('100%')
                }
              } else {
                Blank().width('100%').height('100%')
              }
            })
          }
          .width('100%')
          .height('100%')
          .index(this.currentIndex)
          .loop(false)
          .indicator(false)
          .onChange((index: number) => {
            this.currentIndex = index
            this.selectedItem = this.photoList.getData(index)
            const current = this.photoList.getData(index)
            this.showOriginButton = !!(current.thumbSource && current.originSource && !current.isOriginLoaded)
          })

          // 查看原图按钮
          if (this.showOriginButton) {
            if (this.photoList.getData(this.currentIndex).thumbSource
              && this.photoList.getData(this.currentIndex).originSource
              && !this.photoList.getData(this.currentIndex).isOriginLoaded) {
              Row() {
                Button("查看原图")
                  .onClick(() => {
                    const item = this.photoList.getData(this.currentIndex)
                    const updated: PhotoItem = {
                      id: item.id,
                      thumbSource: item.thumbSource,
                      originSource: item.originSource,
                      isLocal: item.isLocal,
                      isOriginLoaded: true
                    }
                    // 用 delete + add 强制重建，避免 UI 不刷新
                    this.photoList.deleteData(this.currentIndex)
                    this.photoList.addData(this.currentIndex, [updated])
                    this.showOriginButton = false
                  })
                  .backgroundColor(Color.Gray)
                  .fontColor(Color.White)
                  .margin({ bottom: 20 })
              }
              .justifyContent(FlexAlign.Center)
              .position({ y: '90%' })
              .width('100%')
            }
          }
          Row() {
            Image($r('app.media.back'))
              .width(24)
              .height(24)
              .margin({ right: 4 })
            Text('返回')
              .fontSize(18)
              .fontColor(Color.Black)
          }
          .onClick(() => {
            animateTo({ duration: 300, curve: Curve.EaseIn }, () => {
              this.previewOpacity = 0
              this.previewScale = 0.8
            })
            setTimeout(() => {
              this.showPreview = false
              this.selectedItem = null
            }, 300)
          })
          .position({ x: 16, y: 16 })
          .align(Alignment.Start)
          .zIndex(99)
        }
        .zIndex(10)
        .width('100%')
        .height('100%')
        .opacity(this.previewOpacity)
        .scale({ x: this.previewScale, y: this.previewScale })
      }
    }
    .width('100%')
    .height('100%')
  }

  // 缩略图模型（禁用缩放）
  createThumbnailModel(item: PhotoItem): PhotoViewModel {
    let model = new PhotoViewModel()
    let src = item.thumbSource || item.originSource
    if (item.isLocal) {
      model.setImageResource(src as Resource)
    } else {
      model.setImageURI(src as string)
    }
    model.setImageError($r('app.media.fail'))
    model.setImageFit('Cover')
    model.setZoom(false)
    return model
  }

  // 原图模型（可缩放）
  createOriginalModel(item: PhotoItem): PhotoViewModel {
    let model = new PhotoViewModel()
    let src: string | Resource
    if (item.thumbSource && item.originSource) {
      // 两者都有 → 根据 isOriginLoaded 决定
      src = item.isOriginLoaded ? item.originSource : item.thumbSource
    } else {
      // 只有一个 → 用唯一的那个
      src = item.originSource || item.thumbSource
    }
    if (item.isLocal) {
      model.setImageResource(src as Resource)
    } else {
      model.setImageURI(src as string)
    }
    model.setImageError($r('app.media.fail'))
    model.setImageFit('Contain')
    model.setZoom(true)
    return model
  }
}

@ComponentV2
export struct ClickablePhotoView {
  @Param @Require item: PhotoItem
  @Param @Require onItemClick: () => void

  build() {
    Stack() {
      PhotoView({ model: this.createThumbnailModel(this.item) })
        .width('100%')
        .height(200)

      Column()
        .width('100%')
        .height(200)
        .backgroundColor(Color.Transparent)
        .onClick(() => this.onItemClick())
    }
  }

  createThumbnailModel(item: PhotoItem): PhotoViewModel {
    let model = new PhotoViewModel()
    let src = item.thumbSource || item.originSource
    if (item.isLocal) {
      model.setImageResource(src as Resource)
    } else {
      model.setImageURI(src as string)
    }
    model.setImageError($r('app.media.fail'))
    model.setImageFit('Fill')
    model.setZoom(false)
    return model
  }
}