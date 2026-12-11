SMODS.Consumable {
  set = "Spectral",
  key = "mockery",
  pos = { x = 1, y = 0 },
  config = {
    extra = {
      TagsMade = 2,
      Money = -3,
      Tag = 'tag_double',
    }
  },
  cost = 4,
  atlas = "consumeables_atlas",
  unlocked = true,
  discovered = true,

  loc_vars = function(self, info_queue, center)
    return {
      vars = {
        center.ability.extra.TagsMade,
        center.ability.extra.Money,
      }
    }
  end,

  can_use = function(self, card)
    return true
  end,

  use = function(self, card, area, copier)
    ease_dollars(-(G.GAME.dollars-card.ability.extra.Money), true)
    for _ = 1,card.ability.extra.TagsMade do
      add_tag(Tag(card.ability.extra.Tag))
    end  
  end,
}