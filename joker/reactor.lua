SMODS.Joker {
  key = "reactor",
  rarity = 2,
  config = {
    extra = {
      MaxMult = 3,
      MinMult = 1,
    }
  },
  pos = { x = 0, y = 1 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.MinMult,
        card.ability.extra.MaxMult,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      local choice = pseudorandom("RRReactbot")
      local MultValue = card.ability.extra.MinMult + (choice*(card.ability.extra.MaxMult - card.ability.extra.MinMult))
      return {
        message = localize('gajooble_RBmessage'..math.floor((choice*21) + 0.5)..'_ex'),
        x_mult = MultValue,
        card = card
      }
    elseif context.reroll_shop or context.selling_card or context.skip_blind or context.skipping_booster or context.buying_card or context.discard or context.before or context.after then
      local choice = pseudorandom("RRReactbot")
      return {
        message = localize('gajooble_RBmessage'..math.floor((choice*21) + 0.5)..'_ex'),
        card = card
      }
    end
  end
}
