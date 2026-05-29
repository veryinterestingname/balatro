-- Joker Bonanza by Ari Hallak

SMODS.Joker {
    key = "archivist",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "The Archivist",
        text = {
            "After each hand, gain",
            "{C:chips}+4{} Chips for each",
            "unscored played card",
            "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips){}",
        },
    },
    config = { extra = { chip_bonus = 0 } },
    rarity = 1,
    cost = 5,
    atlas = "joker_bonanza",
    pos = { x = 0, y = 0 },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chip_bonus } }
    end,
    calculate = function(self, card, context)
        if context.after and not context.blueprint then
            local played  = context.full_hand   and #context.full_hand   or 0
            local scored  = context.scoring_hand and #context.scoring_hand or 0
            local unscored = math.max(0, played - scored)
            if unscored > 0 then
                card.ability.extra.chip_bonus = card.ability.extra.chip_bonus + unscored * 4
                return { message = "Banked +"..tostring(unscored * 4), colour = G.C.CHIPS, effect = true }
            end
        end
        if context.joker_main and card.ability.extra.chip_bonus > 0 then
            local bonus = card.ability.extra.chip_bonus
            card.ability.extra.chip_bonus = 0
            return { chips = bonus }
        end
    end,
}

SMODS.Joker {
    key = "coin_flipper",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Coin Flipper",
        text = {
            "{C:green}50%{} chance to",
            "{X:mult,C:white}X2{} Mult",
            "{C:inactive}or{} {C:red}lose half Chips{}",
        },
    },
    config = {},
    rarity = 2,
    cost = 6,
    atlas = "joker_bonanza",
    pos = { x = 1, y = 0 },
    calculate = function(self, card, context)
        if context.joker_main then
            if pseudorandom("jb_coin") > 0.5 then
                return { xmult = 2, message = "Heads!", colour = G.C.MULT }
            else
                local cur = G.GAME.current_round.current_hand.chips or 0
                return { chips = -math.floor(cur / 2), message = "Tails!", colour = G.C.CHIPS }
            end
        end
    end,
}

SMODS.Joker {
    key = "curator",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "The Curator",
        text = {
            "{C:mult}+3{} Mult for each",
            "unique suit in",
            "the scored hand",
        },
    },
    config = {},
    rarity = 1,
    cost = 5,
    atlas = "joker_bonanza",
    pos = { x = 2, y = 0 },
    calculate = function(self, card, context)
        if context.joker_main then
            local suits = {}
            for _, c in ipairs(context.scoring_hand or {}) do
                if c and c.base then suits[c.base.suit] = true end
            end
            local n = 0
            for _ in pairs(suits) do n = n + 1 end
            if n > 0 then return { mult = n * 3 } end
        end
    end,
}

SMODS.Joker {
    key = "overtime",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Overtime",
        text = {
            "If you have",
            "{C:red}0 discards{} remaining,",
            "{C:chips}+40{} Chips and",
            "{C:mult}+4{} Mult",
        },
    },
    config = {},
    rarity = 1,
    cost = 5,
    atlas = "joker_bonanza",
    pos = { x = 3, y = 0 },
    calculate = function(self, card, context)
        if context.joker_main then
            local d = G.GAME.current_round.discards_left or 0
            if d <= 0 then return { chips = 40, mult = 4 } end
        end
    end,
}

SMODS.Joker {
    key = "glass_cannon",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Glass Cannon",
        text = {
            "{X:mult,C:white}X3{} Mult",
            "{C:red}Destroys itself{}",
            "at end of round",
        },
    },
    config = {},
    rarity = 2,
    cost = 4,
    atlas = "joker_bonanza",
    pos = { x = 4, y = 0 },
    calculate = function(self, card, context)
        if context.joker_main then
            return { xmult = 3 }
        end
        if context.end_of_round and not context.repetition and not context.individual
           and not context.blueprint then
            G.E_MANAGER:add_event(Event({
                func = function()
                    if card and card.config then card:start_dissolve(nil, true) end
                    return true
                end
            }))
        end
    end,
}

SMODS.Joker {
    key = "taxman",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "The Taxman",
        text = {
            "After each hand,",
            "earn {C:money}$1{} for every",
            "{C:chips}10 Chips{} scored",
        },
    },
    config = {},
    rarity = 2,
    cost = 7,
    atlas = "joker_bonanza",
    pos = { x = 0, y = 1 },
    calculate = function(self, card, context)
        if context.after and not context.blueprint then
            local chips = G.GAME.current_round.current_hand.chips or 0
            local dollars = math.floor(chips / 10)
            if dollars > 0 then return { dollars = dollars } end
        end
    end,
}

SMODS.Joker {
    key = "palindrome",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Palindrome",
        text = {
            "If scored hand is",
            "a {C:attention}Straight{},",
            "{C:chips}+60{} Chips",
        },
    },
    config = {},
    rarity = 2,
    cost = 6,
    atlas = "joker_bonanza",
    pos = { x = 1, y = 1 },
    calculate = function(self, card, context)
        if context.joker_main then
            local sn = context.scoring_name or ""
            if sn == "Straight" or sn == "Straight Flush" then
                return { chips = 60 }
            end
        end
    end,
}

SMODS.Joker {
    key = "lucky_penny",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Lucky Penny",
        text = {
            "Retrigger all",
            "{C:attention}Lucky{} cards",
            "one additional time",
        },
    },
    config = {},
    rarity = 1,
    cost = 5,
    atlas = "joker_bonanza",
    pos = { x = 2, y = 1 },
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and context.other_card then
            local c = context.other_card
            if c.ability and c.ability.name == "Lucky Card" then
                return { repetitions = 1 }
            end
        end
    end,
}

SMODS.Joker {
    key = "antiquarian",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "The Antiquarian",
        text = {
            "{C:chips}+5{} Chips for each",
            "{C:attention}Ace{} played",
        },
    },
    config = {},
    rarity = 1,
    cost = 5,
    atlas = "joker_bonanza",
    pos = { x = 3, y = 1 },
    calculate = function(self, card, context)
        if context.joker_main then
            local aces = 0
            for _, c in ipairs(context.full_hand or {}) do
                if c and c.base and c.base.id == 14 then aces = aces + 1 end
            end
            if aces > 0 then return { chips = aces * 5 } end
        end
    end,
}

SMODS.Joker {
    key = "chain_reaction",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Chain Reaction",
        text = {
            "Each hand without",
            "discarding gives",
            "{C:mult}+2{} Mult (stacks)",
            "Resets on discard",
            "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}",
        },
    },
    config = { extra = { chain = 0, prev_discards = 0 } },
    rarity = 2,
    cost = 7,
    atlas = "joker_bonanza",
    pos = { x = 4, y = 1 },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.chain * 2 } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            local cur = G.GAME.current_round.discards_used or 0
            if cur > card.ability.extra.prev_discards then
                card.ability.extra.chain = 0
                card.ability.extra.prev_discards = cur
            else
                card.ability.extra.chain = card.ability.extra.chain + 1
            end
        end
        if context.joker_main then
            local m = card.ability.extra.chain * 2
            if m > 0 then return { mult = m } end
        end
        if context.end_of_round and not context.repetition and not context.individual
           and not context.blueprint then
            card.ability.extra.chain = 0
            card.ability.extra.prev_discards = 0
        end
    end,
}

SMODS.Joker {
    key = "void_walker",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Void Walker",
        text = {
            "{C:mult}+1{} Mult for each",
            "card destroyed",
            "this run",
            "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}",
        },
    },
    config = { extra = { destroyed = 0 } },
    rarity = 2,
    cost = 6,
    atlas = "joker_bonanza",
    pos = { x = 0, y = 2 },
    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.extra.destroyed } }
    end,
    calculate = function(self, card, context)
        if context.remove_playing_cards and context.removed and not context.blueprint then
            card.ability.extra.destroyed = card.ability.extra.destroyed + #context.removed
            return {
                message = "+"..tostring(#context.removed).." soul"..(#context.removed > 1 and "s" or ""),
                colour  = G.C.MULT,
                effect  = true,
            }
        end
        if context.joker_main and card.ability.extra.destroyed > 0 then
            return { mult = card.ability.extra.destroyed }
        end
    end,
}

SMODS.Joker {
    key = "conductor",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "The Conductor",
        text = {
            "{X:mult,C:white}X2{} Mult if exactly",
            "{C:attention}5 different ranks{}",
            "are scored",
        },
    },
    config = {},
    rarity = 2,
    cost = 7,
    atlas = "joker_bonanza",
    pos = { x = 1, y = 2 },
    calculate = function(self, card, context)
        if context.joker_main then
            local ranks = {}
            for _, c in ipairs(context.scoring_hand or {}) do
                if c and c.base then ranks[c.base.id] = true end
            end
            local n = 0
            for _ in pairs(ranks) do n = n + 1 end
            if n == 5 then return { xmult = 2 } end
        end
    end,
}

SMODS.Joker {
    key = "double_down",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Double Down",
        text = {
            "If the same hand type",
            "is played {C:attention}twice{}",
            "in one round,",
            "{X:mult,C:white}X2{} Mult",
        },
    },
    config = { extra = { last_hand = "", plays = 0 } },
    rarity = 2,
    cost = 6,
    atlas = "joker_bonanza",
    pos = { x = 2, y = 2 },
    calculate = function(self, card, context)
        if context.after and not context.blueprint then
            local h = context.scoring_name or ""
            if h ~= "" then
                if h == card.ability.extra.last_hand then
                    card.ability.extra.plays = card.ability.extra.plays + 1
                else
                    card.ability.extra.last_hand = h
                    card.ability.extra.plays = 1
                end
            end
        end
        if context.joker_main and card.ability.extra.plays >= 2 then
            return { xmult = 2 }
        end
        if context.end_of_round and not context.repetition and not context.individual
           and not context.blueprint then
            card.ability.extra.last_hand = ""
            card.ability.extra.plays = 0
        end
    end,
}

SMODS.Joker {
    key = "magpie",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "Magpie",
        text = {
            "Earn {C:money}$1{} when selling",
            "any card or Joker",
            "{C:mult}+1{} Mult per",
            "{C:money}$5{} earned selling",
            "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}",
        },
    },
    config = { extra = { sold_total = 0 } },
    rarity = 2,
    cost = 5,
    atlas = "joker_bonanza",
    pos = { x = 3, y = 2 },
    loc_vars = function(self, info_queue, card)
        return { vars = { math.floor(card.ability.extra.sold_total / 5) } }
    end,
    calculate = function(self, card, context)
        if context.selling_card and not context.blueprint then
            card.ability.extra.sold_total = card.ability.extra.sold_total + 1
            return { dollars = 1, message = "+$1", colour = G.C.MONEY }
        end
        if context.joker_main then
            local m = math.floor(card.ability.extra.sold_total / 5)
            if m > 0 then return { mult = m } end
        end
    end,
}

SMODS.Joker {
    key = "hermit",
    unlocked = true,
    discovered = true,
    in_pool = function(self) return true end,
    loc_txt = {
        name = "The Hermit",
        text = {
            "If only {C:attention}1 card{}",
            "is played,",
            "{C:chips}+300{} Chips",
        },
    },
    config = {},
    rarity = 2,
    cost = 6,
    atlas = "joker_bonanza",
    pos = { x = 4, y = 2 },
    calculate = function(self, card, context)
        if context.joker_main then
            if context.full_hand and #context.full_hand == 1 then
                return { chips = 300 }
            end
        end
    end,
}

SMODS.Atlas {
    key = "joker_bonanza",
    path = "joker_bonanza.png",
    px = 71,
    py = 95,
}

local JB_JOKER_KEYS = {
    "j_jb_archivist",   "j_jb_coin_flipper", "j_jb_curator",
    "j_jb_overtime",    "j_jb_glass_cannon", "j_jb_taxman",
    "j_jb_palindrome",  "j_jb_lucky_penny",  "j_jb_antiquarian",
    "j_jb_chain_reaction", "j_jb_void_walker", "j_jb_conductor",
    "j_jb_double_down", "j_jb_magpie",       "j_jb_hermit",
}

local jb_seen_in_shop = {}
local jb_shops_opened = 0

local function give_starting_jokers()
    local pool = {}
    for _, k in ipairs(JB_JOKER_KEYS) do pool[#pool + 1] = k end
    for i = 1, 3 do
        if #pool == 0 then break end
        local idx = math.random(#pool)
        local key = pool[idx]
        table.remove(pool, idx)
        local center = G.P_CENTERS[key]
        if center and G.jokers then
            local card = Card(
                G.jokers.T.x + G.jokers.T.w / 2,
                G.jokers.T.y,
                G.CARD_W, G.CARD_H,
                nil, center
            )
            card:add_to_deck()
            G.jokers:emplace(card)
            card:start_materialize()
        end
    end
end

local _start_run = Game.start_run
function Game:start_run(...)
    jb_seen_in_shop = {}
    jb_shops_opened = 0
    local result = _start_run(self, ...)
    G.E_MANAGER:add_event(Event({
        trigger = "after",
        delay   = 0.3,
        func    = function()
            give_starting_jokers()
            return true
        end
    }))
    return result
end

local function pick_unseen_jb_key()
    local available = {}
    for _, k in ipairs(JB_JOKER_KEYS) do
        if not jb_seen_in_shop[k] then available[#available + 1] = k end
    end
    if #available == 0 then return nil end
    return available[math.random(#available)]
end

local function inject_jb_joker_into_shop()
    if jb_shops_opened >= 3 then return end
    if not (G.shop_jokers and G.shop_jokers.cards) then return end
    local key = pick_unseen_jb_key()
    if not key then return end
    local center = G.P_CENTERS[key]
    if not center then return end
    local slots = {}
    for i, c in ipairs(G.shop_jokers.cards) do
        if c.ability and c.ability.set == "Joker" then slots[#slots + 1] = i end
    end
    if #slots == 0 then return end
    local idx      = slots[math.random(#slots)]
    local old_card = G.shop_jokers.cards[idx]
    local new_card = Card(
        old_card.T.x, old_card.T.y,
        old_card.T.w, old_card.T.h,
        nil, center
    )
    new_card.cost = center.cost or 5
    new_card:set_cost()
    G.shop_jokers:remove_card(old_card)
    old_card:remove()
    G.shop_jokers:add_card(new_card)
    table.remove(G.shop_jokers.cards, #G.shop_jokers.cards)
    table.insert(G.shop_jokers.cards, idx, new_card)
    new_card:start_materialize()
    jb_seen_in_shop[key] = true
    jb_shops_opened = jb_shops_opened + 1
end

local _set_shop = Game.set_shop
function Game:set_shop(...)
    local result = _set_shop(self, ...)
    G.E_MANAGER:add_event(Event({
        trigger = "after",
        delay   = 0.1,
        func    = function()
            inject_jb_joker_into_shop()
            return true
        end
    }))
    return result
end
