local slot0_0
slot0_0 = class("MallUtil")
slot0_0.FLOOR_RANK = {
	CLOSE = 4,
	S = 1,
	A = 2,
	B = 3
}
slot0_0.RANK2NAME = {
	[slot0_0.FLOOR_RANK.S] = i18n("mall_rank_s"),
	[slot0_0.FLOOR_RANK.A] = i18n("mall_rank_a"),
	[slot0_0.FLOOR_RANK.B] = i18n("mall_rank_b"),
	[slot0_0.FLOOR_RANK.CLOSE] = i18n("mall_rank_close")
}

slot0_0.GetFloorRank = function(slot0, slot1)
	local slot2
	slot2 = slot0 / slot1

	if slot2 <= 0 then
		return slot0_0.FLOOR_RANK.CLOSE
	end

	if slot2 >= 1.5 then
		return slot0_0.FLOOR_RANK.S
	end

	if slot2 >= 1 and slot2 < 1.5 then
		return slot0_0.FLOOR_RANK.A
	end

	return slot0_0.FLOOR_RANK.B
end

slot0_0.GetFloorFactor = function(slot0)
	local slot1
	slot1 = pg.gameset.activity_mall_profit_factor.description

	for slot5, slot6 in ipairs(slot1) do
		if slot0 == slot1[1] then
			return slot6[2]
		end
	end

	return slot1[#slot1][2]
end

return slot0_0
