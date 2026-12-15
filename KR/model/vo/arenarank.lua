local slot0_0
slot0_0 = class("Arenarank", import(".PlayerAttire"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.id = slot1.id
	slot0.level = slot1.level
	slot0.name = slot1.name
	slot0.score = slot1.score or 0
	slot0.score = slot0.score + SeasonInfo.INIT_POINT
	slot0.rank = slot1.rank or 0
end

slot0_0.getPainting = function(slot0)
	local slot1, slot3
	slot1 = pg.ship_skin_template[slot0.skinId]
	slot2 = nil

	if slot1 then
		if not HXSet.isHx() then
			slot2 = slot1.painting
		else
			slot3 = slot1.painting_hx
			slot2 = slot3 ~= "" and slot1.painting_hx or slot1.painting
		end
	end

	return slot2 or "unknown"
end

slot0_0.setRank = function(slot0, slot1)
	slot0.rank = slot1
end

return slot0_0
