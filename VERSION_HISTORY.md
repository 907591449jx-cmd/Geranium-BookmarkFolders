# Geranium 精简版 版本记录

## 版本规则
- 起始版本：**v1.0.0**。
- 每次修改后递增版本号：小改动用 `v1.0.1`、`v1.0.2`…；较大功能变动用 `v1.1.0`。
- 每次发布必须保存：① 当时的完整源码快照；② 编译出的 `.tipa` 安装包；③ 本记录中的条目。
- 归档目录：`releases/vX.Y.Z/`，里面放 `Geranium-vX.Y.Z-source.zip` 和 `Geranium-vX.Y.Z.tipa`。**上一版本永久保留，不覆盖。**
- 包内 `Info.plist`：`CFBundleShortVersionString` 与版本一致，`CFBundleVersion`（build）每次递增。
- 仓库同时打 Git tag `vX.Y.Z`，方便回溯源码。

---

## v1.0.0（2026-12-12）

**基准**：用户微信发来的精简版 IPA（二进制含 `MapScreen` / `BookmarksScreen`，无 Cleaner / Daemon），对应 GitHub `Wtrwx/Geranium` 当前 `main` 分支源码。原包版本 1.0.0。

**本次改动**：
1. 收藏按地区/文件夹分组：新增/编辑收藏时多一个“地区/文件夹（可选）”输入框；列表按地区分区显示，未填写的显示“未分类”；编辑可修改地区。
2. 收藏列表改为单行紧凑显示，去掉备注和经纬度副标题，一屏可显示更多条。

**归档文件**：
- `releases/v1.0.0/Geranium-v1.0.0.tipa`（2.2 MB）
- `releases/v1.0.0/Geranium-v1.0.0-source.zip`

**构建信息**：仓库 commit `fc717d3`，GitHub Actions run `48949371914`（macos-latest，构建成功）。

---

## v1.0.1（2026-12-12）

**修复**：点击收藏无法启动模拟。
1. 收藏卡片恢复整行可点（`.contentShape(Rectangle())`），避免点击落在空白处无响应。
2. 点击收藏改为**无条件启动模拟**（`autoStartOverride: true`），不再受“点击收藏自动开始模拟”设置开关影响。

**归档文件**：
- `releases/v1.0.1/Geranium-v1.0.1.tipa`（2.2 MB，版本 1.0.1 build 2）
- `releases/v1.0.1/Geranium-v1.0.1-source.zip`

**构建信息**：仓库 commit `b2c390d`，GitHub Actions run `48950143207`（构建成功）。

---

## v1.0.2（2026-12-12）

**改动**（按用户要求，定位核心源码 `LocSimManager` / `LocationSpoofingEngine` / `CoordTransform` / `LocSimPrivateHeaders` 全程未改）：
1. 恢复多选编辑（EditButton）与分组内拖拽排序，顺序持久化。
2. 修复“默认地图缩放”不生效：每次居中都采用设置里的默认缩放值。
3. 收藏整行可点击触发模拟。
4. 设置页新增“收藏备份”：导出/导入 JSON，导入按原顺序完整恢复（含地区分组）。
5. 收藏行按截图紧凑显示：显示名称+备注、不显示坐标；标题“收藏”缩小并与“编辑”同一行；正在使用的行右侧显示“正在使用”文字+符号。
6. 开始/停止模拟时地图自动居中到定位点，停止后仍保留定位点标记，不再出现“点消失、不知道定位在哪”。

**归档文件**：
- `releases/v1.0.2/Geranium-v1.0.2.tipa`（2.2 MB，版本 1.0.2 build 3）
- `releases/v1.0.2/Geranium-v1.0.2-source.zip`

**构建信息**：GitHub Actions run `48952516711`（第一次 `48952251870` 因 `URL` 不支持 `.sheet(item:)` 编译失败，已修复）。

---

## v1.0.3（2026-12-12）

**改动**（定位核心源码全程未改）：
1. 收藏页左上角新增“多选”按钮，点击后每行左侧出现选择圆圈，整行可点选，支持全选/取消全选、批量删除（带确认）。与右上角编辑/拖拽排序互不冲突（多选时隐藏编辑和 +）。
2. 收紧“未分类”等分区标题上方空白：标题改为脚注样式、缩小最小头部高度。
3. 默认地图缩放范围从 200...2000 米改为 10...2000 米（步进 10）；修正度数换算为 `米 / 111000`，使 10 米能真正放大到近距离，开始模拟后按设置缩放显示。

**归档文件**：
- `releases/v1.0.3/Geranium-v1.0.3.tipa` 2.2 MB，版本 1.0.3 build 4
- `releases/v1.0.3/Geranium-v1.0.3-source.zip`

**构建信息**：GitHub Actions run `48954210438`（构建成功）。

---

## v1.0.4（2026-12-12）

**改动**（定位核心源码全程未改）：
1. 地图页新增“回到定位位置”悬浮按钮（+ 按钮上方，定位图标），点击后地图立即居中到正在模拟的定位点；未模拟时居中到最后选择的点。

**归档文件**：
- `releases/v1.0.4/Geranium-v1.0.4.tipa` 2.2 MB，版本 1.0.4 build 5
- `releases/v1.0.4/Geranium-v1.0.4-source.zip`

**构建信息**：GitHub Actions run `48954780454`（构建成功）。

---

## v1.0.5（2026-12-12）

**问题**：从收藏模拟时，“已选择”标记被覆盖成书签坐标；停止模拟时又被改成模拟坐标。导致用户手选的点丢失，定位按钮只是在同一个点打转、看似无效。

**修复**（定位核心源码全程未改）：
1. `selectedLocation` 现在只表示用户手动在地图选的点，模拟过程不再覆盖它（从收藏模拟只居中+启动，不改“已选择”）。
2. 新增 `lastSpoofedPoint` 记录最近一次模拟的坐标。
3. 定位图标悬浮按钮优先回到：正在模拟点 → 最近定位点 → 已选择点。
4. 停止模拟后地图居中到“最近定位点”，不再篡改“已选择”。
5. 地图标注区分三种：绿色“正在模拟”、橙色“最近定位”、蓝色“已选择”。

**归档文件**：
- `releases/v1.0.5/Geranium-v1.0.5.tipa` 2.3 MB，版本 1.0.5 build 6
- `releases/v1.0.5/Geranium-v1.0.5-source.zip`

**构建信息**：GitHub Actions run `48956052988`（构建成功）。

---

## v1.0.6（2026-12-12）

**改动**（定位核心源码全程未改）：
1. 修复点击“多选”时下方列表乱跳：底部工具栏由占空间的 `safeAreaInset` 改为覆盖式 `.overlay`，并去掉切换动画。
2. “未分类”分组不再显示标题区域（无地区收藏直接成组显示，不占一行空白）。

**归档文件**：
- `releases/v1.0.6/Geranium-v1.0.6.tipa` 2.3 MB，版本 1.0.6 build 7
- `releases/v1.0.6/Geranium-v1.0.6-source.zip`

**构建信息**：GitHub Actions run `48956736830`（构建成功）。

---

## v1.0.7（2026-12-12）

**改动**（定位核心源码全程未改）：
1. 定位图标悬浮按钮改为：点击后回到**设备真实位置**（CLLocationManager 当前坐标），并按设置里的默认缩放比例显示地图。不再回到模拟点或“最近定位”。
2. 若尚未获取到真实位置，会提示确认定位权限。

**归档文件**：
- `releases/v1.0.7/Geranium-v1.0.7.tipa` 2.2 MB，版本 1.0.7 build 8
- `releases/v1.0.7/Geranium-v1.0.7-source.zip`

**构建信息**：GitHub Actions run `48957617293`（构建成功）。

---

## v1.0.8（2026-12-12）

**改动**（定位核心源码全程未改）：
1. 点击收藏地址后，地图面板显示收藏的名字和坐标，不再显示“当前预览”。新增 `previewPoint` 专门记录面板显示内容，不干扰“已选择”标记。
2. 修复悬浮按钮回真实位置偏移大：CLLocationManager 返回 WGS-84，地图（中国区）用 GCJ-02，居中前先经 `CoordTransform.wgs84ToGcj02` 转换。

**归档文件**：
- `releases/v1.0.8/Geranium-v1.0.8.tipa` 2.3 MB，版本 1.0.8 build 9
- `releases/v1.0.8/Geranium-v1.0.8-source.zip`

**构建信息**：GitHub Actions run `48959300014`（构建成功）。

---

## v1.0.9（2026-12-12）

**问题**：从收藏模拟 → 停止 → 再点开始，模拟位置发生变化（期间未选点）。原因：停止后 `pendingManualPoint` 逻辑未区分，第二次开始误用旧的手动选点。

**修复**（定位核心源码全程未改）：
1. 新增 `pendingManualPoint` 记录“尚未模拟的新选点”。
2. 从收藏模拟时直接记入 `lastSpoofedPoint` 并清空待选点；停止模拟不清 `lastSpoofedPoint`。
3. 再次点“开始模拟”时优先用待选点，否则沿用 `lastSpoofedPoint`，保证位置不变；只有用户在地图/搜索里新选点才会改变。

**归档文件**：
- `releases/v1.0.9/Geranium-v1.0.9.tipa` 2.3 MB，版本 1.0.9 build 10
- `releases/v1.0.9/Geranium-v1.0.9-source.zip`

**构建信息**：GitHub Actions run `48959834736`（构建成功）。

---

## v1.0.10（2026-12-12）

**问题**：部分手机上点“停止模拟”没反应（`stopLocSim` 的 clear+flush 时序不稳定，系统定位没真正停掉）。

**修复**（定位核心源码全程未改）：在 ViewModel 层 `stopSpoofing()` 停止后，延迟 0.25s / 0.8s 补调用停止作为兜底；用 `stopGeneration` 代次 + session 状态检查，避免延迟补停误停掉用户重新开始的新模拟。

**归档文件**：
- `releases/v1.0.10/Geranium-v1.0.10.tipa` 2.3 MB，版本 1.0.10 build 11
- `releases/v1.0.10/Geranium-v1.0.10-source.zip`

**构建信息**：GitHub Actions run `48961335261`（构建成功）。

---

## v1.0.11（2026-12-12）

**问题**：导出收藏时第一次点会出现 tmp 文件夹，再点一次才出 json；文件名不符合要求。

**修复**（定位核心源码全程未改）：
1. 分享方式从“临时目录文件 URL”改为 `UIActivityItemSource` 直接提供 Data + 文件名，分享面板不再暴露 tmp 文件夹，一次点击即可保存 json。
2. 导出文件名改为 `定位记录_YYMMDD.json`，例如 `定位记录_261212.json`。

**归档文件**：
- `releases/v1.0.11/Geranium-v1.0.11.tipa` 2.3 MB，版本 1.0.11 build 12
- `releases/v1.0.11/Geranium-v1.0.11-source.zip`

**构建信息**：GitHub Actions run `48962072792`（构建成功；首次 `48961821953` 因 `UIActivityItemSource` 需 class 类型编译失败，改为 NSObject 子类修复）。

---

## v1.0.12（2026-12-12）

**问题**：点停止模拟后，其他 App 仍显示假位置很久（用户判断系统定位恢复慢）。

**说明**：iOS 不允许强制其他 App 立刻刷新其已缓存的位置，也无法让系统瞬间重获 GPS；本版只强化“我方彻底停止模拟”这部分。

**修复**（定位核心源码全程未改）：
1. 停止后补停时间点加密为 0.1/0.3/0.6/1.0/1.5/2.5 秒共 6 次，覆盖慢响应机型与系统恢复窗口。
2. 每次补停直接调用 `stopLocationSimulation` + `clearSimulatedLocations` + `flush`，确保 locationd 不再下发假位置；代次标记防止误停新模拟。

**归档文件**：
- `releases/v1.0.12/Geranium-v1.0.12.tipa` 2.3 MB，版本 1.0.12 build 13
- `releases/v1.0.12/Geranium-v1.0.12-source.zip`

**构建信息**：GitHub Actions run `48963555178`（构建成功）。

---

## v1.0.13（2026-12-12）

**问题定位**：用户指出修改前（原始精简版）点停止模拟是“立马消失”的，怀疑是我叠加的补停逻辑导致假位置残留。核对确认：核心 `stopLocSim` / `engine.stopSpoofing` 全程未改；基线 `fc717d3` 的 `stopSpoofing` 只有一次干净的 `engine.stopSpoofing()`。v1.0.10/v1.0.12 叠加上去的多次 `stopLocationSimulation`+`clear`+`flush` 反而可能干扰 locationd 正常停止流程。

**修复**：将 `stopSpoofing` 回退到原始基线——单次 `engine.stopSpoofing()`，移除全部延迟补停、`stopGeneration` 代次、`scheduleStopRetry`。仅保留停止后的地图居中（只影响显示，不影响停止行为）。init 内订阅经比对与基线一致。

**归档文件**：
- `releases/v1.0.13/Geranium-v1.0.13.tipa` 2.3 MB，版本 1.0.13 build 14
- `releases/v1.0.13/Geranium-v1.0.13-source.zip`

**构建信息**：GitHub Actions run `48964554141`（构建成功）。

---

## v1.0.14（2026-12-12）

**线索**：用户发现停止模拟后假位置残留，但“重新进入 App 后很快恢复真实位置”。

**分析**：重新进入 App 会新建 `LocationModel`/`CLLocationManager` 并首次 `startUpdatingLocation()`，这一动作让 locationd 重新下发真实位置；而停止模拟时没有触发。

**修复**（定位核心源码全程未改）：在 `stopSpoofing()` 停止后，新建一个 `CLLocationManager` 调用 `requestAlwaysAuthorization()` + `startUpdatingLocation()` 复现“重新进入”效果，3 秒后停止并释放。停止本身仍是原始单次 `engine.stopSpoofing()`，无补停。

**归档文件**：
- `releases/v1.0.14/Geranium-v1.0.14.tipa` 2.3 MB，版本 1.0.14 build 15
- `releases/v1.0.14/Geranium-v1.0.14-source.zip`

**构建信息**：GitHub Actions run `48965443519`（构建成功）。

---

## v1.1.0（2026-12-12）—— 简洁版重建

**背景**：用户在 v1.0.x 上问题越改越多（尤其停止模拟后假位置残留），要求“用初始简洁版源码，只改缩放和收藏页 + 加导入导出，其他和初始版不变”。

**做法**：从基线 commit `fc717d3`（对应最初简洁版）完整恢复源码，仅精确移植 3 项：
1. **缩放**：设置 slider 10~2000 米（步进 10）；度数换算 `米/111000`；`centerMap` 用设置缩放值。
2. **收藏页**：当前样式——整行点击、名称+备注（无坐标）、正在使用文字+图标、inline 标题、多选（左上角）、分组内拖拽排序、未分类不显示标题。
3. **导入导出**：设置页导出为 `定位记录_YYMMDD.json`（Data 分享，无 tmp 文件夹），导入按原顺序恢复（含地区分组）。

**保持初始基线不变**：定位核心（LocSimManager/CoordTransform/LocationSpoofingEngine/LocSimPrivateHeaders）、地图页（MapScreen/MapCanvasView）、停止/开始模拟逻辑——全部与 `fc717d3` 逐字节一致。因此没有悬浮定位按钮、没有延迟补停、没有最近定位/已选择标记等后续改动。点击收藏模拟强制开启（v1.0.1 的修复保留，属收藏页行为）。

**归档文件**：
- `releases/v1.1.0/Geranium-v1.1.0.tipa` 2.2 MB，版本 1.1.0 build 1
- `releases/v1.1.0/Geranium-v1.1.0-source.zip`

**构建信息**：GitHub Actions run `48966518703`（构建成功）。

---

## v1.1.1（2026-12-12）

**问题**：地图上“已选择”和“正在模拟”两个点显示在相隔几百米的两处；用户困惑“正在模拟”是什么，且真实位置蓝点在模拟时看不到。

**原因**：引擎存的 `activePoint` 是 WGS-84（下发给手机用），但地图是 GCJ-02，直接画标注就产生偏移；“已选择”画的是原始 GCJ-02，两者本是同一位置。模拟时系统会把用户位置蓝点替换成模拟位置，这是 iOS 系统行为，无法在模拟期间显示真实位置。

**修复**（定位核心源码全程未改，与基线逐字节一致）：`activeLocation` 返回前先用 `CoordTransform.wgs84ToGcj02` 转回地图坐标，使“正在模拟”与“已选择”重合为一个点。仅此一处显示层改动。

**归档文件**：
- `releases/v1.1.1/Geranium-v1.1.1.tipa` 2.2 MB，版本 1.1.1 build 2
- `releases/v1.1.1/Geranium-v1.1.1-source.zip`

**构建信息**：GitHub Actions run `48967807039`（构建成功）。

---

## v1.1.2（2026-12-12）

**问题**：用户希望模拟时地图上能看到一个类似系统定位的蓝色圆点，直观体现“定位模拟成功”；当前只有图钉标记，视觉上像没成功。

**说明**：iOS 在模拟期间会把系统用户位置圆点替换成模拟位置，App 无法在模拟时显示真实物理位置的圆点（系统级限制）。因此改为强化 App 自己的“正在模拟”标记样式。

**修复**（定位核心源码全程未改，与基线逐字节一致）：`MapCanvasView.viewFor` 中把“正在模拟”标注从绿色图钉改为**蓝色定位圆点**（蓝色实心圆 + 白色描边 + 半透明蓝色光晕外圈，用 `UIGraphicsImageRenderer` 生成）；并调整标注添加顺序使圆点位于“已选择”图钉上层。圆点位置沿用 v1.1.1 的坐标修正（与所选点重合）。

**归档文件**：
- `releases/v1.1.2/Geranium-v1.1.2.tipa` 2.2 MB，版本 1.1.2 build 3
- `releases/v1.1.2/Geranium-v1.1.2-source.zip`

**构建信息**：GitHub Actions run `48969061505`（构建成功；首次 `48968796932` 因 `centerOffset` 类型应为 CGPoint 编译失败，已修复）。

---

## v1.1.3（2026-12-13）—— 新增回真实位置悬浮按钮

**需求**（用户要求纯新增、不影响既有功能）：地图页加一个悬浮按钮，点击把地图视野快速切回设备真实位置；未选点/已选点未模拟时都回真实位置（保留选点、不开始模拟），模拟中不触发，停止后可回真实位置。

**图案**：用户从 4 个方案中选 D「双环定位」——空心圆环 + 中心实心圆 + 半透明光晕，风格与模拟圆点一致。

**实现**（纯新增，定位核心与既有逻辑均未改）：
1. `MapViewModel` 新增只读 `isSimulating` 和 `recenterToRealLocation()`：模拟中直接 return；否则取 `locationAuthorizer.currentLocation`，经 `CoordTransform.wgs84ToGcj02` 转地图坐标后 `centerMap`。不动 `selectedLocation`、不动开始/停止逻辑。
2. `MapScreen` 把 `FloatingAddButton` 改为 `FloatingControls`，在 + 号上方加定位悬浮球（D 图案）；模拟中图标变淡但点击无效（ViewModel 内 return，防误触）。

**归档文件**：
- `releases/v1.1.3/Geranium-v1.1.3.tipa` 2.3 MB，版本 1.1.3 build 4
- `releases/v1.1.3/Geranium-v1.1.3-source.zip`

**构建信息**：GitHub Actions run `49082668676`（构建成功）。

---

## v1.1.4（2026-12-13）—— 真实位置圆点常驻 + 回中修复

**问题**：停止模拟前后地图上没有真实位置圆点（系统蓝点 `showsUserLocation` 在该设备上从未正常显示），只有模拟时的蓝点；悬浮按钮因此回不到真实位置。

**方案**（用户选 C，铁律“先分析再改、用户确认”；定位核心与既有逻辑均未改）：
1. 不依赖系统蓝点，App 自绘真实位置圆点。`MapViewModel` 新增 `realLocationCoordinate`，在 `currentLocation` 订阅中同步（仅非模拟时更新，经 `wgs84ToGcj02` 转换），避免模拟时被污染。
2. `MapCanvasView` 非模拟时画“真实位置”圆点（复用蓝色定位圆点样式），模拟时不画（与“正在模拟”圆点互斥）。
3. `recenterToRealLocation()` 改为用 `realLocationCoordinate` 回中并触发一次定位刷新（`requestLocationPermission`）。

**归档文件**：
- `releases/v1.1.4/Geranium-v1.1.4.tipa` 2.3 MB，版本 1.1.4 build 5
- `releases/v1.1.4/Geranium-v1.1.4-source.zip`

**构建信息**：GitHub Actions run `49083861363`（构建成功）。

---

## v1.1.5（2026-12-16）—— 修复导出 0 字节

**问题**：导出得到的 json 文件为 0 字节，无数据。文件名正常（`定位记录_261216.json`）。

**原因**：导出用 `UIActivityItemSource` 返回纯 Data，iOS「存储到文件」活动只按 `filenameForActivityType` 建空文件，不写入 Data 内容。

**方案**（用户选 A；按铁律2先分析后经用户确认；定位核心未改）：改回分享真实文件 URL。导出时把 json 写入 `tmp/GeraniumExport/` 专用子目录（先清空旧文件），分享该文件 URL；分享面板关闭后删除。文件名与内容不变。

**归档文件**：
- `releases/v1.1.5/Geranium-v1.1.5.tipa` 2.3 MB，版本 1.1.5 build 6
- `releases/v1.1.5/Geranium-v1.1.5-source.zip`

**构建信息**：GitHub Actions run `49690708689`（构建成功）。

---

## v1.1.6（2026-12-16）—— 修复 v1.1.5 导出仍 0 字节

**问题**：v1.1.5 装最新版后导出仍是 `JSON.json` 0 字节。

**排查**：先核对二进制——v1.1.5 的 `Geranium.debug.dylib` 确含 `GeraniumExport`、无旧 `UIActivityItemSource` 代码，确认修复已进包（推翻“装了旧包”的猜测）。真正根因：`.sheet` 的 `onDismiss` 里 `removeItem` 删除源文件太早——iOS「存储到文件」是异步复制，面板 dismiss 时系统可能还在读文件，源文件被删导致存出 0 字节、文件名回退成默认“JSON”。

**修复**（定位核心未改）：删除 `onDismiss` 清理闭包。临时文件改由 `exportBookmarks()` 每次导出时清空 GeraniumExport 目录来回收，不再依赖 dismiss 时机。其余（文件 URL 分享、文件名、内容格式）不变。

**归档文件**：
- `releases/v1.1.6/Geranium-v1.1.6.tipa` 2.3 MB，版本 1.1.6 build 7
- `releases/v1.1.6/Geranium-v1.1.6-source.zip`

**构建信息**：GitHub Actions run `49692317452`（构建成功）。

---

## v1.1.7（2026-12-16）—— 修复导出显示 tmp 文件夹

**问题**：v1.1.6 导出时"存储到文件"面板显示的是 tmp 文件夹，不是 json 文件。

**原因**：导出文件写在 `tmp/GeraniumExport/`，iOS 对 tmp 目录下的分享文件，保存面板会展示成文件夹而非直接给出文件。

**修复**（定位核心未改）：把导出写入路径从 `temporaryDirectory` 改为 `documentDirectory/GeraniumExport/`（"文件"App 可见的真实文档区），分享该文件 URL。文件名、内容、清空回收逻辑不变；不做提前删除。

**归档文件**：
- `releases/v1.1.7/Geranium-v1.1.7.tipa` 2.3 MB，版本 1.1.7 build 8
- `releases/v1.1.7/Geranium-v1.1.7-source.zip`

**构建信息**：GitHub Actions run `49696579974`（构建成功）。

---

## v1.1.8（2026-12-16）—— 修复导出分享项状态时机

**问题**：v1.1.7 导出仍不对（显示文件夹/文件名错）。

**根因**：sheet 用 `isPresented` + 独立 `sharedFileURL` 状态，且有兜底 `?? Documents目录`。SwiftUI 状态更新与 sheet content 闭包捕获存在时机差，若渲染时 URL 仍为 nil，就分享成 Documents 目录（文件夹）。

**修复**（定位核心未改）：改用 `ExportFile: Identifiable` 结构 + `.sheet(item: $exportFile)`，呈现与 URL 原子绑定，去掉目录兜底；删除临时文件放到 `UIActivityViewController.completionWithItemsHandler`（分享完成后），不在 onDismiss。写入路径仍 Documents。文件名、内容格式不变。

**归档文件**：
- `releases/v1.1.8/Geranium-v1.1.8.tipa` 2.3 MB，版本 1.1.8 build 9
- `releases/v1.1.8/Geranium-v1.1.8-source.zip`

**构建信息**：GitHub Actions run `49698660447`（构建成功）。

---

## v1.1.9（2026-12-16）—— 修复收藏多选删除无响应

**问题**：收藏页多选后点底部"删除(N)"无响应。

**根因**：删除确认用 `.alert($showDeleteConfirm)`，而该视图同一层级已挂了导入 confirmationDialog + 导入结果 alert + 删除 alert 三个弹窗修饰符，在导航栈外层时互相冲突，删除弹窗被吞。多选是 v1.0.2 移植时新增（基线无多选），故此 bug 一直未暴露。经比对当前收藏页代码与用户标记"好用"的 v1.1.2 完全一致，确认非新建改动引入。

**修复**（用户选 A；定位核心未改）：去掉删除确认弹窗与 `showDeleteConfirm` 状态；底部"删除(N)"按钮直接执行 `deleteBookmarks(withIDs:)` + 清空选择 + 退出多选。保留 swipe 删除和导入那两个弹窗。

**归档文件**：
- `releases/v1.1.9/Geranium-v1.1.9.tipa` 2.3 MB，版本 1.1.9 build 10
- `releases/v1.1.9/Geranium-v1.1.9-source.zip`

**构建信息**：GitHub Actions run `49700984544`（构建成功）。
