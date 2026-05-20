---
description: Show lifetime energy and water usage across all Claude Code sessions
---

Run `~/.claude/burritos.sh` and display its output. The script reads `~/.claude/stats-cache.json` and computes lifetime energy (Wh) and water (mL) consumption using these per-token rates:

- Output tokens: 0.003 Wh/token
- Input + cache creation tokens: 0.0003 Wh/token
- Cache read tokens: 0.00005 Wh/token
- Water: 10 mL per Wh

Results are expressed as equivalent counts of a randomly selected junk food item (energy) and drink item (volume) from a catalog of 50 each, loaded from `~/.claude/junkfood-items.sh`. Each invocation picks a different random pairing.

Display the raw output from the script — it includes the item equivalents, raw Wh and liters, session count, message count, and date range.
