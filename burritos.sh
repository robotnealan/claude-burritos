#!/usr/bin/env bash
# Lifetime energy/water from Claude Code stats-cache
cache="$HOME/.claude/stats-cache.json"

if [ ! -f "$cache" ]; then
  echo "No stats-cache found at $cache"
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/junkfood-items.sh" 2>/dev/null

energy_emoji="🌯"
energy_div=314
energy_name="Amy's Bean & Cheese Burritos"
volume_emoji="🥤"
volume_div=946
volume_name="Big Gulps"

if [ "${#ENERGY_ITEMS[@]}" -gt 0 ]; then
  eidx=$((RANDOM % ${#ENERGY_ITEMS[@]}))
  vidx=$((RANDOM % ${#VOLUME_ITEMS[@]}))

  IFS='|' read -r energy_emoji energy_div energy_name <<< "${ENERGY_ITEMS[$eidx]}"
  IFS='|' read -r volume_emoji volume_div volume_name <<< "${VOLUME_ITEMS[$vidx]}"
fi

[ "$energy_div" -gt 0 ] 2>/dev/null || energy_div=314
[ "$volume_div" -gt 0 ] 2>/dev/null || volume_div=946

jq -r \
  --argjson energy_div "$energy_div" \
  --argjson volume_div "$volume_div" \
  --arg energy_emoji "$energy_emoji" \
  --arg energy_name "$energy_name" \
  --arg volume_emoji "$volume_emoji" \
  --arg volume_name "$volume_name" '
  (.totalSessions // 0) as $sessions |
  (.totalMessages // 0) as $msgs |
  (.firstSessionDate // "unknown") as $first |
  (.lastComputedDate // "unknown") as $last |
  (.modelUsage // {}) | to_entries |
  map(.value |
    ((.outputTokens // 0) * 0.003) +
    (((.inputTokens // 0) + (.cacheCreationInputTokens // 0)) * 0.0003) +
    ((.cacheReadInputTokens // 0) * 0.00005)
  ) | (add // 0) as $wh |
  ($wh * 10) as $ml |
  ($wh / $energy_div) as $energy_count |
  ($ml / $volume_div) as $volume_count |
  "\n  \($energy_emoji) \($energy_count * 100 | round / 100) \($energy_name)" +
  "\n  \($volume_emoji) \($volume_count * 100 | round / 100) \($volume_name)" +
  "\n" +
  "\n  \($wh | round) Wh · \($ml / 1000 | round) L water" +
  "\n  \($sessions) sessions · \($msgs) messages" +
  "\n  since \($first | split("T")[0]) (thru \($last))\n"
' "$cache"
