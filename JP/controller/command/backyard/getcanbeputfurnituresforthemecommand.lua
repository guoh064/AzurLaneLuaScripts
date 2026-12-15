local slot0_0
slot0_0 = class("GetCanBePutFurnituresForThemeCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9
	slot2 = slot1:getBody()
	slot3 = slot2.theme
	slot4 = slot2.callback
	slot5 = getProxy(DormProxy).floor
	slot6 = slot0_0.GetAllFloorFurnitures()

	if slot3:IsOccupyed(slot6, slot5) then
		slot8 = slot3:GetUsableFurnituresForFloor(slot6, slot5)

		slot0_0.SortListForPut(slot8)

		if slot4 then
			slot4(false, slot8)
		end
	else
		slot9 = {}

		for slot13, slot14 in pairs(Clone(slot3:GetAllFurniture())) do
			table.insert(slot9, slot14)
		end

		slot0_0.SortListForPut(slot9)

		if slot4 then
			slot4(true, slot9)
		end
	end
end

slot0_0.GetAllFloorFurnitures = function()
	local slot0
	slot0 = {}

	slot0_0.GetCurrFloorHouse(slot0)
	slot0_0.GetOtherFloorHouse(slot0)

	return slot0
end

slot0_0.GetCurrFloorHouse = function(slot0)
	for slot5, slot6 in pairs(_courtyard:GetController():GetStoreyData()) do
		slot0[slot6.id] = slot0_0.StoreyFurniture2ThemeFurniture(slot6)
	end
end

slot0_0.StoreyFurniture2ThemeFurniture = function(slot0)
	local slot1, slot3, slot7
	slot1 = {}

	for slot5, slot6 in pairs(slot0.child) do
		slot7 = tonumber(slot5)
		slot1[slot7] = {
			x = slot6.x,
			y = slot6.y
		}
	end

	slot3 = {
		id = tonumber(slot0.id),
		configId = slot0.configId or tonumber(slot0.id),
		position = slot0.position,
		dir = slot0.dir,
		child = slot1,
		parent = tonumber(slot0.parent) or 0,
		floor = slot0.floor
	}

	return BackyardThemeFurniture.New(slot3)
end

slot0_0.GetOtherFloorHouse = function(slot0)
	for slot5, slot6 in pairs(slot0_0.GetFurnitureInOtherFloor(getProxy(DormProxy).floor)) do
		slot0[slot6.id] = slot6
	end
end

slot0_0.GetFurnitureInOtherFloor = function(slot0)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(getProxy(DormProxy):getRawData():GetThemeList()) do
		if slot0 ~= slot6 then
			for slot11, slot12 in pairs(slot7:GetAllFurniture()) do
				slot2[slot11] = slot12
			end
		end
	end

	return slot2
end

slot0_0.IsUsing = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = {}

	slot0_0.GetCurrFloorHouse(slot1)
	slot0_0.GetOtherFloorHouse(slot2)

	return slot0.id ~= "" and (slot0:IsUsing(slot1) or slot0:IsUsing(slot2))
end

slot0_0.SortListForPut = function(slot0)
	local slot1_1
	slot1_1 = pg.furniture_data_template

	table.sort(slot0, function (slot0, slot1)
		local slot4, slot5, slot6, slot7
		if (slot0.parent ~= 0 and 1 or 0) == (slot1.parent ~= 0 and 1 or 0) then
			slot4 = slot1_1[slot0.id] and slot1_1[slot0.id].type == Furniture.TYPE_STAGE and 1 or 0
			slot5 = slot1_1[slot1.id] and slot1_1[slot1.id].type == Furniture.TYPE_STAGE and 1 or 0

			if slot4 == slot5 then
				slot6 = table.getCount(slot0.child or {})
				slot7 = table.getCount(slot1.child or {})

				if slot6 == slot7 then
					return slot0.id < slot0.id
				else
					return slot7 < slot6
				end
			else
				return slot5 < slot4
			end
		else
			return slot0.parent < slot1.parent
		end
	end)
end

return slot0_0
