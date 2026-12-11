SMODS.Joker {
  key = "trans",
  rarity = 1,
  pos = { x = 5, y = 5 },
  atlas = 'jokers_atlas',
  cost = 2,
  unlocked = true,
  discovered = true,
  blueprint_compat = true,
  eternal_compat = true,
  soul_pos = nil,

  calculate = function(self, card, context)
    if context.before and context.cardarea == G.jokers then
      for i,card in pairs(G.play.cards) do      
        if card.base.value == 'King' or card.base.value == 'Jack' then
          play_sound('timpani')
          card:juice_up()
          card:set_base(G.P_CARDS[string.sub(card.base.suit, 1, 1)..'_Q'])
        elseif card.base.value == 'Queen' then
          play_sound('timpani')
          card:juice_up()
          card:set_base(G.P_CARDS[string.sub(card.base.suit, 1, 1)..'_'..pseudorandom_element({'K','J'}, pseudoseed('Testosterone'))])
        end
      end
    end
  end
}
