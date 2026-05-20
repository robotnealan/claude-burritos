#!/usr/bin/env bash
input=$(cat)
branch=$(git rev-parse --abbrev-ref HEAD 2>/dev/null)
cwd=$(basename "$(pwd)")

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$SCRIPT_DIR/junkfood-items.sh" 2>/dev/null

transcript=$(echo "$input" | jq -r '.transcript_path // empty')

used=0
wh="0"
ml="0"

if [ -n "$transcript" ] && [ -f "$transcript" ]; then
  used=$(jq -rs '
    last(.[].message? | select(.usage) | .usage |
    ((.input_tokens // 0) +
     (.cache_creation_input_tokens // 0) +
     (.cache_read_input_tokens // 0) +
     (.output_tokens // 0)))
  ' "$transcript" 2>/dev/null)

  # Cumulative energy estimate (all turns):
  #   output 0.003 Wh/tok, input 0.0003 Wh/tok, cache-read 0.00005 Wh/tok
  #   water: ~10 mL per Wh
  # Sources: IEA 2025, Semi Analysis, Luccioni et al. 2024, Ren et al. 2024
  read -r wh ml < <(jq -rs '
    [.[] | select(.message.usage) | .message.usage] |
    reduce .[] as $u ({out:0, inp:0, cache:0};
      .out   += ($u.output_tokens // 0) |
      .inp   += (($u.input_tokens // 0) + ($u.cache_creation_input_tokens // 0)) |
      .cache += ($u.cache_read_input_tokens // 0)
    ) |
    (.out * 0.003 + .inp * 0.0003 + .cache * 0.00005) as $wh |
    ($wh * 10) as $ml |
    "\($wh * 10 | round / 10) \($ml | round)"
  ' "$transcript" 2>/dev/null)
fi

used=${used:-0}
wh=${wh:-0}
ml=${ml:-0}

k=$(awk -v n="$used" 'BEGIN{
  v = n/1000
  if (v == int(v)) printf "%dk", v
  else             printf "%.1fk", v
}')

if   [ "$used" -lt 50000 ];  then color='\033[90m'
elif [ "$used" -lt 100000 ]; then color='\033[32m'
elif [ "$used" -lt 200000 ]; then color='\033[38;5;208m'
else                              color='\033[31m'
fi

energy_emoji="🌯"
energy_div=314
energy_name="Amy's Bean & Cheese Burritos"
volume_emoji="🥤"
volume_div=946
volume_name="Big Gulps"

if [ "${#ENERGY_ITEMS[@]}" -gt 0 ] && [ -n "$transcript" ]; then
  hash=$(echo "$transcript" | cksum | cut -d' ' -f1)
  eidx=$((hash % ${#ENERGY_ITEMS[@]}))
  vidx=$(( (hash / ${#ENERGY_ITEMS[@]}) % ${#VOLUME_ITEMS[@]} ))

  IFS='|' read -r energy_emoji energy_div energy_name <<< "${ENERGY_ITEMS[$eidx]}"
  IFS='|' read -r volume_emoji volume_div volume_name <<< "${VOLUME_ITEMS[$vidx]}"
fi

[ "$energy_div" -gt 0 ] 2>/dev/null || energy_div=314
[ "$volume_div" -gt 0 ] 2>/dev/null || volume_div=946

energy_count=$(awk -v w="$wh" -v d="$energy_div" 'BEGIN{ printf "%.2f", w / d }')
volume_count=$(awk -v m="$ml" -v d="$volume_div" 'BEGIN{ printf "%.2f", m / d }')

yellow='\033[33m'
ltblue='\033[96m'
reset='\033[0m'

printf "%s @ %s · ctx ${color}%s${reset} · ${yellow}%s%s %s${reset} ${ltblue}%s%s %s${reset}\n" \
  "$branch" "$cwd" "$k" \
  "$energy_emoji" "$energy_count" "$energy_name" \
  "$volume_emoji" "$volume_count" "$volume_name"
