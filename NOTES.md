# MochiTree · 本地浏览说明

来源仓库：<https://github.com/xjsbx8/mochi-tree>（作者 xjsbx8，MIT License）
下载时间：2026-12-05

## 怎么打开

- **双击 `打开 MochiTree.command`**：会自动起一个本地网页服务并打开浏览器（默认 <http://127.0.0.1:8787/>，端口被占用会自动顺延）。
- 或者在终端里执行：`cd ~/Desktop/mochi-tree && python3 -m http.server 8787`，再访问 <http://127.0.0.1:8787/>。
- 也可以直接双击 `index.html`，但用本地服务更稳（摄像头手势控制要求 localhost / HTTPS 环境）。

## 目录

| 路径 | 说明 |
| --- | --- |
| `index.html` | 唯一页面，three.js 单文件 3D 装置 |
| `index.upstream.html` | 上游原版备份（CDN 版，未改动） |
| `vendor/` | 从 CDN 下载并本地化的 three.js r128、canvas-confetti 1.9.3 |
| `docs/cover.jpg` | 仓库自带封面图 |
| `README.md` / `LICENSE` | 上游文档与 MIT 许可证 |

## 相对上游做的改动

1. `index.html` 第 7、8 行两个 `<script src>` 由 CDN 改为本地 `vendor/` 文件，保证**不需要外网也能正常渲染**。
2. 新增 `打开 MochiTree.command` 一键启动脚本。
3. 新增本说明文件。

其余代码、样式、资源与上游完全一致，可用 diff 对比 `index.upstream.html` 核对。

## 仍然需要联网的部分

- 手势控制（MediaPipe Hands，`hands.js` 及其模型文件）仍从 CDN 加载，属于可选功能；开启前需要摄像头权限。不用手势时页面完全不依赖网络。

## 操作提示（纯图标界面）

- 鼠标拖动旋转视角、滚轮缩放。
- 射线拾取可以直接戳麻薯青蛙的肚子、按住拎起拖拽。
- 左侧色板换配色，右侧拉杆挤出补货，支持多米诺人浪与派对模式。
- 键盘/按钮可切换 5 种空间布局与三种镜头，以及截图导出。
