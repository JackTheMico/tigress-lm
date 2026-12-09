# 虎词整句（tigress_lm）

基于虎码官方字词码表 + 五阶 Kneser-Ney 语言模型的 Rime / xsime 整句输入方案。

- 单字：官方虎码全码/简码，常用字按虎整句对齐两码打法
- 词语：3,134 条简词 + 130,440 条四码词
- 解码：虎整句同款五阶字模型，按上下文重排同码字词
- 交互：`;` 第 2 候选，`Ctrl+e` 第 3 候选，`Ctrl+r` 第 4 候选；提前上屏默认开启

## 目录

| 文件 | 说明 |
| --- | --- |
| `tigress_lm.schema.yaml` | 方案配置（schema_id: `tigress_lm`） |
| `tiger_sentence.codes.txt` | 合并后的单字/简词/四码词码表 |
| `tigress_lm.codes.txt` | 指向码表的符号链接（供 dazitui 等工具读取） |
| `lua/` | 解码器、拼音反查与提前上屏逻辑 |
| `tiger_sentence.char_ranks.txt` | 字频排序 |
| `tiger_sentence.common_characters.txt` | 常用字集 |
| `tiger_sentence.full_code_whitelist.txt` | 全码白名单 |
| `pinyin_lookup.tsv` | 反引号拼音反查词库 |
| `symbols.yaml` / `rime.lua` / `default.yaml` / `package.yaml` | 方案运行配套 |

## 安装

1. 将本仓库内容放入 rimes/xsime 的方案包目录（或复制进现有包）。
2. 准备语言模型：把虎整句方案中的
   `models/sentence-fivegram-mobile.bin`（约 387 MB）复制到本方案的 `models/`。
   该文件超出 GitHub 单文件限制，因此未纳入仓库。
3. 确认 `tigress_lm.codes.txt` 指向 `tiger_sentence.codes.txt`。
   仓库中以符号链接保存；Windows 检出后请手动复制一份并改名为 `tigress_lm.codes.txt`。
4. 在 rimes/xsime 中启用 `tigress_lm`，重新部署并重启输入法。

## 来源

- 码表来自虎码官方字词与 `tigress_simp_ci` 简词。
- 整句解码器、语言模型与部分 Lua 逻辑来自虎整句（`tiger_sentence`），遵循原方案许可。
