# Light Cake · 光之蛋糕

用光织出来的生日蛋糕 —— 三层光织圆盘、三支摇曳的烛火、漫天飞雪与彩色流星，全部在浏览器里实时渲染（Three.js + 后处理 Bloom）。也可以一键换成带贴图的 3D 模型蛋糕。纯静态前端，没有后端、没有账号、没有 API Key，下载解压就能在本地跑起来，也能一键把镜头录成 MP4、导出 PNG。

![光织蛋糕](docs/preview-01.png)
![照片蛋糕](docs/preview-02.png)
![3D 模型蛋糕](docs/preview-04.png)
![青绿极光](docs/preview-03.png)
![蛋糕菜单（中文）](docs/preview-05.png)
![运镜菜单（中文）](docs/preview-06.png)

## 特性

- **三层光织圆盘**：不是写实的奶油蛋糕，每层由连续细光丝 + 沿线奔流的脉冲 + 高密度短光针（侧面）+ 短光段织面（顶面）组成
- **三支蜡烛**：水滴形火焰、底部白热顶端橙红、烛光呼吸闪烁，配顶部飘散光尘与地面光晕
- **9 套配色**：赤 / 橙 / 金 / 绿 / 青 / 蓝 / 紫 / 冰蓝 / 青绿极光。选「自动」按 7 色每 5.5 秒轮播，手动点某一套就固定不动
- **三种蛋糕主体**：光织蛋糕、照片蛋糕、真实 3D 模型蛋糕，一键切换。照片蛋糕会把你上传的图自动抠白、取主体、做成有厚度的立体薄盒；3D 蛋糕直接加载带贴图的 GLB 模型，配主光/补光/暖背光和落地阴影
- **12 种录制模式**：360° 旋转、电影巡游、低机位上升、摇臂横移、坠落螺旋、俯冲下降、慢推近、快速甩镜、螺旋攀升+停顿、烛光特写、音乐卡点、全彩轮播。录完自动下载，优先真 MP4
- **音乐卡点**：上传一段音乐，本地解码分析节拍，按乐句自动切运镜；「卡点」录制会连音轨一起录进 MP4
- **漫天飞雪 3400 粒**、**彩色流星每 2~3.3 秒一颗**（自动配色时，来一颗就把整颗蛋糕切到流星那个颜色）
- **PNG 导出**、全屏、一键隐藏界面（录干净画面用）
- 拖拽旋转、滚轮缩放、闲置自动缓慢自转

## 快速开始

**macOS**：双击 `start.command`，浏览器会自动打开 `http://localhost:8766/`。

**Windows**：双击 `start.bat`。

**Linux / 任意系统（有 Python 3）**：

```bash
cd light-cake
python3 -m http.server 8766
# 然后访问 http://localhost:8766/
```

> ⚠️ **不要直接双击 `index.html`**。页面用 `importmap` 加载本地的 `three.module.js`，`file://` 协议下浏览器会拦住这类模块请求，只会得到一片黑屏。必须通过 `http://` 打开。

## 工具栏

| 按钮 | 作用 |
| --- | --- |
| 蛋糕图标 | 切换蛋糕主体：**光织蛋糕 / 照片蛋糕 / 3D 蛋糕 / 上传蛋糕图 / 清除照片** |
| 配色圆点 | 9 套配色，最左「自动」为 7 色轮播 |
| **视频** | 12 种运镜录制，选中即开始，结束自动下载到浏览器下载目录 |
| **音乐** | 上传音乐文件做卡点分析（纯本地，不上传服务器） |
| **卡点** | 需要先上传音乐；带音轨的卡点录制 |
| **导出** | 导出当前画面 PNG（2× 分辨率视窗） |
| 左上两枚图标 | 全屏 / 隐藏界面 |

## 照片蛋糕

点蛋糕菜单里的 **上传蛋糕图…**，选一张白底产品图（蛋糕、甜品、礼物盒都行），程序会自动抠掉白底、取主体轮廓，做成一只有厚度与柔和光晕的立体薄盒，托在原光织底座上。

想直接看效果，用仓库自带的红丝绒示例图：

```
http://localhost:8766/?cake=photo
```

也可以用 `/@` 参数指定任意图片路径或 URL：

```
http://localhost:8766/?cakephoto=photos/cake-redvelvet.jpg
```

示例图仅作版式演示，正式使用请换成自己的图片。

## 3D 模型蛋糕

点蛋糕菜单里的 **3D 蛋糕**，会加载 `models/strawberry-cake.glb` —— 一块带贴图的红丝绒草莓切块。程序按包围盒自动归一尺寸（水平直径不超过 4.3、高度不超过 2.3），让底部正好落在地面，再配一盏主光、一盏冷调补光、一盏会呼吸的暖背光，以及一圈接触阴影，避免模型浮在光晕上。

```
http://localhost:8766/?cake=model
```

想换成自己的模型，把任意 `.glb` / `.gltf` 丢进 `models/`，改 `index.html` 里的 `MODEL_URL` 就行；也可以用 `?model=<路径>` 参数临时切换，不用改代码。加载器用的是 Three.js r160 官方 `GLTFLoader`，放在 `loaders/` 与 `utils/` 中，常规几何、PBR 贴图、KHR 量化与 WebP 贴图都可直接用。

## URL 参数

| 参数 | 作用 |
| --- | --- |
| `?theme=gold` | 直接指定配色（`red` / `orange` / `gold` / `green` / `cyan` / `blue` / `purple` / `ice` / `aurora`） |
| `?cake=photo` | 启动即进入照片蛋糕，用内置红丝绒示例图 |
| `?cake=model` | 启动即加载 `models/` 里的 3D 模型蛋糕 |
| `?model=<路径或URL>` | 临时指定任意 GLB/GLTF 模型，按模型模式启动，不用改代码 |
| `?cakephoto=<路径或URL>` | 启动即加载指定图片做照片蛋糕 |
| `?cam=rotate&camp=0.3` | 把某个运镜定格在指定进度（0~1），方便取单帧构图 |
| `?recplan=20&all=1` | 录制时按配色计划轮播 20 秒，`all` 为全 9 色 |
| `?metdemo` | 流星常驻演示 |
| `?beatdemo` | 用本地合成的 60BPM 节拍自测卡点（不出声） |

## 目录结构

```
light-cake/
├── index.html          # 全部场景、配色、运镜、录制、卡点逻辑
├── three.module.js     # Three.js r160 本地副本
├── postprocessing.js   # postprocessing 本地副本（Bloom）
├── models/             # 3D 蛋糕模型（strawberry-cake.glb）
├── loaders/            # GLTFLoader（Three.js r160）
├── utils/              # GLTFLoader 依赖的 BufferGeometryUtils
├── fonts/              # 可选：霞鹜文楷 LXGW WenKai（自行下载放入）
├── photos/             # 照片蛋糕示例图
├── docs/               # README 用截图
├── start.command       # macOS 一键启动
├── start.bat           # Windows 一键启动
├── start.sh            # Linux / 通用
├── LICENSE
└── README.md
```

## 想改点什么

全部在 `index.html` 里，搜索这些关键字即可：

- 配色：`const THEMES` / `const ORDER`（自动轮播的 7 色）/ `AUTO_INTERVAL`（轮播间隔，默认 5.5 秒）
- 蛋糕层高与半径：`const LAYERS`，`r` 半径、`h` 高度、`y` 起始高度
- 运镜：`const CAMS`，`keys` 数组每行是 `[进度, 方位角, 俯仰角, 距离, 高度偏移, 视场角]`，照着改就是新镜头
- 雪量：`snow()` 里的 `const N = 3400`
- 流星节奏：搜索 `nextMeteorAt`，`2.0 + rand*1.3`
- 蜡烛位置与高度：`const CR = 0.84 * S`
- 3D 模型：`const MODEL_URL` 换模型路径；`fitModel` 里 `4.3` / `2.3` 控制最大水平直径与高度；`modelYaw` 调朝向
- 录制封装：`makeRecorder` / `attachRecorder`（优先 `video/mp4;codecs=avc1.640028`，不支持时回退 webm）

## 已知限制

- 视频录制依赖 `canvas.captureStream` + `MediaRecorder`，**建议用最新版 Chrome / Edge**。Safari 对 MP4 编码支持不完整，可能落到 webm。
- 站点必须是 `http://` 或 `https://`，`file://` 下模块加载失败。
- 照片蛋糕的抠白对白底、背景干净的图效果最好；复杂背景会抠不干净。
- 界面字体使用霞鹜文楷（LXGW WenKai），仓库不附带字体文件（两个 woff2 约 14 MB）。想启用就从 [lxgw/LxgwWenKai](https://github.com/lxgw/LxgwWenKai) 下载 `LXGWWenKai-Regular.woff2`、`LXGWWenKai-Bold.woff2` 放进 `fonts/`；不放也能正常显示，会回退到苹方等系统字体。
- 3D 蛋糕模型已用 `gltf-transform` 做过减面（258k → 5.7 万顶点）、几何 int16 量化和贴图压缩（1024px WebP），约 1.9 MB，首次加载基本无感；换成自己的模型时注意体积，建议先做同样处理。
- 音乐只在本机解码分析，不上传任何服务器；浏览器不给播放时仍能卡点录制，但录出的音轨取决于浏览器策略。
- 移动端能看能动，但录制与上传体验以桌面浏览器为准。

## 许可

代码以 **MIT** 许可发布，见 [LICENSE](LICENSE)。你可以自由使用、修改、商用、二次分发，保留版权声明即可。

第三方依赖：

- [Three.js](https://github.com/mrdoob/three.js) r160 — MIT
- [postprocessing](https://github.com/pmndrs/postprocessing) — Zlib

3D 蛋糕模型（`models/strawberry-cake.glb`）由 Tripo AI 生成，随仓库附带仅作演示，可自行替换。

蛋糕造型、光丝/短光针/烛火/雪/流星/运镜/录制的具体实现为本项目原创。

## 致谢

Three.js 社区，以及所有把蛋糕做成光的人。
