# claude-burritos 🌯

Junk food energy and water equivalents for your Claude Code status line.

Everyone talks about how AI uses energy and water, and I decided to surface those in my Claude Code sessions. Unfortunately I only understand freedom units, so this script converts those into something you can feel — like 0.42 Costco Pizza Slices of energy and 1.7 Capri Suns of water. A different random pairing every session.

![status line example](https://img.shields.io/badge/ctx%2012.5k-🎠0.03%20Disneyland%20Churros%20🩷0.14%20Starbucks%20Pink%20Drinks-blue)

## Install

```bash
git clone https://github.com/robnealan/claude-burritos.git
cd claude-burritos
bash install.sh
```

Restart Claude Code. Your status line now shows junk food equivalents.

## What You Get

**Status line** — shows git branch, project name, context window size (color-coded), and per-session energy and water usage as junk food equivalents. Rotates to a new random pairing each session (deterministic within a session).

```
main @ myproject · ctx 12.5k · 🎠0.03 Disneyland Churros 🩷0.14 Starbucks Pink Drinks
```

Context colors: gray (< 50k tokens), green (< 100k), orange (< 200k), red (200k+).

**`/burritos` command** — shows lifetime stats across all sessions. Picks a fresh random pairing each time.

```
  🌭 1325.27 Gas Station Roller Dogs
  💊 3856.55 Pedialyte Bottles

  385655 Wh · 3857 L water
  106 sessions · 41422 messages
  since 2026-03-30 (thru 2026-04-12)
```

## How It Works

Claude Code tracks token usage per session. The scripts convert tokens to energy (Wh) and water (mL):

| Token type | Energy |
|-----------|--------|
| Output | 0.003 Wh/token |
| Input + cache creation | 0.0003 Wh/token |
| Cache read | 0.00005 Wh/token |
| Water | 10 mL per Wh |

Sources: IEA 2025, Semi Analysis, Luccioni et al. 2024, Ren et al. 2024

Then divides by the energy or volume of a randomly selected item from a catalog of 50 foods and 50 drinks.

## The Menu

<details>
<summary><b>50 Energy Items</b> (food)</summary>

| Item | kcal | Wh |
|------|------|----|
| Amy's Bean & Cheese Burrito | 270 | 314 |
| Big Mac | 550 | 640 |
| Chick-fil-A Sandwich | 440 | 512 |
| In-N-Out Double-Double | 670 | 779 |
| Five Guys Cheeseburger | 840 | 977 |
| Wendy's Baconator | 950 | 1105 |
| White Castle Slider | 140 | 163 |
| Taco Bell Crunchy Taco | 170 | 198 |
| KFC Drumstick | 130 | 151 |
| Panda Express Orange Chicken | 490 | 570 |
| Subway 6" Italian BMT | 360 | 419 |
| Costco Pizza Slice | 700 | 814 |
| Pizza Hut Pepperoni Slice | 300 | 349 |
| Domino's Cheese Slice | 200 | 233 |
| Hot Pocket | 300 | 349 |
| Totino's Pizza Rolls (6-ct) | 220 | 256 |
| Bagel Bites (4-ct) | 190 | 221 |
| Corn Dog | 220 | 256 |
| Cup Noodles | 290 | 337 |
| Maruchan Ramen | 380 | 442 |
| Lunchables | 310 | 361 |
| DiGiorno Pizza Slice | 310 | 361 |
| Doritos (1 oz bag) | 140 | 163 |
| Flamin' Hot Cheetos (1 oz bag) | 160 | 186 |
| Slim Jim | 130 | 151 |
| Pop-Tart | 200 | 233 |
| Fruit Roll-Up | 50 | 58 |
| Gushers Pouch | 90 | 105 |
| Gas Station Roller Dog | 250 | 291 |
| Combos (1.7 oz) | 240 | 279 |
| Snickers Bar | 250 | 291 |
| Reese's Cups (2-pack) | 210 | 244 |
| Kit Kat Bar | 210 | 244 |
| M&M's (1.69 oz bag) | 240 | 279 |
| Skittles (2.17 oz bag) | 250 | 291 |
| Sour Patch Kids (2 oz bag) | 200 | 233 |
| Twizzlers (4-sticks) | 160 | 186 |
| Krispy Kreme Glazed Donut | 190 | 221 |
| Dunkin' Glazed Donut | 240 | 279 |
| Cinnabon Classic Roll | 880 | 1023 |
| Twinkie | 135 | 157 |
| Cosmic Brownie | 280 | 326 |
| Disneyland Churro | 280 | 326 |
| Funnel Cake | 760 | 884 |
| Deep Fried Oreo | 87 | 101 |
| Waffle House Waffle | 410 | 477 |
| IHOP Pancake | 110 | 128 |
| Egg McMuffin | 300 | 349 |
| Jack in the Box Taco | 190 | 221 |
| Auntie Anne's Pretzel | 340 | 395 |

</details>

<details>
<summary><b>50 Volume Items</b> (drinks)</summary>

| Item | oz | mL |
|------|----|----|
| 7-Eleven Big Gulp | 32 | 946 |
| 7-Eleven Super Big Gulp | 44 | 1301 |
| 7-Eleven Double Gulp | 50 | 1479 |
| Coke Can | 12 | 355 |
| Coke Bottle (20 oz) | 20 | 591 |
| Mountain Dew 2-Liter | 67.6 | 2000 |
| Red Bull | 8.4 | 248 |
| Monster | 16 | 473 |
| Celsius Can | 12 | 355 |
| Liquid Death | 19.2 | 568 |
| Starbucks Tall | 12 | 355 |
| Starbucks Grande | 16 | 473 |
| Starbucks Venti | 24 | 710 |
| Starbucks Trenta | 30 | 887 |
| Espresso Shot | 1 | 30 |
| Keurig K-Cup | 8 | 237 |
| Starbucks Pink Drink | 24 | 710 |
| Solo Cup | 16 | 473 |
| PBR Tall Boy | 16 | 473 |
| Champagne Flute | 6 | 177 |
| Wine Glass | 5 | 148 |
| Shot Glass | 1.5 | 44 |
| Beer Pint | 16 | 473 |
| Beer Growler | 64 | 1893 |
| White Claw | 12 | 355 |
| Margarita | 8 | 240 |
| Four Loko | 23.5 | 695 |
| Gatorade Bottle | 20 | 591 |
| Kirkland Water Bottle | 16.9 | 500 |
| Fiji Water Bottle | 16.9 | 500 |
| Nalgene Bottle | 32 | 946 |
| Stanley Tumbler | 40 | 1183 |
| Yeti Tumbler | 20 | 591 |
| Capri Sun | 6 | 177 |
| Juice Box | 6.75 | 200 |
| Martinelli's Apple Juice | 10 | 296 |
| Sunny D | 6.75 | 200 |
| Arizona Iced Tea | 23.5 | 695 |
| Boba Tea | 24 | 710 |
| Jamba Juice | 22 | 651 |
| Slurpee | 12 | 355 |
| McDonald's Large Drink | 32 | 946 |
| Sriracha Bottle | 17 | 482 |
| Ketchup Packet | 0.3 | 9 |
| Yakult Bottle | 2.2 | 65 |
| Pedialyte Bottle | 33.8 | 1000 |
| Vita Coco Coconut Water | 16.9 | 500 |
| LaCroix Can | 12 | 355 |
| GT's Kombucha | 16 | 473 |
| McDonald's McFlurry | 12 | 370 |

</details>

## Customizing

Edit `junkfood-items.sh` to add, remove, or change items. Format:

```bash
"emoji|divisor|plural_name"
```

- **Energy items**: divisor = kcal × 1.163 (converts to Wh)
- **Volume items**: divisor = mL

## Requirements

- [Claude Code](https://claude.ai/code)
- `jq` (used for token stats parsing)
- `bash` 4+ (for arrays)

## License

MIT
