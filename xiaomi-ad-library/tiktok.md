# TikTok 部分：现状和补采方法

## 这次为什么没采到

2026-12-14 用云端浏览器（未登录）试了三个入口，都拿不到数据：

| 入口 | 结果 |
|---|---|
| TikTok 创意中心 Top Ads（关键词 xiaomi） | 未登录只能看美国区，显示 "No search results found" |
| TikTok 商业内容库 library.tiktok.com | 一搜索就弹出人机验证。按规则不能代过验证，所以停在这里 |
| TikTok 账号主页 | 未登录时视频列表显示 "Something went wrong"。另外 `@xiaomi` 和 `@xiaomiglobal` 都**不是**官方账号，`@xiaomiglobal` 是冒用名字的手机批发商 |

## 在你电脑上补采（大约 15 分钟）

1. 用你自己的账号登录 TikTok 创意中心：<https://ads.tiktok.com/business/creativecenter/inspiration/topads/pc/en>
2. Top Ads 里设置：Industry 选 Tech & Electronics，Region 选你要投放的国家，时间选最近 30 或 180 天，关键词填 `xiaomi`，也可以填 `redmi`、`robot vacuum`、`smart band`。
3. 打开每条广告的详情页，记下：链接、地区、时长、CTR 或点赞等级、开头 3 秒、卖点、CTA。按 [facebook_ads.csv](facebook_ads.csv) 的字段填进新文件 `tiktok_ads.csv`，编号用 TT001 起。
4. 商业内容库 <https://library.tiktok.com/ads> 只收录欧洲区广告。在你自己的浏览器里过了人机验证后，搜 `Xiaomi`，就能看到小米各国分公司在欧洲投的广告。
5. 官方账号要先在小米官网的社交媒体页面核对账号名，再去 TikTok 看，避免被假账号误导。

也可以把创意中心里的链接或截图发给我，我来整理拆解，补进这个库。
