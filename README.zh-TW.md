# AI Council — Muse skill

[![License: MIT](https://img.shields.io/badge/license-MIT-green.svg)](LICENSE) ![No API keys](https://img.shields.io/badge/API%20keys-none-blue.svg) ![Muse skill](https://img.shields.io/badge/Muse-skill-purple.svg)

**不要只信一個 AI。先讓三個吵一架。**

AI Council 是給 [Muse](https://muse.ai) 的 skill，把困難決策變成結構化的三方討論：
三個獨立的聲音先各自提案、互相批判、修正、審核，最後給你一份報告，
裡面有結論、分歧程度，以及被保留下來的少數意見。

一個模型給你答案；一個議會給你答案背後的攻防。

## 為什麼

單一 AI 的回答會藏起自己的不確定性——不管對錯都講得很肯定，
你也看不到最強的反方論點。

AI Council 用流程解決，不靠提示詞技巧：

1. **獨立提案**：三個聲音盲答，互不干擾，不會被第一個想法帶著走。
2. **交叉批判**：各自攻擊另外兩份提案的錯誤假設、缺失證據、隱藏成本。
3. **修正**：看完批判後修正自己的立場，並說明改了什麼、拒絕改什麼。
4. **審核**：逐條檢查修正後的立場有沒有違反你的預算、期限、不可妥協條件。
5. **綜合報告**：建議、成立條件、風險、分歧程度，少數意見原文保留。

三方很快達成共識就提早結束並明說；意見分裂就把分裂點攤開給你看。

## 安裝

直接跟你的 Muse 說：

> 幫我安裝 https://github.com/MINNNNNNN9/muse-ai-council 的 ai_council skill

或手動複製：

```sh
git clone https://github.com/MINNNNNNN9/muse-ai-council
cd muse-ai-council && sh install.sh
```

## 使用

任何重要的決策都可以開議會：

- 「開議會：要不要把客服全面改成 AI？」
- 「Council mode, quick: Postgres or SQLite？」
- 「深度議會看這份合約，找出簽了會後悔的地方。」

模式：[`quick`](examples/quick-mode.md)（一輪批判）、`standard`（預設，批判＋修正＋審核）、
`deep`（2–3 輪＋最終逐條檢查），另有 [`premortem`](examples/premortem.md)（事前驗屍）、
[`redteam`](examples/redteam.md)（紅隊攻擊已定決策）、[`tiebreak`](examples/tiebreak.md)（兩選項僵局強制選邊）。
也有領域預設：資安審查、定價、招募、架構、研究。報告可存成決策日誌，
約定日期覆盤哪個聲音說對了。

## 不用 API key，永遠不用

AI Council 完全在 Muse 內用 subagent 運作——不用 API key、不用額外帳號、
沒有按 token 計費的驚喜。

如果你本機已經裝了 AI CLI 並用訂閱登入（例如 Codex、Claude Code、Antigravity），
skill 可以選擇讓它們入座，達成真正的跨模型討論。它只用既有的訂閱登入，
呼叫前會清除環境變數裡的 API key，永遠不會要你貼任何金鑰。

## 文件

- [範例索引](examples/README.md)（含繁中完整範例）
- [協議深入說明](docs/protocol.md)、[領域預設](docs/presets.md)、
  [決策簡報模板](docs/decision-templates.md)
- [隱私與安全](docs/privacy-and-safety.md)、[FAQ](docs/faq.md)、
  [術語表](docs/glossary.md)
- [評估情境繁中版](eval/scenarios.zh-TW.md)、[領域預設繁中版](docs/presets.zh-TW.md)
- [簡報大綱匯出](docs/slide-outline.md)、[一頁簡報](docs/one-page-brief.md)

## 授權

MIT
