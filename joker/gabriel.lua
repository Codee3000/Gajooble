SMODS.Joker {
  key = "gabriel",
  rarity = 3,
  config = {
    extra = {
      Mult = 99,
      DeathChance = 8
    }
  },
  pos = { x = 7, y = 0 },
  atlas = 'jokers_atlas',
  cost = 10,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = false,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        G.GAME.probabilities.normal,
        card.ability.extra.DeathChance,
        card.ability.extra.Mult
      }
    }
  end,

  add_to_deck = function(self, card, from_debuff)
    play_sound('gajooble_Behold',1,1)
  end,

  remove_from_deck = function(self, card, from_debuff)
    play_sound('gajooble_Parry',1,1)
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      if pseudorandom("BEHOLD") < G.GAME.probabilities.normal / card.ability.extra.DeathChance then
        GJ_UTIL.destroy_joker(card, function()
        end)
        return {
          message = localize('gajooble_GabeDie_ex'),
          colour = G.C.MONEY
          }
      else
        return {
          x_mult = card.ability.extra.Mult,
          card = card
        }
      end
    end
  end
}
