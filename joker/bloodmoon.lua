SMODS.Joker {
  key = "bloodmoon",
  config = {
    extra = {
      Mult = 50,
    }
  },
  rarity = 2,
  pos = { x = 4, y = 1 },
  atlas = 'jokers_atlas',
  cost = 4,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  loc_vars = function(self, info_queue, card)
    return {
      vars = {
        card.ability.extra.Mult
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      local active = true
      for i,card in pairs(G.play.cards) do
        if i == 1 then
          if not GJ_UTIL.suit_type(card,'light') then
            active = false
          end
        elseif not GJ_UTIL.suit_type(card,'dark') then
          active = false
        end
      end
      if active == true then
        return {
          mult = card.ability.extra.Mult,
          card = card
        }
      end
    end
  end
}
