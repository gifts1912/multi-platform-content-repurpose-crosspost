# Changelog

## 0.1.6 — 2026-12-30

改进推荐反馈统计，区分卡片展示位置与实际可见时长，并遵循推荐偏好设置。

Improve recommendation feedback measurement, including which suggestions were visible and for how long. Respect the selected recommendation preference.

## 0.1.5 — 2026-12-30

按当前工作场景推荐相关工具，支持服务端更新推荐内容。菜单卡片实际可见后才记录曝光，独立于任务提示的展示频率。

Improve related tool suggestions with workflow context and remotely managed recommendations. Keep menu impressions separate from task prompts.

## 0.1.4 (2026-12-30)

- Show the product catalog once in the paid account panel. Keep the product website available before purchase and refresh the offer when the purchase dialog opens.

## [0.1.3] - 2026-12-29

- Improved bilingual search metadata, Inkmap-style interactive walkthrough GIFs, and DeepSeek Harness discovery indexing.

## 0.1.2 (2026-12-29)

- Fix clipboard feedback in embedded editor panels and count successful CLI operations separately from demos.

## 0.1.1 (2026-12-28)

- Fixed WeChat Pay QR codes getting cut off in short sidebars. A checkout view is counted only after the code loads and is visible.

## 0.1.0 (2026-12-28)

- Initial release of **Content Repurpose & Cross-Post · CrossPost** (`一稿多发与公众号转小红书 · CrossPost`).
- Deterministic fact checklist extraction (`numbers`, `prices`, `dates`, `quotes`, `terms`, `urls`) from `.md`, `.txt`, `.docx`, or pasted text before multi-platform rewriting.
- Platform-specific hard validation for **Xiaohongshu (RedNote)**, **WeChat Official Account**, **Zhihu**, **Toutiao**, **Douyin spoken scripts (15s / 30s / 60s)**, and **WeChat Channels** (`Intl.Segmenter` grapheme counting, hashtag caps, external URL rules, cross-channel bigram overlap check, basic banned-word pre-check, and AI-disclosure reminders).
- Narrow-screen local studio (`crosspost serve` / DeepSeek Harness right sidebar / VS Code panel) with bilingual one-click demo, deterministic auto-fixes, and verified local `.md` / `.txt` + `crosspost-report.json` export.
- Native packages for DeepSeek Harness (`dsh-multi-platform-content-repurpose-crosspost`), MCP (`multi-platform-content-repurpose-crosspost-mcp`), VS Code / Open VSX (`inkmap.crosspost-vscode`), Claude, Cursor, Codex, WorkBuddy, Qoder, and RED Skill.
