SMODS.Joker {
  key = "MultidimensionalDJ",
  rarity = 4,
  pos = { x = 8, y = 3 },
  soul_pos = { x = 9, y = 3 },
  atlas = 'jokers_atlas',
  cost = 20,
  unlocked = true,
  discovered = true,
  blueprint_compat = false,
  eternal_compat = true,

  calculate = function(self, card, context)
    if context.before then
      local eligible_cards = {}
      for i,joker in pairs(G.jokers.cards) do
        if joker == card then
          --sendDebugMessage("ended", "Gajooble")
          break
        elseif not SMODS.is_eternal(joker) then
          eligible_cards[#eligible_cards + 1] = joker
          --sendDebugMessage("added something", "Gajooble")
        end
      end
      if #eligible_cards ~= 0 then
        for i,joker in pairs(eligible_cards) do
          NewCard = create_card("Joker", G.jokers, (pseudorandom("possiblylegend") > 0.995), nil, true, true, nil, "random key")
          G.jokers.cards[i]:start_dissolve()
          NewCard:add_to_deck()
          NewCard:start_materialize()
          --table.insert(G.jokers.cards,NewCard,i)
          G.jokers.cards[i] = NewCard
          NewCard:set_card_area(G.jokers)
          G.jokers:set_ranks()
          G.jokers:align_cards()
        end
      end

      local eligible_cards = {}
      for i,consumeable in pairs(G.consumeables.cards) do
        if not SMODS.is_eternal(consumeable) then
          eligible_cards[#eligible_cards + 1] = consumeable
        end
      end
      if #eligible_cards ~= 0 then
        for i,consumeable in pairs(eligible_cards) do
          NewCard = create_card("Consumeables", G.consumeables, nil, nil, true, true, nil, "Different thing idk")
          G.consumeables.cards[i]:start_dissolve()
          NewCard:add_to_deck()
          NewCard:start_materialize()
          G.consumeables.cards[i] = NewCard
          NewCard:set_card_area(G.consumeables)
          G.consumeables:set_ranks()
          G.consumeables:align_cards()
        end
      end
      card:juice_up(1, 0.5)
    end
  end
}