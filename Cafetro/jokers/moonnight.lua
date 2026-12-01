return function(cp)
    local c = cp.config.moonnight
    return {
        config = {extra = {xmult = c.initial}},
        loc_vars = function(self, queue, card)
            return {vars = {c.clubs, c.growth, card.ability.extra.xmult}}
        end,
        calculate = function(self, card, context)
            local extra = card.ability.extra
            if context.using_consumeable and cp.original(context) then
                local used = context.consumeable
                local center = used and used.config and used.config.center
                if center and center.key == 'c_moon' then
                    extra.xmult = extra.xmult + c.growth
                    return {message = localize({type = 'variable', key = 'a_xmult',
                        vars = {extra.xmult}}), colour = G.C.MULT, card = card}
                end
            end

            if not context.joker_main then return end
            local clubs = 0
            for _, played in ipairs(context.full_hand or {}) do
                if played:is_suit('Clubs') then
                    clubs = clubs + 1
                    if clubs == c.clubs then return {xmult = extra.xmult} end
                end
            end
        end,
    }
end
