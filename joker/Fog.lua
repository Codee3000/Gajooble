SMODS.Joker {
  key = 'Fog',
  rarity = 1,
  pos = { x = 0, y = 4 },
  atlas = 'jokers_atlas',
  cost = 4,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  config = {
    extra = {
      FogSize = 1,
      FogProgression = 0
    }
  },

  calculate = function(self, card, context)
    local obj = G.P_CENTERS.j_gajooble_Fog
    local CardsToDestroy = {}
    if context.joker_main and #G.deck.cards > 0 then
      card.ability.extra.FogProgression = card.ability.extra.FogProgression + 1
      for _ = 1,GJ_UTIL.RoundVal(card.ability.extra.FogSize) do
        local othercard = pseudorandom_element(G.deck.cards, pseudoseed('THE FOG IS COMING'))
        othercard.destroyed = true
        table.insert(CardsToDestroy,othercard)
      end
      if card.ability.extra.FogProgression > card.ability.extra.FogSize*10 then
        card.ability.extra.FogSize = card.ability.extra.FogSize+1
        if card.ability.extra.FogSize < 5 then
          obj.pos.x = card.ability.extra.FogSize-1
        end
        GJ_UTIL.destroy_playing_cards(CardsToDestroy, card, {
            message = localize('gajooble_fogGrows_ex'),
            colour = G.C.MULT
            })
      else
        GJ_UTIL.destroy_playing_cards(CardsToDestroy, card, {
            message = localize('gajooble_fogConsumes_ex'),
            colour = G.C.MULT
            })
      end
    end
  end
}
