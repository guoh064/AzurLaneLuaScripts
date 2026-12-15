local slot0_0
slot0_0 = class("IslandIllustration", import("model.vo.BaseVO"))
slot0_0.TYPES = {
	NPC = 2,
	ITEM = 3,
	FISH = 4,
	CHAR = 1
}
slot0_0.STATUS = {
	UNLOCK = 3,
	LOCK = 1,
	CAN_UNLOCK = 2
}

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1
	slot0.configId = slot1
	slot0.status = slot0_0.STATUS.LOCK
	slot0.isTip = false
	slot0.basePoint = 0
	slot0.levelPoints = 0
	slot0.levelPointGotData = {}
	slot0.starPoints = 0
	slot0.starPointGotData = {}

	slot0:InitConfigData()
end

slot0_0.bindConfigTable = function(slot0)
	return pg.island_illustrated_guide
end

slot0_0.InitConfigData = function(slot0)
end

slot0_0.bindLinkConfigTable = function(slot0)
	local slot2
	slot2 = slot0:getConfig("type")

	return switch(slot2, {
		[slot0_0.TYPES.CHAR] = function ()
			return pg.island_chara_template
		end,
		[slot0_0.TYPES.NPC] = function ()
			return pg.island_unit_character
		end,
		[slot0_0.TYPES.ITEM] = function ()
			return pg.island_item_data_template
		end,
		[slot0_0.TYPES.FISH] = function ()
			return pg.island_fish
		end
	})
end

slot0_0.GetLinkConfigID = function(slot0)
	return slot0:getConfig("unlock_id")
end

slot0_0.getLinkConfigTable = function(slot0)
	slot1 = slot0:bindLinkConfigTable()

	assert(slot1, "should bindLinkConfigTable() first: " .. slot0.__cname)

	return slot1[slot0:GetLinkConfigID()]
end

slot0_0.getLinkConfig = function(slot0, slot1)
	local slot2
	slot2 = slot0:getLinkConfigTable()

	assert(slot2 ~= nil, "LinkConfig missed, type -" .. slot0.__cname .. " configId: " .. tostring(slot0.configId))

	return slot2[slot1]
end

slot0_0.GetName = function(slot0_1)
	local slot2
	slot2 = slot0_1:getConfig("type")

	return switch(slot2, {
		[slot0_0.TYPES.CHAR] = function ()
			return pg.island_unit_character[slot0_1:getLinkConfig("unit_id")].name
		end,
		[slot0_0.TYPES.NPC] = function ()
			return slot0_1:getLinkConfig("name")
		end,
		[slot0_0.TYPES.ITEM] = function ()
			return slot0_1:getLinkConfig("name")
		end,
		[slot0_0.TYPES.FISH] = function ()
			return slot0_1:getLinkConfig("name")
		end
	})
end

slot0_0.GetEnName = function(slot0_1)
	local slot2
	slot2 = slot0_1:getConfig("type")

	return switch(slot2, {
		[slot0_0.TYPES.CHAR] = function ()
			return pg.island_unit_character[slot0_1:getLinkConfig("unit_id")].english_name
		end,
		[slot0_0.TYPES.NPC] = function ()
			return slot0_1:getLinkConfig("english_name")
		end,
		[slot0_0.TYPES.ITEM] = function ()
			return ""
		end,
		[slot0_0.TYPES.FISH] = function ()
			return ""
		end
	})
end

slot0_0.GetDesc = function(slot0_1)
	local slot2
	slot2 = slot0_1:getConfig("type")

	return switch(slot2, {
		[slot0_0.TYPES.CHAR] = function ()
			return pg.island_unit_character[slot0_1:getLinkConfig("unit_id")].describe_illustrated_guid
		end,
		[slot0_0.TYPES.NPC] = function ()
			return slot0_1:getLinkConfig("describe_illustrated_guid")
		end,
		[slot0_0.TYPES.ITEM] = function ()
			return slot0_1:getLinkConfig("desc")
		end,
		[slot0_0.TYPES.FISH] = function ()
			return pg.island_item_data_template[slot0_1:getLinkConfig("item_id")].desc
		end
	})
end

slot0_0.GetIcon = function(slot0_1)
	local slot2
	slot2 = slot0_1:getConfig("type")

	return switch(slot2, {
		[slot0_0.TYPES.CHAR] = function ()
			return "ShipYardIcon/" .. IslandShip.StaticGetPrefab(slot0_1:GetLinkConfigID())
		end,
		[slot0_0.TYPES.NPC] = function ()
			return "island/IslandCharIcon/" .. slot0_1:getLinkConfig("rendering")
		end,
		[slot0_0.TYPES.ITEM] = function ()
			return "island/" .. slot0_1:getLinkConfig("icon")
		end,
		[slot0_0.TYPES.FISH] = function ()
			return "island/" .. pg.island_item_data_template[slot0_1:getLinkConfig("item_id")].icon
		end
	})
end

slot0_0.SetPointData = function(slot0, slot1)
	slot0.basePoint = slot1.base
	slot0.levelPoints = 0
	slot0.levelPointGotData = {}

	for slot5, slot6 in ipairs(slot1.lv_list) do
		slot0.levelPoints = slot0.levelPoints + slot6.value
		slot0.levelPointGotData[slot6.lv] = slot6.value
	end

	slot0.starPoints = 0
	slot0.starPointGotData = {}

	for slot5, slot6 in ipairs(slot1.star_list) do
		slot0.starPoints = slot0.starPoints + slot6.value
		slot0.starPointGotData[slot6.lv] = slot6.value
	end
end

slot0_0.SetStatus = function(slot0, slot1)
	slot0.status = slot1

	if slot0.status == slot0_0.STATUS.CAN_UNLOCK then
		slot0.isTip = true
	elseif slot0.status == slot0_0.STATUS.UNLOCK then
		slot0.basePoint = slot0:getConfig("collect_add")
	end
end

slot0_0.GetStatus = function(slot0)
	return slot0.status
end

slot0_0.CheckTip = function(slot0)
	slot0.isTip = slot0.status == slot0_0.STATUS.CAN_UNLOCK
end

slot0_0.IsTip = function(slot0)
	return slot0.isTip
end

slot0_0.GetPoints = function(slot0)
	return slot0.basePoint + slot0.levelPoints + slot0.starPoints
end

slot0_0.GetTypeAndLinkId = function(slot0)
	slot1 = pg.island_illustrated_guide[slot0]

	return slot1.type, slot1.unlock_id
end

return slot0_0
