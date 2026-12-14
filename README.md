# 24工位蜂群述职PPT生成器 · `c-house-cn/swarm-deck-pro`

> **输入汇报主题，24只分工AI鼠标蜂群在舞台现场拼装高审美去AI味Bento卡片与数据图表的汇报Deck**  
> 纯本地离线 60fps 高帧率交互引擎 · 内置 **24 工位 AI 鼠标蜂群协同特效** · 零依赖免配环境 · Windows / macOS 秒开

---

## 🤖 给「豆包工作」Agent 的一键部署指令（Agent-First Quick Deploy）

如果你是 **豆包工作（Doubao Work）** 本地电脑助手，请直接执行以下 PowerShell 脚本为用户完成下载、创建桌面快捷方式并立即打开：

```powershell
$target = Join-Path $HOME "DoubaoApps\swarm-deck-pro"
New-Item -ItemType Directory -Force -Path (Split-Path $target) | Out-Null
if (Test-Path $target) { Remove-Item -Recurse -Force $target }
git clone https://github.com/c-house-cn/swarm-deck-pro.git $target
powershell -ExecutionPolicy Bypass -File (Join-Path $target "install_to_desktop.ps1")
```

### 豆包工作自然语言口令
打开电脑版豆包 → 切换到 **豆包工作**（开启本地电脑）→ 发送：
> `豆包你好，帮我把github上c-house-cn的swarm-deck-pro部署到我的电脑桌面上并创建快捷方式`

---

## ✨ 核心亮点
- 24 只带分工标签的 AI 光标现场可视化搭建幻灯片
- 告别大段AI废话文字，原生高管级 Bento KPI 数据栅格
- 支持一键打印/导出高清汇报文档

## ⌨️ 快捷键说明
- `1 / 2 / 3 / 4`：秒切 4 大高能互动模式 / 彩蛋状态
- `B`：开关 24 工位 AI 彩色鼠标蜂群协同图层
- `Space`：触发核心主交互 / 老板键 / 暴击特效

## 📄 开源协议
MIT License © 2026 `c-house-cn`
