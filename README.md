# FB 商品视频广告工具包

专门用来做 Facebook 投放用的商品视频广告。这个仓库不放第三方代码，只放：精选工具清单、一键安装脚本、MCP 配置样例。电脑上线后，克隆本仓库运行安装脚本即可。

## 包含哪些工具

| 工具 | 干什么 | 费用 | 需要的账号/Key |
|---|---|---|---|
| [ffmpeg-skill](https://github.com/kajisho5/ffmpeg-skill) | 让 Claude 本地剪辑：裁 9:16 / 4:5 / 1:1、烧字幕、拼接、加 BGM | 免费 | 无 |
| [edge-tts](https://github.com/rany2/edge-tts) | 微软神经语音配音，顺便出 SRT 字幕 | 免费 | 无 |
| [vargHQ/skills](https://github.com/vargHQ/skills) | 85 个视频 skill：UGC 广告、商品图转视频、开箱、字幕样式 | 剪辑免费；AI 生成约 $1–6 / 15 秒 | AI 生成需 varg 账号或 `VARG_API_KEY` |
| [ClipForge](https://github.com/xixihhhh/clipforge) | 一张商品图 → 卖点、脚本、配音、字幕、成片；A/B 变体矩阵 | 可用免费素材 $0 出片；AI 镜头另计 | 需先用 Docker 跑起 ClipForge；写脚本用的 LLM key |
| [Facebook 广告资料库 MCP](https://github.com/proxy-intell/facebook-ads-library-mcp) | 查竞品在 FB/IG 投的广告，拆解爆款 | 每天 20 次免费 | 首次使用登录 useproxy.dev |
| [Meta Ads MCP（Pipeboard）](https://github.com/pipeboard-co/meta-ads-mcp) | 看广告数据、建广告、上传素材 | 有免费档 | 首次使用登录 Pipeboard 并授权 Facebook 广告账户 |

完整调研清单见 [工具清单.md](工具清单.md)。

## 安装

先准备好：Node.js 18+、Python 3、Claude Code。想用 ClipForge 还需要 Docker Desktop。

**macOS / Linux**
```bash
git clone https://github.com/kingchen777/video.git
cd video
bash install.sh
```

**Windows（PowerShell）**
```powershell
git clone https://github.com/kingchen777/video.git
cd video
powershell -ExecutionPolicy Bypass -File install.ps1
```

装完后：
1. 在 Claude Code 里输入 `/mcp`，分别登录 `fb-ads-library` 和 `meta-ads`。
2. 启动 ClipForge：`docker run -d -p 3000:3000 -v clipforge-data:/data ghcr.io/xixihhhh/clipforge`
3. 如果要用 ClipForge 的 AI 写脚本，设置 `CLIPFORGE_LLM_API_KEY` 后重新运行安装脚本。

Claude Desktop 用户可参考 [claude-desktop-mcp.example.json](claude-desktop-mcp.example.json)。

## 注意事项

- **Meta Ads MCP 能改动真实广告账户**（建广告、改预算）。Pipeboard 说新建的广告系列默认是暂停状态、每次写操作都会确认，但还是要看清楚再点确认。Pipeboard 自己也提到 Meta 有官方 MCP 连接器，只管 Meta 的话那个更稳妥。
- **ClipForge 的 `npx -y clipforge-mcp` 在 npm 上不存在**（2026-12-14 核对），所以脚本用的是作者 GitHub Release 里固定版本的包。
- ClipForge 默认面向抖音，导出时记得选 FB 常用尺寸：信息流 4:5 或 1:1，Reels/快拍 9:16。
- 这些都是第三方开源项目，本仓库只是安装入口，更新以各项目为准。部分仓库星标数偏高，仅作参考。
