SMODS.Joker {
  key = "homunculus",
  config = {
    extra = {
      Stage = 0,
      EatenCards = 0,
      CardsNedded = 1,
      CardsNeddedadd = 1,
      mult = 1,
      a_mult = 0.5,
    }
  },
  rarity = 2,
  pos = { x = 0, y = 2 },
  atlas = 'jokers_atlas',
  cost = 5,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,


  loc_vars = function(self, info_queue, card)
    local obj = G.P_CENTERS.j_gajooble_homunculus
    obj.pos.x = card.ability.extra.Stage
    if obj.pos.x > 10 and obj.pos.y == 2 then
      obj.pos.x = 0
      obj.pos.y = 3
    end
    return {
      vars = {
        card.ability.extra.mult,
        card.ability.extra.a_mult,
        card.ability.extra.EatenCards,
        card.ability.extra.CardsNedded,
        card.ability.extra.CardsNeddedadd,
        card.ability.extra.Stage,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.joker_main then
      return {
        x_mult = card.ability.extra.mult,
        card = card
      }
    end

    if context.setting_blind and not context.blueprint then
      if G.P_CENTERS and G.P_CENTERS.j_gajooble_homunculus and #G.consumeables.cards > 0 then
        local obj = G.P_CENTERS.j_gajooble_homunculus
        card.ability.extra.EatenCards = card.ability.extra.EatenCards + #G.consumeables.cards
        GJ_UTIL.destroy_cards(G.consumeables.cards,card)
        for _ = 0,card.ability.extra.EatenCards do
          if card.ability.extra.EatenCards < card.ability.extra.CardsNedded then
            return {
              delay = 0.2,
              message = localize{
                type = 'variable',
                key = 'gajooble_a_completion',
                vars = {card.ability.extra.EatenCards,
                card.ability.extra.CardsNedded}
              },
              colour = G.C.RED,
              card = card
            }
          else
            card.ability.extra.EatenCards = card.ability.extra.EatenCards - card.ability.extra.CardsNedded
            card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.a_mult
            card.ability.extra.CardsNedded = card.ability.extra.CardsNedded + card.ability.extra.CardsNeddedadd
          end
  
          if obj and card.ability.extra.Stage ~= 12 then
            card.ability.extra.Stage = card.ability.extra.Stage + 1
            obj.pos.x = card.ability.extra.Stage % 9
            if card.ability.extra.Stage > 9 and obj.pos.y == 2 then
              obj.pos.y = 3
            end
          end
        end

        return {
          delay = 0.2,
          message = localize{
            type = 'variable',
            key = 'a_xmult',
            vars = {card.ability.mult}
          },
          colour = G.C.RED,
          card = card
        }
      end
    end
  end
}


