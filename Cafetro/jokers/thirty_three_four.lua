return function(cp)
    local c = cp.config.thirty_three_four
    return {
        loc_vars = function() return {vars = {c.chips, c.mult}} end,
        calculate = function(self, card, context)
            local scored = context.other_card
            if not context.individual or context.cardarea ~= G.play or not scored
                or scored.debuff or SMODS.has_no_rank(scored) then return end

            local rank = scored:get_id()
            if rank == 3 then return {chips = c.chips} end
            if rank == 4 then return {mult = c.mult} end
        end,
    }
end
