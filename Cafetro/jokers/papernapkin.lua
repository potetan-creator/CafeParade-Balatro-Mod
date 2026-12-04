return function(cp)
    local c = cp.config.papernapkin
    return {
        config = {extra = {mult = c.initial}},
        loc_vars = function(self, queue, card)
            return {vars = {c.growth, card.ability.extra.mult}}
        end,
        calculate = function(self, card, context)
            local extra = card.ability.extra
            if context.pre_discard and not context.hook and cp.original(context)
                and context.full_hand and #context.full_hand == 1 then
                extra.mult = extra.mult + c.growth
                return {message = localize({type = 'variable', key = 'a_mult',
                    vars = {extra.mult}}), colour = G.C.MULT, card = card}
            end
            if context.joker_main and extra.mult > 0 then
                return {mult = extra.mult}
            end
        end,
    }
end
