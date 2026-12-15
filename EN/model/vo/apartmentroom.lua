local slot0_0
slot0_0 = class("ApartmentRoom", import(".BaseVO"))

slot0_0.Ctor = function(slot0_1, slot1)
	local slot2, slot3
	slot0_1.id = slot1.id
	slot0_1.configId = slot0_1.id
	slot0_1.unlockCharacter = {}
	slot2 = ipairs
	slot3 = slot1.ships or {}

	for slot5, slot6 in slot2(slot3) do
		slot0_1.unlockCharacter[slot6] = true
	end

	slot0_1.furnitures = {}

	table.Ipairs(slot1.furnitures or {}, function (slot0, slot1)
		slot0_1.furnitures[slot0] = Dorm3dFurniture.New({
			configId = slot1.furniture_id,
			slotId = slot1.slot_id
		})
	end)

	slot0_1.slotDic = {}

	table.Ipairs(slot0_1:GetSlotIDList(), function (slot0, slot1)
		slot0_1.slotDic[slot1] = Dorm3dFurnitureSlot.New({
			configId = slot1
		})
	end)

	slot0_1.zoneDic = {}

	table.Ipairs(slot0_1:GetZoneIDList(), function (slot0, slot1)
		local slot2
		slot2 = Dorm3dZone.New({
			configId = slot1
		})
		slot0_1.zoneDic[slot2:GetWatchCameraName()] = slot2

		slot2:SetSlots(_.map(slot2:GetSlotIDList(), function (slot0)
			return slot0_1.slotDic[slot0]
		end))
	end)
	slot0_1:UpdateFurnitureReplaceConfig()

	slot0_1.cameraZones = _.map(slot0_1:GetCameraZoneIDList(), function (slot0)
		return Dorm3dCameraZone.New({
			configId = slot0
		})
	end)
	slot0_1.collectItemDic = {}
	slot2 = ipairs
	slot3 = slot1.collections or {}

	for slot5, slot6 in slot2(slot3) do
		slot0_1.collectItemDic[slot6] = true
	end

	slot0_1.shipArAnimationDic = {}
	slot2 = slot0_1:getConfig("ar_anim")

	if slot2 then
		for slot6, slot7 in ipairs(slot2) do
			slot0_1.shipArAnimationDic[slot7[1]] = _.map(slot7[2], function (slot0)
				return Dorm3dCameraAnim.New({
					configId = slot0
				})
			end)
		end
	end
end

slot0_0.bindConfigTable = function(slot0)
	return pg.dorm3d_rooms
end

slot0_0.getDownloadBelongList = function(slot0)
	local slot1, slot2
	slot1 = string.lower(slot0:getConfig("resource_name"))
	slot2 = slot0:getConfig("type")

	if slot2 == 1 then
		return {
			"room_" .. slot1,
			"common"
		}
	elseif slot2 == 2 then
		return {
			"room_" .. slot1,
			"apartment_" .. slot1,
			"common"
		}
	else
		assert(false, "without room type:" .. slot2)
	end
end

slot0_0.getDownloadNameList = function(slot0)
	local slot2
	slot1 = DormGroupConst.GetDownloadResourceDic()
	slot2 = {}

	for slot6, slot7 in ipairs(slot0:getDownloadBelongList()) do
		table.insertto(slot2, slot1[slot7] or {})
	end

	return slot2
end

slot0_0.needDownload = function(slot0)
	local slot7
	slot1 = DormGroupConst.GetDownloadResourceDic()

	for slot5, slot6 in ipairs(slot0:getDownloadBelongList()) do
		slot7 = slot1[slot6]

		if slot7 and #slot7 > 0 then
			return true
		end
	end

	return false
end

slot0_0.getDownloadNeedSize = function(slot0)
	slot1, slot2 = DormGroupConst.CalcDormListSize(slot0:getDownloadNameList())

	return slot1, slot2
end

slot0_0.getState = function(slot0)
	if DormGroupConst.DormDownloadLock and DormGroupConst.DormDownloadLock.roomId == slot0.configId then
		return "loading"
	elseif slot0:needDownload() then
		return "download"
	else
		return "complete"
	end
end

slot0_0.isPersonalRoom = function(slot0)
	return slot0:getConfig("type") == 2
end

slot0_0.getPersonalGroupId = function(slot0)
	assert(slot0:isPersonalRoom())

	return slot0:getConfig("character")[1]
end

slot0_0.getInviteList = function(slot0)
	return table.mergeArray(slot0:getConfig("character"), slot0:getConfig("character_pay"))
end

slot0_0.getInteractRange = function(slot0)
	slot1, slot2 = unpack(slot0:getConfig("character_range"))

	return slot1, slot2 or slot1
end

slot0_0.getRoomName = function(slot0)
	return slot0:getConfig("room")
end

slot0_0.GetZoneIDList = function(slot0)
	return pg.dorm3d_zone_template.get_id_list_by_room_id[slot0.configId] or {}
end

slot0_0.GetSlotIDList = function(slot0)
	return pg.dorm3d_furniture_slot_template.get_id_list_by_room_id[slot0.configId] or {}
end

slot0_0.GetFurnitureZoneIDList = function(slot0)
	return slot0:getConfig("furniture_zones")
end

slot0_0.GetCameraZoneIDList = function(slot0)
	return pg.dorm3d_camera_zone_template.get_id_list_by_room_id[slot0.configId] or {}
end

slot0_0.GetZones = function(slot0)
	local slot1
	slot1 = underscore(slot0.zoneDic):chain():values()

	return slot1:sort(CompareFuncs({
		function (slot0)
			return slot0.configId
		end
	})):value()
end

slot0_0.GetFurnitureZones = function(slot0_1)
	return underscore.map(slot0_1:GetFurnitureZoneIDList(), function (slot0_2)
		return table.Find(slot0_1.zoneDic, function (slot0, slot1)
			return slot1:GetConfigID() == slot0_2
		end)
	end)
end

slot0_0.GetCameraZones = function(slot0)
	return slot0.cameraZones
end

slot0_0.GetSlots = function(slot0)
	local slot1
	slot1 = underscore(slot0.slotDic):chain():values()

	return slot1:sort(CompareFuncs({
		function (slot0)
			return slot0.configId
		end
	})):value()
end

slot0_0.GetFurnitureIDList = function(slot0)
	return pg.dorm3d_furniture_template.get_id_list_by_room_id[slot0.configId]
end

slot0_0.GetFurnitures = function(slot0)
	return slot0.furnitures
end

slot0_0.HasFurniture = function(slot0, slot1_1)
	return _.any(slot0.furnitures, function (slot0)
		return slot0:GetConfigID() == slot1_1
	end)
end

slot0_0.AddFurnitureByID = function(slot0, slot1)
	table.insert(slot0.furnitures, Dorm3dFurniture.New({
		configId = slot1
	}))
end

slot0_0.ReplaceFurnitures = function(slot0_1, slot1)
	_.each(slot1, function (slot0)
		slot0_1:ReplaceFurniture(slot0.slotId, slot0.furnitureId)
	end)
	slot0_1:UpdateFurnitureReplaceConfig()
end

slot0_0.ReplaceFurniture = function(slot0, slot1_1, slot2_1)
	local slot3
	if slot1_1 > 0 then
		slot3 = _.detect(slot0.furnitures, function (slot0)
			return slot0:GetSlotID() == slot1_1
		end)

		if slot3 then
			slot3:SetSlotID(0)
		end
	end

	if slot2_1 > 0 then
		slot3 = _.detect(slot0.furnitures, function (slot0)
			return slot0:GetConfigID() == slot2_1 and slot0:GetSlotID() == 0
		end)

		if slot3 then
			slot3:SetSlotID(slot1_1)
		end
	end
end

slot0_0.IsFurnitureSetIn = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.furnitures) do
		if slot6:GetConfigID() == slot1 and slot6.slotId > 0 then
			return true
		end
	end

	return false
end

slot0_0.UpdateFurnitureReplaceConfig = function(slot0)
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.furnitures) do
		if slot6.slotId ~= 0 then
			slot1[slot6.slotId] = slot6
		end
	end
end

slot0_0.ITEM_LOCK = 0
slot0_0.ITEM_UNLOCK = 1
slot0_0.ITEM_ACTIVE = 2
slot0_0.ITEM_FIRST = 3

slot0_0.getTriggerableCollectItemDic = function(slot0, slot1)
	local slot2, slot3, slot4, slot8
	slot2 = {}
	slot3 = ipairs
	slot4 = pg.dorm3d_collection_template.get_id_list_by_room_id[slot0.configId] or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = pg.dorm3d_collection_template[slot7]

		if slot8.time ~= 0 and slot8.time ~= slot1 or not ApartmentProxy.CheckUnlockConfig(slot8.unlock) then
			slot2[slot7] = slot0_0.ITEM_LOCK
		elseif slot0.collectItemDic[slot7] then
			slot2[slot7] = slot0_0.ITEM_ACTIVE
		else
			slot2[slot7] = slot0_0.ITEM_FIRST
		end
	end

	return slot2
end

slot0_0.getNormalZoneNames = function(slot0)
	return underscore(slot0.zoneDic):chain():values():select(function (slot0)
		return not slot0:IsGlobal()
	end):map(function (slot0)
		return slot0:GetWatchCameraName()
	end):value()
end

slot0_0.getZoneConfig = function(slot0, slot1, slot2)
	return slot0.zoneDic[slot1]:getConfig(slot2)
end

slot0_0.getApartmentZoneConfig = function(slot0, slot1, slot2, slot3)
	return Apartment.getGroupConfig(slot3, slot0:getZoneConfig(slot1, slot2))
end

slot0_0.getAllARAnimationListByShip = function(slot0, slot1)
	return slot0.shipArAnimationDic[slot1]
end

slot0_0.getMiniGames = function(slot0)
	return underscore.rest(pg.dorm3d_minigame.get_id_list_by_room_id[slot0.configId] or {}, 1)
end

slot0_0.unlockAllInvite = function(slot0)
	slot4 = "character_pay"

	for slot4, slot5 in ipairs(slot0:getConfig(slot4)) do
		if not slot0.unlockCharacter[slot5] then
			return false
		end
	end

	return true
end

slot0_0.GetAllTouchIDByZone = function(slot0, slot1, slot2)
	local slot3, slot4, slot10, slot11, slot12
	slot3 = {}
	slot4 = slot0:getApartmentZoneConfig(slot1, "touch_id", slot2)

	if slot4 then
		table.insert(slot3, {
			touchId = slot4
		})
	end

	for slot8, slot9 in pairs(slot0.furnitures) do
		if slot9:GetSlotID() > 0 then
			slot10 = slot0.slotDic[slot9:GetSlotID()]

			if slot10 and pg.dorm3d_zone_template[slot10:GetZoneID()].watch_camera == slot1 then
				slot11 = slot9:GetName()
				slot12 = Apartment.getGroupConfig(slot2, slot9:getConfig("touch_id"))

				if slot11 and slot12 then
					table.insert(slot3, {
						touchId = slot12,
						furnitureName = slot11
					})
				end
			end
		end
	end

	return slot3
end

return slot0_0
