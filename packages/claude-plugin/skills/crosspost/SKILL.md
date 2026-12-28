---
name: crosspost
description: "Repurpose and cross-post one source draft into Xiaohongshu (RedNote), WeChat Official Account, Zhihu, Toutiao, Douyin spoken scripts (15/30/60s) and WeChat Channels (一稿多发、公众号转小红书、多平台改写、口播稿改编、一鱼多吃): lock numbers, prices, dates, quotes and brand terms before rewriting, check title/body lengths, hashtags and banned words, and produce clean per-platform versions without auto-posting."
---

# Content Repurpose & Cross-Post · CrossPost

Use this skill whenever the user wants to adapt an article, note, product review, or spoken draft into multiple platform-native versions (一稿多发、公众号转小红书、多平台改写、长文拆小红书/口播稿) without losing factual accuracy or violating platform limits.

## 3-Step Fact-Locked Repurposing Workflow

1. **Extract Fact Checklist & Target Specs First**:
   - When CrossPost tools (`cp_prepare`) are available in the session, call `cp_prepare` on the source file or text first; otherwise extract an explicit numbered Fact Checklist (`F1..Fn`) covering every number, percentage, price, date, direct quote, product/brand term, and reference URL before writing a single word.
   - Confirm target platforms (`xhs`, `wechat`, `zhihu`, `toutiao`, `douyin_15`, `douyin_30`, `douyin_60`, `channels`).

2. **Write Genuinely Differentiated Platform Versions & Verify**:
   - Never copy-paste identical paragraphs across platforms; rewrite structure and rhythm for each platform:
     - **Xiaohongshu (`xhs`)**: Title 1–20 graphemes (target <= 18), body 80–1,000 graphemes, <= 10 hashtags (`#话题`), short 2–3 line paragraphs, zero external `http(s)://` links, optional cover text <= 15 chars.
     - **WeChat Official Account (`wechat`)**: Title 1–64 chars (target <= 26), body 300–20,000 chars, <= 3 hashtags, optional digest <= 120 chars, external links moved to a clean `参考资料` section at the end.
     - **Zhihu (`zhihu`)**: Title 1–50 chars, body 300–20,000 chars, <= 5 topics, conclusion-first analytical structure with clear H2 sections and evidence.
     - **Toutiao (`toutiao`)**: Title 1–30 chars (target 18–28), body 200–20,000 chars, <= 3 hashtags, direct factual opening without exaggerated clickbait.
     - **Douyin Spoken Scripts (`douyin_15` / `douyin_30` / `douyin_60`)**: Title/caption <= 55 chars, <= 5 hashtags, opening 3-second `hook` <= 22 chars, spoken-rhythm short sentences (`4 chars/sec`: 40–75 / 95–145 / 200–275 chars), zero URLs or Markdown tables/links.
     - **WeChat Channels (`channels`)**: Title <= 36 chars, body 30–1,000 chars with the core takeaway inside the first 55 chars (before the fold), <= 5 hashtags, zero external URLs.
   - **Fact Lock**: Every `mustKeep` number, price, date, quote, and brand/model term from Step 1 must survive accurately, and no unverified new numbers or prices may be invented.
   - **Honest Compliance Pre-Check**: Screen out absolute advertising superlatives (`国家级`、`最高级`、`全网第一`、`100%有效`) and off-platform traffic lure phrases (`加我微信`、`VX同号`). Never use homophones, pinyin, split characters, or symbols to evade moderation—remove or soften claims honestly.
   - When `cp_submit_versions` is available in the session, call it to run deterministic grapheme, fact-lock, similarity, and compliance checks, and fix any flagged item until `allOk` is `true`.

3. **Deliver Clean Outputs & Disclosure Reminder**:
   - When `cp_export` is available and the user wants local files, export one file per platform plus the verification report to the requested folder; otherwise present each verified version clearly with its character count, hashtag count, and fact-check summary.
   - Remind the user to check platform AI-generated content labels (`人工智能生成合成内容标识办法`) and commercial/sponsored content disclosures before manual publishing. Never log into accounts or auto-post.
