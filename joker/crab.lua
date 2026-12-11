SMODS.Joker {
  key = 'crab',
  config = {
    extra = {
      X_chips = 2,
      StartingMult = 2,
      X_ChipMult= 1.1,
      Resetready = true,
    }
  },
  rarity = 4,
  pos = { x = 8, y = 0 },
  atlas = 'jokers_atlas',
  cost = 6,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.StartingMult,
        card.ability.extra.X_ChipMult,
        card.ability.extra.X_chips,
      }
    }
  end,

  add_to_deck = function(self, card, from_debuff)
    play_sound('gajooble_Crab',1,1)
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      return {
				message = localize({
					type = "variable",
					key = "a_xchips",
					vars = {card.ability.extra.X_chips},
				}),
				x_chips = card.ability.extra.X_chips,
			}
    end

    if context.before and not context.blueprint then
      card.ability.extra.Resetready = true
      card.ability.extra.X_chips = card.ability.extra.X_chips * card.ability.extra.X_ChipMult
      return {
        delay = 0.2,
        message = localize {
          type = 'variable',
          key = 'gajooble_a_xchips',
          vars = { card.ability.extra.X_ChipMult}
        },
        colour = G.C.CHIPS,
        card = card
      }
    end

    if card.ability.extra.Resetready and context.discard and not context.blueprint then
      card.ability.extra.Resetready = false
      card.ability.extra.X_chips = card.ability.extra.StartingMult
      return {
        message = localize('gajooble_reset_ex'),
        colour = G.C.CHIPS,
        card = card
        }
    end
  end
}
