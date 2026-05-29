# Joker Bonanza

A mod for [Balatro](https://www.playbalatro.com/) by Ari Hallak that adds 15 new Jokers.

## Installation

1. Install [Steamodded](https://github.com/Steamodded/smods).
2. Copy the `JokerBonanza/` folder into your Balatro mods directory:
   - **Windows:** `%AppData%\Balatro\Mods\`
   - **macOS:** `~/Library/Application Support/Balatro/Mods/`
   - **Linux:** `~/.local/share/Balatro/Mods/`
3. Launch Balatro.

## Jokers

| Name | Effect |
|------|--------|
| **The Archivist** | After each hand, gain +4 Chips for each card played but not scored. Pays out next hand. |
| **Coin Flipper** | 50% chance to X2 Mult, 50% chance to lose half your Chips. |
| **The Curator** | +3 Mult for each unique suit in the scored hand. |
| **Overtime** | +40 Chips and +4 Mult when you have 0 discards remaining. |
| **Glass Cannon** | X3 Mult. Destroys itself at end of round. |
| **The Taxman** | After each hand, earn $1 for every 10 Chips scored. |
| **Palindrome** | +60 Chips if the scored hand is a Straight or Straight Flush. |
| **Lucky Penny** | Retriggers all Lucky cards one additional time. |
| **The Antiquarian** | +5 Chips for each Ace in the played hand. |
| **Chain Reaction** | +2 Mult for each consecutive hand played without discarding (stacks, resets on discard). |
| **Void Walker** | +1 Mult for each card destroyed this run (permanent). |
| **The Conductor** | X2 Mult if exactly 5 different ranks are in the scored hand. |
| **Double Down** | X2 Mult if the same hand type is played twice in one round. |
| **Magpie** | Earn $1 when selling any card or Joker. +1 Mult per $5 earned from selling. |
| **The Hermit** | +300 Chips if only 1 card is played. |



## reflection :

going into this project i had never written lua before so getting comfortable with the syntax was a challenge. Lua is simpler than most languages I used, since it has no classes, dynamic typing, etc. The biggest adjustment was getting used to tables as the universal data structure and having self in a method not be implicit like in python or java

i built this on the steammodded framework and used the official steammodded wiki as my main resource. I also read other mods' source code on github to see how people actually used steammodded in practice.

The most important function i used is SMODS.joker{} which defines everything about a joker such as its name, art, rarity, cost, etc., as well as its calculate function.
the calculate(self, card, context) function is how every joker's actual gameplay works. I also used context table to know when to call the jokers.

Two balatro engine functions i used heavily were G.E_MANAGER:add_event(Event({...})) to add deferred actions, like glass cannon destroying itself after the round ends without crashing, and card_eval_status_text() for displaying floating feedback text when a joker activates.

One mistake I made was using syntax for an old steammodded version at first, which used a header comment instead of a json file, so the newer steammodded didn't detect my mod, but I fixed that fairly easily, by just adding the json file.
