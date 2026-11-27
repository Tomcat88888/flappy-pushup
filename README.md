# Flappy Push-Up · 俯卧撑挑战 💪🐦

纯前端零依赖复刻 Instagram 爆款 AR 滤镜 **Flappy Bord 2（《Flappy Bird Push-Up Challenge》）**：把手机立在地上打开前置摄像头，**角色与你的双眼保持在同一条水平线上**，做俯卧撑下压下降、撑起上升，穿越管道并吃樱桃拿高分！

- 🌐 **在线试玩（Cloudflare Pages）**：https://flappy-pushup.pages.dev

## 核心特性

- **1:1 复刻原版节奏与比例**：3D 圆柱管道（同屏可见 2 根、每 ~2.1s 一根）、高低大幅度交替空隙迫使完成标准俯卧撑、随机加分樱桃 🍒（`+3`）、每过 10 根管道触发 `+10` 奖励与半透明过渡换色关卡。
- **眼睛水平线精准对齐**：基于 MediaPipe `PoseLandmarker` 追踪双眼水平线，无多余面部/眼睛标注遮挡，支持切换「🐦 原版小鸟」或「🐝 小蜜蜂」。
- **🛡️ 多重防作弊检测**：
  - 手机立放倾角检测（`DeviceOrientationEvent`），拒绝 30° 仰拍平放；
  - 要求双肩与双肘清晰撑地入镜，拒绝手拿手机晃头；
  - 躯干透视 + 动态屈肘位移校验，拒绝直立或刚体蹲起蒙混。
- **🎭 6 种 AR 隐私面具**：无面具 / 🐱 萌猫 / 🐼 熊猫 / 🤖 赛博面罩 / 🕶️ 墨镜胡子 / 🎭 实时像素马赛克，直接绘制到画布并同步录进视频。
- **🎬 一键录像与转发**：支持开局自动录像与右上角手动录屏（含游戏音效），结束后支持预览、保存本地或通过系统分享面板一键转发到微信群/朋友圈。

## 本地运行

```bash
# 1. 可选：下载 MediaPipe 模型到本地（免代理、支持离线；不下载也会自动回退 CDN）
chmod +x scripts/download_models.sh
./scripts/download_models.sh

# 2. 启动本地静态服务（摄像头需要 localhost 或 HTTPS）
python3 -m http.server 8790
# 然后在浏览器打开 http://localhost:8790/
```

macOS 也可以直接双击 `启动游戏.command` 运行。

## 部署到 Cloudflare Pages

如需将本地离线模型一起部署到 Cloudflare Pages，先运行 `./scripts/download_models.sh`，再将 `index.html` 与 `vendor/` 打包上传至 Cloudflare Pages Direct Upload 即可。
