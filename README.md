# Content Repurpose & Cross-Post · CrossPost

Content repurpose & cross-post: turn one draft into Xiaohongshu (RedNote), WeChat, WeChat Channels, Zhihu, Toutiao and Douyin video script versions; check numbers, names, quotes, title limits and hashtags locally with no auto-posting.

![CrossPost Overview](https://www.zhiyuanv.com/gifs/demo-crosspost-en.gif)

## Features

- Extract a deterministic fact checklist (numbers, prices, dates, direct quotes, product terms, and URLs) from `.md`, `.txt`, `.docx`, or pasted text before rewriting
- Adapt one source draft into platform-native versions for **Xiaohongshu (RedNote)**, **WeChat Official Account**, **Zhihu**, **Toutiao**, **Douyin spoken scripts (15s / 30s / 60s)**, and **WeChat Channels**
- Hard-check grapheme character counts (`Intl.Segmenter`), hashtag caps, link policies, cross-channel bigram overlap, and fact preservation—rejecting omitted or hallucinated numbers with exact reasons
- Run an honest basic banned-word pre-check (`Advertising Law` absolute superlatives & off-platform traffic lures) and attach AI-content disclosure reminders (`人工智能生成合成内容标识办法`) without homophone evasion
- Export one verified `.md` or `.txt` file per platform plus `crosspost-report.json` locally; zero social account logins, zero scraping, and zero auto-posting

# 一稿多发与公众号转小红书 · CrossPost

一稿多发与公众号转小红书：支持长文转小红书、多平台改写与一鱼多吃，把母稿做文案改写为小红书文案、公众号、知乎、头条、视频号和抖音口播稿，核对数字品名引语，硬校验标题字数与话题数，附违禁词初查；存本机不代发。

![CrossPost 中文多平台改写演示](https://www.zhiyuanv.com/gifs/demo-crosspost-zh.gif)

## Install

```bash
dsh plugin --profile web add dsh-multi-platform-content-repurpose-crosspost
```

### Claude Code, Codex and Cursor

```bash
npx -y multi-platform-content-repurpose-crosspost-mcp@latest install
```

### VS Code, Cursor, Windsurf and TRAE Extension

Install **`Content Repurpose & Cross-Post · CrossPost`** (`inkmap.crosspost-vscode`) from **VS Code Marketplace** or **Open VSX**, or download `crosspost-0.1.0.vsix` from GitHub Releases, then click **CrossPost** in the bottom status bar to open the local studio.

## 能做什么

- **改写前先锁母稿事实（`cp_prepare`）**：读取 `.md`、`.txt`、`.docx` 或粘贴文本，自动抽取数字、百分比、价格、日期、直引原话、指定保留的品牌/型号词与外链（`F1..Fn`）。任何多平台改写漏掉必留数字、或者凭空编造母稿没有的新数字与新价格，都会在校验时被直接退回。
- **8 种平台与口播档位原生改写规则**：
  - **小红书（`xhs`）**：标题 `1–20` 字（建议 `≤18` 字防两行截断），正文 `80–1,000` 字，话题 `#话题` `≤10` 个，封面大字 `≤15` 字，严禁出现 `http(s)://` 外链。
  - **微信公众号（`wechat`）**：标题 `1–64` 字（建议 `≤26` 字），摘要 `≤120` 字，正文 `300–20,000` 字，外链自动提示整理为文末“参考资料”。
  - **知乎（`zhihu`）**：标题 `1–50` 字，正文 `300–20,000` 字，话题 `≤5` 个，结论先行与小标题论证结构。
  - **今日头条（`toutiao`）**：标题 `1–30` 字（建议 `18–28` 字），正文 `200–20,000` 字，话题 `≤3` 个。
  - **抖音口播稿（`douyin_15` / `douyin_30` / `douyin_60`）**：按 `4 字/秒` 语速硬卡口播字数区间（`40–75` / `95–145` / `200–275` 字），强制检查前 3 秒开场钩子 `hook`（`≤22` 字），拦截口播无法朗读的 URL 与 Markdown 链接/表格。
  - **微信视频号（`channels`）**：标题 `≤36` 字，描述 `30–1,000` 字，校验前 `55` 字折叠线内是否给出核心结论，禁放外链。
- **拒绝多平台无脑复制粘贴**：计算各版本之间的双字组（bigram）重合度，两篇改写雷同度过高即发出预警，确保每个平台都有真正适配语态的独立稿件。
- **诚实合规初查与确定性一键修复**：内置广告法绝对化极限词（如“国家级”“最高级”“全网第一”“100%有效”）与站外引流敏感词（如“加我微信”“VX同号”）初查，明确拒绝谐音字、拼音、拆字等违规绕审手段；对标题超长、话题超数、违规外链、超长封面字等格式问题提供面板一键确定性修复。
- **本机独立文件导出与回读核验（`cp_export`）**：按 `<母稿名>-<平台>.md/.txt` 导出到本机文件夹，并写入 `crosspost-report.json` 核对报告，写出后逐文件回读校验字节完整性，永不覆盖原母稿。

## 隐私与安全边界

- **纯本机处理、零平台账号风险**：CrossPost **不索要任何社交平台账号密码或 Cookie、不接浏览器自动化代发、不抓取第三方平台网页**，彻底杜绝因自动化脚本触发小红书/公众号/抖音风控封号的风险。
- **自带模型、零文档服务器**：事实抽取、字素计数、话题与事实锁核对全部在本机 Node.js 进程内完成。面板内点“一键生成”时直接复用宿主（如 DeepSeek Harness）当前选定的模型。
- **匿名计数统计**：本机服务仅向 `zhiyuanv.com` 请求账号登录、开通与许可证校验，并上报不含任何母稿正文、标题或文件名的匿名功能调用计数；Claude 官方纯声明技能包零网络请求、零统计上报。

## 在哪里用

| 宿主 | 用法 |
| --- | --- |
| DeepSeek Harness | 原生插件包 `dsh-multi-platform-content-repurpose-crosspost`：注入模型技能与 4 个原生工具（`cp_list_platforms`、`cp_prepare`、`cp_submit_versions`、`cp_export`），右侧栏窄屏审校面板支持一键示例、宿主模型并行生成、一键修复与导出，以及 `/crosspost` 指令 |
| Claude Code、Codex、Cursor | 运行 `npx -y multi-platform-content-repurpose-crosspost-mcp@latest install` 登记本机 MCP 服务，在对话中直接说“用 CrossPost 把 `文章.md` 改写成小红书、公众号和 30 秒抖音口播稿并导出” |
| VS Code / Windsurf / TRAE | 安装 `inkmap.crosspost-vscode` 扩展，点击底部状态栏 `CrossPost` 打开本机审校面板 |
| 命令行与本机页面 | 见下方 Example 示例命令 |

## Example

Open the product page for live screenshots, specifications, and the current version: https://zhiyuanv.com/crosspost.html

```bash
crosspost prepare ./article.md --channels xhs,wechat,douyin_30 --keep "CrossPost" --json
crosspost submit --job <jobId> --versions ./versions.json --json
crosspost export --job <jobId> --out ./crosspost-out --format md --json
crosspost serve --workspace .
```

### Standard MCP Configuration

```json
{
  "mcpServers": {
    "crosspost": {
      "command": "npx",
      "args": ["-y", "multi-platform-content-repurpose-crosspost-mcp@latest", "mcp"]
    }
  }
}
```

## 价格

内置双语交互示例与平台规格查询（`cp_list_platforms`）永久免费；免登录可免费处理 **5 篇**自己的母稿（同一篇母稿反复修改、校验与导出不重复扣次数）。

开通 **CrossPost Pro** 后不限篇数：国内 **¥39.9 / 年**（微信支付一次付清一年有效，到期不自动扣费）；海外 **$19.9 / 年**（银行卡按年订阅，可随时取消）。价格与权益说明以 https://zhiyuanv.com/crosspost.html 为准。

## 局限说明

- 改写文笔取决于你当前使用的宿主大模型；CrossPost 负责硬卡字数、话题上限、外链规则与结构化事实（数字、价格、日期、引语、专名）不走样，但无法替代人工对语气与事实背景的最终通读审校。
- 内置违禁词初查仅覆盖常见通用高危极限词与引流词，不构成法律合规承诺，亦不替代各平台后台发稿前的最新机器审核；请勿要求工具做谐音防屏蔽替换。
- 发稿前请按《人工智能生成合成内容标识办法》及各平台创作者规范主动勾选“AI 辅助生成”或商业合作报备标签。

<!-- related-plugins:start (generated by scripts/sync-related-plugins.mjs; edit scripts/related-plugins.json instead) -->
## More plugins from Zhiyuan Vision · 同作者的其他插件

Free and paid DeepSeek Harness / VS Code / Cursor / Claude Code plugins from the same team. If this one helps, a ⭐ on its repository helps others find it. 同一团队的其他插件，觉得有用欢迎到仓库点个 ⭐。

- **[AI Notes & To-Do for Focus · NoteHandoff](https://github.com/gifts1912/ai-notes-memo-todo-agent-task-manager-notehandoff)** — AI笔记·待办·任务交接 · NoteHandoff
- **[Markdown Mindmap · Inkmap](https://github.com/gifts1912/markdown-mindmap-inkmap)** — Markdown 思维导图 · Inkmap
- **[AI Humanizer & Chinese Rewrite · PlainTone](https://github.com/gifts1912/ai-humanizer-chinese-rewrite-plaintone)** — 去AI味改写与文章润色 · PlainTone
- **[AI Slop UI Linter & WCAG Contrast · DomCraft](https://github.com/gifts1912/frontend-ui-design-linter-domcraft)** — 前端去AI味与UI规范检查 · DomCraft
- **[Git Diff Review & Split Commit · ClaimDiff](https://github.com/gifts1912/ClaimDiff)** — AI代码审查与Git拆分提交 · ClaimDiff
- **[AI Chat History & Session Handoff · WarmPass](https://github.com/gifts1912/ai-chat-history-resume-session-handoff-claude-code-codex-cursor-warmpass)** — AI 对话历史续聊与会话迁移 · WarmPass

<details>
<summary>All 64 plugins · 全部 64 个插件</summary>

- **[i18n Missing Keys & Locale Sync · GlotGrid](https://github.com/gifts1912/GlotGrid)** — 国际化漏翻检查与硬编码扫描 · GlotGrid
- **[Visual Regression & E2E Testing · ProofStage](https://github.com/gifts1912/ProofStage)** — 视觉回归测试与截图对比 · ProofStage
- **[Visual Data Pipeline & DAG Workflow · WireDag](https://github.com/gifts1912/WireDag)** — 可视化工作流与数据管道增量重跑 · WireDag
- **[Token Cost Estimate & Budget Limit · TokenLid](https://github.com/gifts1912/token-cost-budget-limit-tokenlid)** — Token费用预估与预算止损 · TokenLid
- **[Undo Delete & File Snapshot · UndoVault](https://github.com/gifts1912/undo-delete-file-snapshot-undovault)** — AI误删恢复与文件快照回滚 · UndoVault
- **[Secret Scan & SBOM License Check · ShipShield](https://github.com/gifts1912/ShipShield)** — 密钥泄露检查与代码安全扫描 · ShipShield
- **[Codebase Graph & Blast Radius · ArchLens](https://github.com/gifts1912/codebase-architecture-code-graph-dependency-impact-analysis-archlens)** — 代码依赖图与改动影响分析 · ArchLens
- **[ER Diagram & SQL Migration Risk · SchemaDock](https://github.com/gifts1912/SchemaDock)** — 数据库ER图与SQL迁移风险检查 · SchemaDock
- **[Citation & Reference Checker · CiteProof](https://github.com/gifts1912/citation-reference-checker-citeproof)** — 参考文献核查与虚假引用检查 · CiteProof
- **[Duplicate Invoice & Expense Report · InvoSift](https://github.com/gifts1912/invoice-duplicate-expense-report-invosift)** — 电子发票查重与报销表 · InvoSift
- **[Thesis Defense PPT & Slides · DefenseDeck](https://github.com/gifts1912/thesis-defense-ppt-defensedeck)** — 论文答辩PPT与开题报告PPT · DefenseDeck
- **[Research Paper & PDF Translator · PaperLucid](https://github.com/gifts1912/pdf-translator-research-paper-translation-bilingual-paperlucid)** — 英文论文翻译与PDF文献翻译 · PaperLucid
- **[Journal Figure & Three-Line Table · PaperPlot](https://github.com/gifts1912/scientific-figure-three-line-table-paperplot)** — 论文作图与三线表 · PaperPlot
- **[Thesis Format & Word Template · ThesisFit](https://github.com/gifts1912/thesis-format-word-template-thesisfit)** — 毕业论文排版与论文格式调整 · ThesisFit
- **[Resume Optimizer & JD Match · CVTailor](https://github.com/gifts1912/resume-optimizer-jd-match-cvtailor)** — 简历优化与JD岗位匹配 · CVTailor
- **[Payslip Generator & Payroll Split · PaySlice](https://github.com/gifts1912/payslip-payroll-split-payslice)** — 工资条拆分与工资表加密 · PaySlice
- **[Exam Paper Maker & Quiz Builder · ExamPress](https://github.com/gifts1912/exam-paper-quiz-builder-exampress)** — 试卷排版与题库组卷 · ExamPress
- **[Official Document Format & Gongwen · RedMast](https://github.com/gifts1912/gongwen-official-document-format-redmast)** — 公文排版与公文格式检查 · RedMast
- **[Tender Compliance & Bid Checker · BidMatch](https://github.com/gifts1912/tender-bid-checker-bidmatch)** — 标书检查与投标文件响应核对 · BidMatch
- **[Grade Analysis & Student Comments · GradeNote](https://github.com/gifts1912/grade-analysis-student-comments-gradenote)** — 成绩分析与学生评语生成 · GradeNote
- **[Shenlun Essay Grading & Feedback · ScoreLens](https://github.com/gifts1912/shenlun-essay-grading-scorelens)** — 申论批改与采分点分析 · ScoreLens
- **[WeChat Markdown & Article Format · WeLayout](https://github.com/gifts1912/wechat-markdown-article-format-welayout)** — 公众号排版与Markdown转公众号 · WeLayout
- **[Banned Words & Ad Compliance · PostGuard](https://github.com/gifts1912/banned-words-ad-compliance-postguard)** — 违禁词检测与广告法极限词 · PostGuard
- **[Writing Style & Content Analytics · PenPrint](https://github.com/gifts1912/writing-style-content-analytics-penprint)** — 写作风格学习与账号复盘 · PenPrint
- **[Sponsored Script & Brief Checker · BriefCheck](https://github.com/gifts1912/sponsored-script-brief-checker-briefcheck)** — 商单脚本检查与Brief核对 · BriefCheck
- **[Video to Notes & Lecture Notes · LectureTrace](https://github.com/gifts1912/video-to-notes-lecture-notes-course-summary-lecturetrace)** — 网课笔记与视频转讲义 · LectureTrace
- **[PDF, Word, Excel & PPT Viewer · DocPeek](https://github.com/gifts1912/pdf-word-excel-ppt-docx-wps-office-document-viewer-preview-docpeek)** — Office文档预览与PDF预览 · DocPeek
- **[Image Viewer & GIF Player · PixPeek](https://github.com/gifts1912/image-photo-viewer-gif-player-psd-raw-pixpeek)** — 图片查看器与动图播放 · PixPeek
- **[Video Player & Audio Player · PlayPeek](https://github.com/gifts1912/video-audio-music-media-player-preview-playpeek)** — 视频播放器与音乐播放器 · PlayPeek
- **[Excel Data Cleaning & Pivot · SheetForge](https://github.com/gifts1912/SheetForge)** — Excel表格数据清洗与数据透视表 · SheetForge
- **[API Contract Drift & OpenAPI Mock · PactPulse](https://github.com/gifts1912/PactPulse)** — 接口调试与前后端联调 · PactPulse
- **[AI Refactor & Regression Guard · KeepFix](https://github.com/gifts1912/code-refactoring-regression-guardrail-git-bug-fix-keepfix)** — AI代码重构防回归与Bug修复保护 · KeepFix
- **[Software Copyright & Source Code · CopyReg](https://github.com/gifts1912/software-copyright-ruanzhu-copyreg)** — 软著申请材料与软著源代码整理 · CopyReg
- **[Figma to Code & Design QA · MockMend](https://github.com/gifts1912/figma-to-code-design-qa-mockmend)** — 设计稿还原度检查与Figma转代码 · MockMend
- **[PDF Binder & Bookmarks · DossierKit](https://github.com/gifts1912/pdf-binder-bookmarks-dossierkit)** — 职称评审材料组卷与PDF合并 · DossierKit
- **[Grant Proposal & Checklist · GrantProof](https://github.com/gifts1912/grant-proposal-review-grantproof)** — 基金申请书检查与形式审查 · GrantProof
- **[Research Flowchart & PPTX · ResearchMap](https://github.com/gifts1912/research-flowchart-pptx-researchmap)** — 科研技术路线图与可编辑PPT · ResearchMap
- **[Manuscript Data & Excel Check · DataProof](https://github.com/gifts1912/manuscript-data-check-dataproof)** — 论文数据核对与表文一致性检查 · DataProof
- **[Grant Budget & Justification · GrantBudget](https://github.com/gifts1912/grant-budget-calculator-grantbudget)** — 科研经费预算与预算说明 · GrantBudget
- **[Grant Number & Funding Check · GrantTrack](https://github.com/gifts1912/grant-number-funding-check-granttrack)** — 基金号核对与科研成果核验 · GrantTrack
- **[Statistics Check & P-value Review · StatProof](https://github.com/gifts1912/p-value-statistics-check-statproof)** — 论文统计复核与p值复算 · StatProof
- **[Scheduled Task Monitor · RunWatch](https://github.com/gifts1912/runwatch)** — 定时任务巡检 · RunWatch
- **[Word Mail Merge · BatchDoc](https://github.com/gifts1912/batchdoc)** — Word 批量套打 · BatchDoc
- **[Disk Space Monitor · DiskRadar](https://github.com/gifts1912/diskradar)** — 磁盘空间监控 · DiskRadar
- **[Assignment Submission Tracker · CollectCheck](https://github.com/gifts1912/collectcheck)** — 作业收交统计 · CollectCheck
- **[Manuscript Revision Review · RevisionCheck](https://github.com/gifts1912/revisioncheck)** — 论文返修核查 · RevisionCheck
- **[MCP Configuration Audit · ToolScope](https://github.com/gifts1912/toolscope)** — MCP 工具配置诊断 · ToolScope
- **[Agent Approval Inbox · ActionInbox](https://github.com/gifts1912/actioninbox)** — 智能体审批收件箱 · ActionInbox
- **[Demo Video Maker & Screen Recorder · DemoRedo](https://github.com/gifts1912/product-demo-video-maker-screen-recorder-demoredo)** — 产品演示视频制作与自动录屏 · DemoRedo
- **[Citation Impact Report · CiteFolio](https://github.com/gifts1912/citation-impact-report-citefolio)** — 论文查引与引用报告 · 引证簿 CiteFolio
- **[Next Prompt & Tab Completion · PromptWake](https://github.com/gifts1912/next-prompt-prediction-tab-completion-promptwake)** — 提示词预测与Tab补全 · PromptWake
- **[Lab Reports & Word Templates · LabReport](https://github.com/gifts1912/labreport)** — 实验报告整理与Word模板回填 · LabReport
- **[Equation Numbers & References · FormulaCheck](https://github.com/gifts1912/formulacheck)** — 公式编号与交叉引用检查 · FormulaCheck
- **[Thesis Consistency & Abstracts · ThesisSync](https://github.com/gifts1912/thesissync)** — 论文一致性检查与中英文摘要核对 · ThesisSync
- **[Mermaid to PPT & SVG · FigureBridge](https://github.com/gifts1912/figurebridge)** — Mermaid转PPT与流程图 · FigureBridge
- **[Project Defense & Code Map · ProjectDefense](https://github.com/gifts1912/projectdefense)** — 毕业设计答辩与源码核对 · ProjectDefense
- **[Reviewer Replies & Revisions · TutorReply](https://github.com/gifts1912/tutorreply)** — 盲审意见回复与论文修改说明 · TutorReply
- **[Research Code Packaging · ReproPack](https://github.com/gifts1912/repropack)** — 数学建模提交与科研代码打包 · ReproPack

</details>
<!-- related-plugins:end -->
