local slot0_0
slot0_0 = class("Dorm3dFurniture", import("model.vo.BaseVO"))
slot0_0.TYPE = {
	SPECIAL = 99,
	FLOOR = 2,
	DECORATION = 3,
	BED = 4,
	TABLE = 6,
	COUCH = 5,
	WALLPAPER = 1
}
slot0_0.TYPE2NAME = {
	"dorm3d_furnitrue_type_wallpaper",
	"dorm3d_furnitrue_type_floor",
	"dorm3d_furnitrue_type_decoration",
	"dorm3d_furnitrue_type_bed",
	"dorm3d_furnitrue_type_couch",
	"dorm3d_furnitrue_type_table",
	[99.0] = "dorm3d_furnitrue_type_special"
}

slot0_0.bindConfigTable = function(slot0)
	return pg.dorm3d_furniture_template
end

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.slotId = slot0.slotId or 0
end

slot0_0.GetSlotID = function(slot0)
	return slot0.slotId
end

slot0_0.SetSlotID = function(slot0, slot1)
	slot0.slotId = slot1
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetRarity = function(slot0)
	return slot0:getConfig("rarity")
end

slot0_0.GetTargetSlots = function(slot0)
	return slot0:getConfig("target_slots")
end

slot0_0.GetTargetSlotID = function(slot0)
	slot1 = slot0:GetTargetSlots()[1]

	assert(slot1, "Missing Target Slot Dorm3dFurniture ID: " .. slot0:GetConfigID())

	return slot1
end

slot0_0.GetIcon = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.GetModel = function(slot0, slot1)
	local slot2
	if slot1 == 2 then
		slot2 = slot0:getConfig("model_night")

		if slot2 and slot2 ~= "" then
			return slot2
		end
	end

	return slot0:getConfig("model")
end

slot0_0.GetAcesses = function(slot0)
	local slot1
	slot1 = slot0:getConfig("acesses")

	if slot1 == nil or slot1 == "" then
		return {}
	end

	return slot1
end

slot0_0.GetShopID = function(slot0)
	return slot0:getConfig("shop_id")[1] or 0
end

slot0_0.IsValuable = function(slot0)
	return slot0:getConfig("is_exclusive") == 1
end

slot0_0.IsSpecial = function(slot0)
	return slot0:getConfig("is_special") == 1
end

slot0_0.CanRemove = function(slot0)
	return slot0:getConfig("can_remove") == 1
end

slot0_0.InShopTime = function(slot0)
	local slot1
	slot1 = slot0:GetShopID()

	if slot1 == 0 then
		return true
	end

	return pg.TimeMgr.GetInstance():inTime(ShopConst.GetShopConfig(slot1).time)
end

slot0_0.GetEndTime = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetShopID()

	if slot1 == 0 then
		return 0
	end

	slot2 = ShopConst.GetShopConfig(slot1)

	assert(slot2, "Missing shopCfg " .. (slot1 or "NIL"))

	slot3 = slot2.time

	if slot3 == "always" or slot3 == "stop" then
		return 0
	end

	return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot3[2])
end

slot0_0.NeedViewTip = function(slot0)
	local slot1
	slot1 = slot0 and {
		getProxy(ApartmentProxy):getRoom(slot0)
	}

	return underscore.any(slot1 or underscore.values(getProxy(ApartmentProxy).roomData), function (slot0)
		return underscore.any(slot0:GetFurnitures(), function (slot0)
			return Dorm3dFurniture.GetViewedFlag(slot0:GetConfigID()) == 0
		end)
	end)
end

slot0_0.NeedViewTipByFurnitureId = function(slot0)
	return Dorm3dFurniture.GetViewedFlag(slot0) == 0 and not (function (slot0)
		local slot2, slot3
		slot2 = getProxy(ApartmentProxy)
		slot3 = slot2
		slot2 = slot2.getRoom(slot3, pg.dorm3d_furniture_template[slot0].room_id)

		return slot2 and slot2:HasFurniture(slot0)
	end)(slot0)
end

slot0_0.GetViewedFlag = function(slot0)
	return PlayerPrefs.GetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dFurnitureViewed_" .. slot0, 0)
end

slot0_0.SetViewedFlag = function(slot0)
	if slot0_0.GetViewedFlag(slot0) > 0 then
		return
	end

	PlayerPrefs.SetInt(getProxy(PlayerProxy):getRawData().id .. "_dorm3dFurnitureViewed_" .. slot0, 1)
	PlayerPrefs.Save()

	return true
end

slot0_0.IsTimelimitShopTip = function(slot0)
	local slot1
	slot1 = slot0 and {
		getProxy(ApartmentProxy):getRoom(slot0)
	}

	return underscore.any(slot1 or underscore.values(getProxy(ApartmentProxy).roomData), function (slot0)
		return _.any(pg.dorm3d_furniture_template.get_id_list_by_room_id[slot0:GetConfigID()] or {}, function (slot0)
			local slot1
			slot1 = Dorm3dFurniture.New({
				configId = slot0
			})

			return slot1:GetEndTime() > 0 and slot1:InShopTime() and Dorm3dFurniture.GetViewedFlag(slot0) == 0
		end)
	end)
end

slot0_0.RecordLastTimelimitShopFurniture = function()
	local slot0, slot1, slot2_1
	slot0 = getProxy(PlayerProxy)
	slot0 = slot0:getRawData().id
	slot1 = PlayerPrefs.GetInt(slot0 .. "_dorm3dTimelimitFurniture", 0)
	slot2_1 = slot1

	underscore.each(underscore.values(getProxy(ApartmentProxy).roomData), function (slot0)
		_.each(pg.dorm3d_furniture_template.get_id_list_by_room_id[slot0:GetConfigID()] or {}, function (slot0)
			local slot1
			slot1 = Dorm3dFurniture.New({
				configId = slot0
			})

			if slot1:GetEndTime() > 0 and slot1:InShopTime() then
				slot2_1 = math.max(slot2_1, slot0)
			end
		end)
	end)

	if slot2_1 <= slot1 then
		return
	end

	PlayerPrefs.SetInt(slot0 .. "_dorm3dTimelimitFurniture", slot2_1)
	PlayerPrefs.Save()
end

slot0_0.IsOnceTimelimitShopTip = function()
	local slot0, slot1_1
	slot0 = getProxy(PlayerProxy)
	slot1_1 = PlayerPrefs.GetInt(slot0:getRawData().id .. "_dorm3dTimelimitFurniture", 0)

	return underscore.any(underscore.values(getProxy(ApartmentProxy).roomData), function (slot0)
		local slot1_2
		slot1_2 = slot0:GetFurnitures()

		return _.any(pg.dorm3d_furniture_template.get_id_list_by_room_id[slot0:GetConfigID()] or {}, function (slot0_3)
			local slot1
			if slot0_3 <= slot1_1 then
				return
			end

			slot1 = Dorm3dFurniture.New({
				configId = slot0_3
			})

			return slot1:GetEndTime() > 0 and slot1:InShopTime() and not _.detect(slot1_2, function (slot0)
				return slot0:GetConfigID() == slot0_3
			end)
		end)
	end)
end

return slot0_0
