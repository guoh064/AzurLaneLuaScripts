slot0 = class("IslandProductCostHelper")

slot0.GetReducePercentInPlace = function(slot0, slot1_1)
	local slot5, slot11, slot12
	slot5 = 0

	for slot9, slot10 in ipairs(getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0):GetSkill():GetUnlockShipEffectIds()) do
		slot11 = pg.island_buff_template[slot10]

		if slot11.buff_type == IslandBuffType.SHIP_PRODUCT_POWER_COST then
			slot12 = slot11.type_use

			if underscore.any(slot12[1], function (slot0)
				return slot0 == slot1_1
			end) then
				slot5 = slot5 + slot12[2]
			end
		end
	end

	return slot5 * 0.01
end

return slot0
