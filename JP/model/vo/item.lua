local slot0_0, slot1_0
slot0_0 = class("Item", import(".BaseVO"))
slot0_0.REVERT_EQUIPMENT_ID = 15007
slot0_0.COMMANDER_QUICKLY_TOOL_ID = 20010
slot0_0.QUICK_TASK_PASS_TICKET_ID = 15013
slot0_0.DOA_SELECT_CHAR_ID = 70144
slot0_0.INVISIBLE_TYPE = {
	[0] = true,
	[9.0] = true
}
slot0_0.PUZZLA_TYPE = 0
slot0_0.EQUIPMENT_BOX_TYPE_5 = 5
slot0_0.DESIGN_TYPE = 9
slot0_0.LESSON_TYPE = 10
slot0_0.EQUIPMENT_SKIN_BOX = 11
slot0_0.BLUEPRINT_TYPE = 12
slot0_0.ASSIGNED_TYPE = 13
slot0_0.GOLD_BOX_TYPE = 14
slot0_0.OIL_BOX_TYPE = 15
slot0_0.EQUIPMENT_ASSIGNED_TYPE = 16
slot0_0.GIFT_BOX = 17
slot0_0.TEC_SPEEDUP_TYPE = 18
slot0_0.SPECIAL_OPERATION_TICKET = 19
slot0_0.GUILD_OPENABLE = 20
slot0_0.INVITATION_TYPE = 21
slot0_0.EXP_BOOK_TYPE = 22
slot0_0.LOVE_LETTER_TYPE = 23
slot0_0.SPWEAPON_MATERIAL_TYPE = 24
slot0_0.METALESSON_TYPE = 25
slot0_0.SKIN_ASSIGNED_TYPE = 26
slot0_0.MESH_SKIN_ASSIGNED_TYPE = 27
slot0_0.SHIP_GIFT = 50

slot0_0.Ctor = function(slot0, slot1)
	assert(not slot1.type or slot1.type == DROP_TYPE_VITEM or slot1.type == DROP_TYPE_ITEM)

	slot0.id = slot1.id
	slot0.configId = slot0.id
	slot0.count = slot1.count
	slot0.name = slot1.name
	slot0.extra = slot1.extra

	slot0:InitConfig()
end

slot0_0.CanOpen = function(slot0)
	local slot1
	slot1 = slot0:getConfig("type")

	return slot1 == slot0_0.EQUIPMENT_BOX_TYPE_5 or slot1 == slot0_0.EQUIPMENT_SKIN_BOX or slot1 == slot0_0.GOLD_BOX_TYPE or slot1 == slot0_0.OIL_BOX_TYPE or slot1 == slot0_0.GIFT_BOX or slot1 == slot0_0.GUILD_OPENABLE
end

slot0_0.IsShipExpType = function(slot0)
	return slot0:getConfig("type") == slot0_0.EXP_BOOK_TYPE
end

slot0_0.getConfigData = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = {
		pg.item_virtual_data_statistics,
		pg.item_data_statistics
	}
	slot2 = nil

	if underscore.any(slot1_1, function (slot0)
		return slot0[slot0_1] ~= nil
	end) then
		slot2 = setmetatable({}, {
			__index = function (slot0, slot1)
				for slot5, slot6 in ipairs(slot1_1) do
					if slot6[slot0_1] and slot6[slot0_1][slot1] ~= nil then
						slot0[slot1] = slot6[slot0_1][slot1]

						return slot0[slot1]
					end
				end
			end
		})
	end

	return slot2
end

slot0_0.InitConfig = function(slot0)
	slot0.cfg = slot0_0.getConfigData(slot0.configId)

	assert(slot0.cfg, string.format("without item config from id_%d", slot0.id))
end

slot0_0.getConfigTable = function(slot0)
	return slot0.cfg
end

slot0_0.CanInBag = function(slot0)
	return tobool(pg.item_data_statistics[slot0])
end

slot0_0.couldSell = function(slot0)
	return table.getCount(slot0:getConfig("price")) > 0
end

slot0_0.GetPrice = function(slot0)
	if slot0:couldSell() then
		return slot0:getConfig("price")
	else
		return nil
	end
end

slot0_0.isEnough = function(slot0, slot1)
	return slot1 <= slot0.count
end

slot0_0.consume = function(slot0, slot1)
	slot0.count = slot0.count - slot1
end

slot0_0.isDesignDrawing = function(slot0)
	return slot0:getConfig("type") == 9
end

slot0_0.isVirtualItem = function(slot0)
	return slot0:getConfig("type") == 0
end

slot0_0.isEquipmentSkinBox = function(slot0)
	return slot0:getConfig("type") == slot0_0.EQUIPMENT_SKIN_BOX
end

slot0_0.isBluePrintType = function(slot0)
	return slot0:getConfig("type") == slot0_0.BLUEPRINT_TYPE
end

slot0_0.isTecSpeedUpType = function(slot0)
	return slot0:getConfig("type") == slot0_0.TEC_SPEEDUP_TYPE
end

slot0_0.IsMaxCnt = function(slot0)
	return slot0:getConfig("max_num") <= slot0.count
end

slot0_0.IsDoaSelectCharItem = function(slot0)
	return slot0.id == slot0_0.DOA_SELECT_CHAR_ID
end

slot0_0.IsExpired = function(slot0)
	local slot1
	if slot0:IsExchangeSkinType() then
		slot1 = pg.item_data_limted[slot0.id]

		if not slot1 then
			return false
		end

		return not getProxy(ActivityProxy):IsActivityNotEnd(slot1.acticity_id)
	else
		return false
	end
end

slot0_0.getConfig = function(slot0, slot1)
	local slot2, slot3, slot5
	if slot1 == "display" then
		slot2 = slot0_0.super.getConfig(slot0, "combination_display")

		if slot2 and #slot2 > 0 then
			return slot0:CombinationDisplay(slot2)
		end
	end

	if slot0_0.super.getConfig(slot0, "type") == slot0_0.MESH_SKIN_ASSIGNED_TYPE and slot1 == "usage_arg" then
		slot3 = getProxy(ShipSkinProxy):GetAllCanPurchaseMeshImageSkins()

		assert(pg.item_data_limted[slot0.id], string.format("item_data_limted not found for id %d", slot0.id))

		return {
			pg.item_data_limted[slot0.id].acticity_id,
			slot3,
			{},
			0,
			0
		}
	elseif slot1 == "usage_arg" and slot0:IsVItemSkinCoupon() then
		slot3 = slot0:getConfig("link_id")
		slot5 = {}

		for slot9, slot10 in ipairs(pg.activity_event_shop_discount[slot3].shop_list) do
			if pg.shop_template[slot10] then
				table.insert(slot5, pg.shop_template[slot10].effect_args[1])
			end
		end

		return {
			slot3,
			slot5,
			{},
			0,
			0
		}
	end

	return slot0_0.super.getConfig(slot0, slot1)
end

slot0_0.IsVItemSkinCoupon = function(slot0)
	return slot0:getConfig("type") == Item.PUZZLA_TYPE and slot0:getConfig("virtual_type") == VIRTUAL_DROP_TYPE_SKIN_COUPON
end

slot0_0.StaticCombinationDisplay = function(slot0)
	return i18n("skin_gift_desc", table.concat(_.map(slot0, function (slot0)
		local slot1, slot2, slot4, slot5, slot6, slot7, slot3_2
		slot1 = string.format("%0.2f", slot0[2] / 100)
		slot2 = ShipSkin.New({
			id = slot0[1]
		})
		slot3_2 = {}

		for slot7, slot8 in ipairs(getGameset("random_skin_tag")[2]) do
			slot3_2[slot8[1]] = slot8[2]
		end

		slot4 = underscore(slot2:getConfig("tag")):chain():filter(function (slot0)
			return slot3_2[slot0]
		end):map(function (slot0)
			return slot3_2[slot0]
		end):value()
		slot5 = #slot4 > 0 and string.format("（<color=#92fc63>%s</color>）", table.concat(slot4, " ")) or ""
		slot6 = i18n("random_skin_list_item_desc_label")
		slot7 = ""

		if slot2:ExistReward() then
			slot7 = i18n("word_show_extra_reward_at_fudai_dialog", slot2:GetRewardListDesc())
		end

		return "\n（<color=#92fc63>" .. slot1 .. "%%</color>）" .. slot2.shipName .. slot6 .. slot2.skinName .. slot5 .. slot7
	end), ";"))
end

slot0_0.CombinationDisplay = function(slot0, slot1)
	return slot0_0.StaticCombinationDisplay(slot1)
end

slot0_0.InTimeLimitSkinAssigned = function(slot0)
	local slot1
	slot1 = Item.New({
		id = slot0
	})

	if not slot0_0.StaticIsExchangeSkinType(slot1:getConfig("type"), slot1:getConfig("virtual_type")) then
		return false
	end

	return getProxy(ActivityProxy):IsActivityNotEnd(slot1:getConfig("usage_arg")[1])
end

slot0_0.GetValidSkinList = function(slot0)
	local slot1
	assert(slot0_0.StaticIsExchangeSkinType(slot0:getConfig("type"), slot0:getConfig("virtual_type")))

	slot1 = slot0:getConfig("usage_arg")

	if Item.InTimeLimitSkinAssigned(slot0.id) then
		return table.mergeArray(slot1[2], slot1[3], true)
	else
		return underscore.to_array(slot1[3])
	end
end

slot0_0.IsOwningAllCurrentSkins = function(slot0)
	local slot1_1
	assert(slot0_0.StaticIsExchangeSkinType(slot0:getConfig("type"), slot0:getConfig("virtual_type")))

	slot1_1 = getProxy(ShipSkinProxy)

	return underscore.all(slot0:GetValidSkinList(), function (slot0)
		return slot1_1:hasNonLimitSkin(slot0)
	end)
end

slot0_0.IsAllSkinOwner = function(slot0)
	local slot1
	slot1 = slot0:getConfig("type")

	assert(slot0_0.StaticIsExchangeSkinType(slot1, slot0:getConfig("virtual_type")))

	if slot1 == Item.MESH_SKIN_ASSIGNED_TYPE then
		return false
	end

	return slot0:IsOwningAllCurrentSkins()
end

slot0_0.StaticIsExchangeSkinType = function(slot0, slot1)
	return slot0 == Item.SKIN_ASSIGNED_TYPE or slot0 == Item.MESH_SKIN_ASSIGNED_TYPE or slot0 == Item.PUZZLA_TYPE and slot1 == VIRTUAL_DROP_TYPE_SKIN_COUPON
end

slot0_0.IsExchangeSkinType = function(slot0)
	return slot0_0.StaticIsExchangeSkinType(slot0:getConfig("type"), slot0:getConfig("virtual_type"))
end

slot0_0.GetOverflowCheckItems = function(slot0, slot1_1)
	local slot3, slot4, slot5, slot2_1
	slot1_1 = slot1_1 or 1
	slot2_1 = {}

	if slot0:getConfig("usage") == ItemUsage.DROP_TEMPLATE then
		slot3, slot4, slot5 = unpack(slot0:getConfig("usage_arg"))

		if slot4 > 0 then
			table.insert(slot2_1, {
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResGold,
				count = slot4 * slot1_1
			})
		end

		if slot5 > 0 then
			table.insert(slot2_1, {
				type = DROP_TYPE_RESOURCE,
				id = PlayerConst.ResOil,
				count = slot5 * slot1_1
			})
		end
	end

	slot4 = slot0:getConfig("type")

	switch(slot4, {
		[Item.EQUIPMENT_BOX_TYPE_5] = function ()
			table.insert(slot2_1, {
				type = DROP_TYPE_EQUIP,
				id = EQUIP_OCCUPATION_ID,
				count = slot1_1
			})
		end,
		[Item.EQUIPMENT_ASSIGNED_TYPE] = function ()
			table.insert(slot2_1, {
				type = DROP_TYPE_EQUIP,
				id = EQUIP_OCCUPATION_ID,
				count = slot1_1
			})
		end
	})
	underscore.map(slot2_1, function (slot0)
		return Drop.New(slot0)
	end)

	return slot2_1
end

slot0_0.IsSkinShopDiscountType = function(slot0)
	return slot0:getConfig("usage") == ItemUsage.SKIN_SHOP_DISCOUNT
end

slot0_0.IsExclusiveDiscountType = function(slot0)
	return slot0:getConfig("usage") == ItemUsage.USAGE_SHOP_DISCOUNT
end

slot0_0.IsSkinExperienceType = function(slot0)
	return slot0:getConfig("usage") == ItemUsage.USAGE_SKIN_EXP
end

slot0_0.IsMeshImageSkinExchangeType = function(slot0)
	return slot0:getConfig("usage") == ItemUsage.MESH_IMAGE_SKIN_EXCHANGE
end

slot0_0.GetDiscount = function(slot0)
	if slot0:IsExclusiveDiscountType() then
		return slot0:getConfig("usage_arg")[2] or 0
	end
end

slot0_0.CanUseForShop = function(slot0, slot1)
	local slot2, slot3
	if slot0:IsSkinShopDiscountType() then
		slot2 = slot0:getConfig("usage_arg")

		if not slot2 or type(slot2) ~= "table" then
			return false
		end

		slot3 = slot2[1]
		slot3 = slot3 or {}

		return #slot3 == 1 and slot3[1] == 0 or table.contains(slot3, slot1)
	elseif slot0:IsSkinExperienceType() then
		slot2 = slot0:getConfig("usage_arg")

		if not slot2 or type(slot2) ~= "table" then
			return false
		end

		return (slot2[1] or -1) == slot1
	elseif slot0:IsExclusiveDiscountType() then
		slot2 = slot0:getConfig("usage_arg")[1]

		if not slot2 or type(slot2) ~= "table" then
			return false
		end

		return (slot2[1] or -1) == slot1
	end

	return false
end

slot0_0.GetConsumeForSkinShopDiscount = function(slot0, slot1)
	if slot0:IsSkinShopDiscountType() or slot0:IsExclusiveDiscountType() and slot0:CanUseForShop(slot1) then
		slot4 = Goods.Create({
			shop_id = slot1
		}, Goods.TYPE_SKIN)

		return math.max(0, slot4:GetPrice() - (pg.item_data_statistics[slot0.configId].usage_arg[2] or 0)), slot4:getConfig("resource_type")
	else
		return 0
	end
end

slot0_0.getName = function(slot0)
	return slot0.name or slot0:getConfig("name")
end

slot0_0.getIcon = function(slot0)
	return slot0:getConfig("Icon")
end

slot1_0 = nil

slot0_0.IsLoveLetterCheckItem = function(slot0)
	local slot6, slot7
	if not slot1_0 then
		slot1_0 = {}

		for slot4, slot5 in ipairs(getGameset("loveletter_item_old_year")[2]) do
			slot6, slot7 = unpack(slot5)
			slot1_0[slot6] = underscore.flatten({
				slot7
			})
		end

		for slot4, slot5 in ipairs(pg.loveletter_2018_2021.all) do
			slot1_0[slot5] = {
				pg.loveletter_2018_2021[slot5].year
			}
		end
	end

	return slot1_0[slot0]
end

slot0_0.IsRepairLoveLetterItem = function(slot0)
	for slot4, slot5 in ipairs(getGameset("loveletter2018_item")[2]) do
		if slot0.id == slot5 then
			return true
		end
	end

	return false
end

return slot0_0
