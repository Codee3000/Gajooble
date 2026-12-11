SMODS.Joker {
  key = "Bive",
  rarity = 2,
  config = {
    extra = {
      Cap = 3,
      LostPerHand = 0.25,
      Current = 3,
    }
  },
  pos = { x = 7, y = 4 },
  atlas = 'jokers_atlas',
  cost = 3,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Cap,
        card.ability.extra.LostPerHand,
        card.ability.extra.Current,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      return {
        x_mult = card.ability.extra.Current,
        card = card
      }
    elseif context.using_consumeable and context.consumeable.ability.set == "Tarot" and not context.blueprint then
      card.ability.extra.Current = card.ability.extra.Cap
      return {
          message = localize('k_reset'),
          card = card
        }
    elseif context.before and not context.blueprint then
      card.ability.extra.Current = card.ability.extra.Current - card.ability.extra.LostPerHand
      return {
        message = localize {
          type = 'variable',
          key = 'a_xmult_minus',
          vars = {card.ability.extra.LostPerHand}
        },
        card = card
      }
    end
  end
}