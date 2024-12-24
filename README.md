<div align="center">
<h1>photoView4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v0.0.1-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v0.58.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-NA-red" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

photoView4cj 是一个图片缩放浏览组件，图片支持缩放，平移，旋转

### 特性

1. 支持图片缩放，平移，旋转

### 源码目录

```shell
├─AppScope
├─doc        # API文档和使用手册存放目录                   
├─entry      # 示例代码文件夹    
├─hvigor  # 构建工具目录              
├─photoView    # photoView 库文件夹                   
│  └─src
│      └─main
│          ├─cangjie
│          │  └─src           # 框架代码目录
│          └─resources
├─README.md  # photoView4cj 介绍及使用说明
```

- `AppScope` 全局资源存放目录和应用全局信息配置目录
- `doc` API文档和使用手册存放目录
- `entry` 工程模块 - 编译生成一个HAP
- `entry src` APP代码目录
- `entry src main` APP项目目录
- `entry src main cangjie` 仓颉代码目录
- `entry src main resources` 资源文件目录
- `photoView` 工程模块 - 编译生成一个har包
- `photoView src` 模块代码目录
- `photoView src main` 模块项目目录
- `photoView src main cangjie` 仓颉代码目录
- `photoView src main resources` 资源文件目录
- `hvigor` 构建工具目录

### 接口说明

主要类和函数接口说明详见 [API](./doc/feature_api.md)

## 使用说明

### 编译构建

1. 通过module引入
   1. 克隆下载项目
   2. 将photoView模块拷贝到应用项目下
   3. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "photoView": "file:../photoView"
      ```json
      {
         "name": "entry",
         "version": "1.0.0",
         "description": "Please describe the basic information.",
         "main": "",
         "author": "",
         "license": "",
        "dependencies": {
            "photoView": "file:../photoView"
        }
      }
      ```
   4. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，在 [dependencies] 字段下添加 photoView = {path = "../../../../photoView/src/main/cangjie", version = "1.0.0"}
      ```toml
      [dependencies]
        [dependencies.photoView]
          path = "../../../../photoView/src/main/cangjie"
      ```
   5. 在项目中使用 import photoView.* 引用photoView项目
      ```cangjie
      import photoView.*
      ```
   6. 在测试项目时，若使用的是模拟器环境，请在 entry/build-profile.json5 文件的 "cangjieOptions": {} 添加 "abiFilters": ["x86_64"]，如果是真机环境，请将 ["x86_64"] 修改为 ["arm64-v8a"]

2. 把 photoView4cj 作为三方库依赖引入
    1. 目标工程把 photoView4cj 依赖库作为 git submodule 引入
    ```
    > cd $工程根目录
    > mkdir third-party
    > cd third-party
    > git submodule add "https://gitcode.com/Cangjie-TPC/photoView4cj.git"
    ```
    2. 修改自身应用 entry/src/main/cangjie 下的 cjpm.toml 文件，添加依赖
    ```toml
      [dependencies]
        [dependencies.photoView]
          path = "../../../../photoView/src/main/cangjie"
     ```
    3. 在项目中使用 photoView 组件
       ```cangjie
       import photoView.*
       ```

### 功能示例

```cangjie
@Entry
@Component
public class PicassoSample {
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
                Text("Picasso Sample")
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
            "https://contentcenter-drcn.dbankcdn.cn/pub_1/DevEcoSpace_1_900_9/56/v3/8MdhfSsCSMKj4sA6okUWrg/5uBx56tLTUO3RYQl-E5JiQ.jpg")
    }
}
```

<p align="left">
<img src="./doc/assets/picasso.jpg" width="30%" >
</p>

## 约束与限制

在下述版本验证通过：

    DevEco Studio 5.0.2 Developer Beta1(5.0.7.26)
    Cangjie Support Plugin 5.0.7.26.013

1. 目前不支持设置拖拽手势及滑动手势，其效果暂未支持。

## 开源协议

本项目基于 [Apache License 2.0](./LICENSE) ，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。