return function(cp)
    local c = cp.config.ringorou
    return {
        loc_vars = function() return {vars = {c.chips}} end,
        calculate = function(self, card, context)
            local scored = context.other_card
            if context.individual and context.cardarea == G.play and scored
                and (scored:is_suit('Hearts') or scored:is_suit('Diamonds')) then
                return {chips = c.chips}
            end
        end,
    }
end
