slot0 = class("CheaterTavernHelper")

slot0.GetModelDataByViewData = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = pg.island_chara_template[slot0.ship_id].unit_id
	slot2 = slot0.skin_id
	slot2 = slot2 or 0

	if slot2 ~= 0 then
		if not pg.island_skin_template[slot2] then
			warning(slot2 .. "island_skin_template")
		end

		slot1 = pg.island_skin_template[slot2].model
		slot4 = slot0.color
		slot4 = slot4 or 0

		if slot4 ~= 0 then
			slot1 = pg.island_skin_colordiff_template[slot4].model
		end
	end

	slot3 = pg.island_unit_character[slot1]

	if not slot3 then
		warning(slot2 .. "island_skin_template")
	end

	return {
		model = slot3.model,
		animator = slot3.animator,
		unitId = slot1
	}
end

return slot0
