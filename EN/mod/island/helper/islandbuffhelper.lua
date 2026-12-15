local slot0_0
slot0_0 = class("IslandBuffHelper")

slot0_0.GetAllBuffsByType = function(slot0, slot1)
	return table.mergeArray(slot0_0.GetShipBuffsByType(slot0, slot1), slot0_0.GetGlobalBuffsByType(slot1))
end

slot0_0.GetShipBuffsByType = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		for slot11, slot12 in ipairs(slot7:GetSkill():GetUnlockShipEffectIds()) do
			if pg.island_buff_template[slot12].buff_type == slot1 then
				table.insert(slot2, IslandShipStatus.New({
					isSkill = true,
					id = slot12
				}))
			end
		end

		slot2 = table.mergeArray(slot2, slot7:GetVaildStatusByType(slot1))
	end

	return slot2
end

slot0_0.GetGlobalBuffsByType = function(slot0)
	return getProxy(IslandProxy):GetIsland():GetGlobalBuffAgency():GetBuffsByType(slot0)
end

slot0_0.GetAllShipManageBuffs = function(slot0, slot1_1)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs({
		IslandBuffType.SHIP_MANAGE_SELL_PRICE,
		IslandBuffType.SHIP_MANAGE_SELL_NUM
	}) do
		slot3 = table.mergeArray(slot3, underscore.select(slot0_0.GetShipBuffsByType({
			slot0
		}, slot8), function (slot0)
			return table.contains(slot0:GetBuffEffect()[1], slot1_1)
		end))
	end

	return slot3
end

slot0_0.GetManageSellPriceBuffs = function(slot0, slot1_1)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs({
		IslandBuffType.SHIP_MANAGE_SELL_PRICE,
		IslandBuffType.GLOBAL_MANAGE_SELL_PRICE
	}) do
		slot3 = table.mergeArray(slot3, underscore.select(slot0_0.GetAllBuffsByType(slot0, slot8), function (slot0)
			return table.contains(slot0:GetBuffEffect()[1], slot1_1)
		end))
	end

	return slot3
end

slot0_0.GetManageSellNumBuffs = function(slot0, slot1_1)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs({
		IslandBuffType.SHIP_MANAGE_SELL_NUM,
		IslandBuffType.GLOBAL_MANAGE_SELL_NUM
	}) do
		slot3 = table.mergeArray(slot3, underscore.select(slot0_0.GetAllBuffsByType(slot0, slot8), function (slot0)
			return table.contains(slot0:GetBuffEffect()[1], slot1_1)
		end))
	end

	return slot3
end

slot0_0.GetManageStatus = function(slot0, slot1_1)
	local slot3
	slot3 = {}

	for slot7, slot8 in ipairs({
		IslandBuffType.SHIP_MANAGE_SELL_PRICE,
		IslandBuffType.SHIP_MANAGE_SELL_NUM
	}) do
		for slot12, slot13 in ipairs(slot0) do
			slot3 = table.mergeArray(slot3, underscore.select(slot13:GetVaildStatusByType(slot8), function (slot0)
				return table.contains(slot0:GetBuffEffect()[1], slot1_1)
			end))
		end
	end

	return slot3
end

return slot0_0
