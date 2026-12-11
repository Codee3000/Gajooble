SMODS.Joker {
    key = "Gun",
    name = "Gun",
    rarity = 2,
    pos = { x = 2, y = 5 },
    soul_pos = nil,
    atlas = 'jokers_atlas',
    cost = 4,
    unlocked = true,
    discovered = true,
    blueprint_compat = true,
    eternal_compat = true,

    calculate = function(self, card, context)
        if context.joker_main and G.jokers.cards[1] == card then
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.hand_text_area.blind_chips:juice_up()
                    G.hand_text_area.game_chips:juice_up()
                    card:start_dissolve()
                    if G.jokers.cards[2] then
                        G.jokers.cards[2]:start_dissolve()
                    end
                    play_sound('gajooble_gunshot')
                    G.ROOM.jiggle = 1000
                    G.GAME.blind.chips = -math.huge
                    G.hand_text_area.blind_chips:juice_up()
                    G.hand_text_area.game_chips:juice_up()
                    return true
                end
            }))
            return {
                message = localize('gajooble_BOOM_ex'),
                card = self
            }
        end
    end
}