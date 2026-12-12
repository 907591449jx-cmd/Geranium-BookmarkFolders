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
