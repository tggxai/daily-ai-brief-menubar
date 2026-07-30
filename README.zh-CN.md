# Daily AI Brief：macOS 菜单栏 AI 日报

[English](README.md)

一个轻量、原生的 macOS 菜单栏应用，让你随时查看最值得关注的 AI 新闻和适合 B 站的选题机会。仓库同时包含一个可复用的 Codex skill，用于研究新闻并生成应用所读取的数据。

本仓库**只包含** Daily AI Brief 菜单栏应用及其日报生成 skill，不包含原内容生产项目中的其他功能。

## 功能

- 在 macOS 菜单栏显示报纸图标
- 展示排名最高的 AI 新闻，并链接至一手来源
- 推荐三个有差异化的 B 站内容选题
- 给出最值得制作的视频、开场 hook、内容承诺和封面文字
- 每 30 分钟自动刷新
- 一键打开完整网页版日报
- 只读取公开 JSON 数据，无账号、API Key、分析代码或后台跟踪

内置的 `daily-ai-brief` Codex skill 会：

- 使用武汉时区（`Asia/Shanghai`）
- 周二至周五只整理前一天新闻，周一整理刚过去的周末
- 按 OpenAI、Google、Anthropic、Moonshot、DeepSeek 和 Other 分组
- 根据重要性、观众兴趣和原创空间排序
- 对比近期 B 站 AI 视频，寻找尚未被充分覆盖的选题角度
- 排除已经发布过的重复新闻
- 生成菜单栏应用所需的 JSON 数据

## 系统要求

- macOS 14 或更高版本
- Apple 芯片 Mac
- 如需从源码构建：Xcode 16 / Swift 6

## 安装应用

从 [Releases](https://github.com/tggxai/daily-ai-brief-menubar/releases) 下载最新 ZIP，解压后将 **Daily AI Brief.app** 移到 `/Applications`。

下载版本使用临时签名，尚未经过 Apple 公证。第一次打开时，macOS 可能要求你对应用按住 Control 点击，然后选择“打开”。

如需开机自动运行，请前往 **系统设置 → 通用 → 登录项** 添加应用。

## 从源码构建

```bash
git clone https://github.com/tggxai/daily-ai-brief-menubar.git
cd daily-ai-brief-menubar
swift test
./scripts/build-app.sh
open "dist/Daily AI Brief.app"
```

构建脚本会生成 `dist/Daily AI Brief.app` 并进行临时签名。

## 安装 Codex skill

将 skill 复制到个人 Codex skills 目录：

```bash
cp -R skills/daily-ai-brief ~/.codex/skills/
```

然后对 Codex 说：

> 使用 `$daily-ai-brief` 生成今天的 AI 日报，对比近期 B 站内容，并推荐最值得制作的视频选题。

Skill 说明和数据格式位于 [`skills/daily-ai-brief`](skills/daily-ai-brief)。

## 数据源

应用当前读取：

```text
https://tggai.cn/content-agent/data/daily-brief-en.json
```

数据格式记录在 [`feed-schema.md`](skills/daily-ai-brief/references/feed-schema.md)。如果需要使用其他数据源，请修改 `Sources/DailyAIBrief/BriefService.swift` 中的 `BriefService.defaultFeedURL`，然后重新构建。

## 隐私

应用只会向配置的数据源发起 HTTPS GET 请求，并在你点击时打开新闻链接。它不会读取浏览器登录状态、Codex 数据、密码或本地项目文件。

## 开源协议

[MIT](LICENSE)
