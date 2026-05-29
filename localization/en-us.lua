-- JokerBonanza localization (English)
-- This file is loaded automatically by Steamodded if placed in the mod root.
-- All strings are already embedded in the SMODS.Joker definitions via loc_txt,
-- but this file provides a central reference / override point.

return {
    descriptions = {
        Joker = {
            j_jb_archivist = {
                name = "The Archivist",
                text = {
                    "For every unscored card",
                    "played this hand,",
                    "gain {C:chips}+4{} Chips",
                    "next hand. (Currently",
                    "{C:chips}+#1#{} Chips)",
                },
            },
            j_jb_coin_flipper = {
                name = "Coin Flipper",
                text = {
                    "{C:red}50%{} chance to",
                    "{C:mult}double Mult{}",
                    "{C:inactive}or{} {C:red}halve Chips{}",
                },
            },
            j_jb_curator = {
                name = "The Curator",
                text = {
                    "{C:mult}+3{} Mult for each",
                    "unique suit in",
                    "the scored hand",
                },
            },
            j_jb_overtime = {
                name = "Overtime",
                text = {
                    "If you have",
                    "{C:red}0 discards{} remaining,",
                    "{C:chips}+40{} Chips and",
                    "{C:mult}+4{} Mult",
                },
            },
            j_jb_glass_cannon = {
                name = "Glass Cannon",
                text = {
                    "{X:mult,C:white}X3{} Mult",
                    "{C:red}Destroys itself{}",
                    "at end of round",
                },
            },
            j_jb_taxman = {
                name = "The Taxman",
                text = {
                    "Earn {C:money}$1{} for every",
                    "{C:chips}10 Chips{} scored",
                },
            },
            j_jb_palindrome = {
                name = "Palindrome",
                text = {
                    "If scored hand is",
                    "a {C:attention}Straight{},",
                    "{C:chips}+60{} Chips",
                },
            },
            j_jb_lucky_penny = {
                name = "Lucky Penny",
                text = {
                    "Retrigger all",
                    "{C:attention}Lucky{} cards",
                    "one additional time",
                },
            },
            j_jb_antiquarian = {
                name = "The Antiquarian",
                text = {
                    "{C:chips}+5{} Chips for each",
                    "{C:attention}Ace{} in your",
                    "full hand",
                },
            },
            j_jb_chain_reaction = {
                name = "Chain Reaction",
                text = {
                    "Each hand played",
                    "without discarding",
                    "gives {C:mult}+2{} Mult",
                    "(stacks, resets on discard)",
                    "Currently {C:mult}+#1#{} Mult",
                },
            },
            j_jb_void_walker = {
                name = "Void Walker",
                text = {
                    "{C:mult}+1{} Mult for each",
                    "card destroyed",
                    "this run",
                    "(Currently {C:mult}+#1#{} Mult)",
                },
            },
            j_jb_conductor = {
                name = "The Conductor",
                text = {
                    "{X:mult,C:white}X2{} Mult if exactly",
                    "{C:attention}5 different ranks{}",
                    "are scored",
                },
            },
            j_jb_double_down = {
                name = "Double Down",
                text = {
                    "If the same hand type",
                    "is played {C:attention}twice{}",
                    "in one round,",
                    "{X:chips,C:white}X2{} Chips",
                },
            },
            j_jb_magpie = {
                name = "Magpie",
                text = {
                    "Earn {C:money}$1{} when selling",
                    "any card or Joker.",
                    "{C:mult}+1{} Mult per",
                    "{C:money}$5{} earned selling",
                    "(Currently {C:mult}+#1#{} Mult)",
                },
            },
            j_jb_hermit = {
                name = "The Hermit",
                text = {
                    "If only {C:attention}1 card{}",
                    "is played,",
                    "{C:chips}+300{} Chips",
                },
            },
        },
    },
    misc = {
        dictionary = {
            -- Any mod-specific UI strings go here
            k_jb_heads = "Heads!",
            k_jb_tails = "Tails!",
        },
    },
}
