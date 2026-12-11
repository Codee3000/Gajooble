SMODS.Joker {
  key = "FiveBigBOOMS",
  rarity = 3,
  config = {
    extra = {
      Mult = 5,
      Chips = 5,
      ChipGain = 5,
      MultGain = 5,
      BOOMS = 0,
      BOOMSneeded = 5
    }
  },
  pos = { x = 9, y = 0 },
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
        card.ability.extra.Mult,
        card.ability.extra.Chips,
        card.ability.extra.MultGain,
        card.ability.extra.ChipGain,
        card.ability.extra.BOOMS,
        card.ability.extra.BOOMSneeded
      }
    }
  end,

  calculate = function(self, card, context)
    if context.discard and not context.blueprint then
      card.ability.extra.BOOMS = card.ability.extra.BOOMS + 1
      if card.ability.extra.BOOMS >= card.ability.extra.BOOMSneeded then

        card.ability.extra.Mult = card.ability.extra.Mult + card.ability.extra.MultGain
        card.ability.extra.Chips = card.ability.extra.Chips + card.ability.extra.ChipGain

        card.ability.extra.BOOMS = 0
        return {
          message = localize('gajooble_BOOOM_ex'),
          sound = 'gajooble_BOOM',
          colour = G.C.MULT,
          card = card
        }

      else
        return {
          message = localize('gajooble_BOOM_ex'),
          sound = 'gajooble_BOOM',
          colour = G.C.MULT,
          card = card
          }
      end
    end

    if context.joker_main then
      return {
        mult = card.ability.extra.Mult,
        chips = card.ability.extra.Chips,
        card = card
      }
    end
  end
}
