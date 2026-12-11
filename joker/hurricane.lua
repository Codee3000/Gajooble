SMODS.Joker {
  key = "hurricane",
  rarity = 2,
  config = {
    extra = {
      Tags = 0.5,
      TagsAdded = 0.1,
    }
  },
  pos = { x = 7, y = 3 },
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
        card.ability.extra.TagsAdded,
        card.ability.extra.Tags,
      }
    }
  end,

  calculate = function(self, card, context)
    if context.ending_shop then
      if not context.blueprint then
        card.ability.extra.Tags = card.ability.extra.Tags + card.ability.extra.TagsAdded
      end
      if math.floor(card.ability.extra.Tags) > 0 then
        for _ = 1,math.floor(card.ability.extra.Tags) do
          GJ_UTIL.RandomTag("HurricaneIsABrewinAAAAA")
        end
      end
      return {
        delay = 0.2,
        message = localize {
          type = 'variable',
          key = 'gajooble_a_tag',
          vars = { math.floor(card.ability.extra.Tags)}
        },
        colour = G.C.money,
        card = card
      }
    end
  end
}
--if G.GAME.current_round.hands_left == G.GAME.current_round.discards_left then
      --  return {
      --    x_mult = G.GAME.current_round.hands_left,
     --     card = card
      --  }