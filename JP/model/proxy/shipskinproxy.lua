local slot0_0
slot0_0 = class("ShipSkinProxy", import(".NetProxy"))
slot0_0.SHIP_SKINS_UPDATE = "ship skins update"
slot0_0.SHIP_SKIN_EXPIRED = "ship skin expired"
slot0_0.FORBIDDEN_TYPE_HIDE = 0
slot0_0.FORBIDDEN_TYPE_SHOW = 1
slot0_0.FORBIDDEN_OVERWRITE_TYPE_TIME = 1
slot0_0.FORBIDDEN_OVERWRITE_TYPE_STOP = 2

slot0_0.timeCall = function(slot0_1)
	return {
		[ProxyRegister.SecondCall] = function (slot0)
			local slot1
			slot1 = pg.TimeMgr.GetInstance():GetServerTime()

			for slot5, slot6 in ipairs(slot0_1.forbiddenSkinOverwriteList) do
				slot0_1:CheckConfigOverwrite(slot1, slot5, slot6)
			end
		end
	}
end

slot0_0.register = function(slot0_1)
	slot0_1.skins = {}
	slot0_1.changeSkinGroupDic = {}
	slot0_1.cacheSkins = {}
	slot0_1.timers = {}
	slot0_1.forbiddenSkinList = {}
	slot0_1.forbiddenSkinOverwriteList = {}
	slot0_1.overwriteFlag = {}

	slot0_1:on(12201, function (slot0)
		local slot1, slot7, slot11
		_.each(slot0.skin_list, function (slot0)
			local slot1
			slot1 = ShipSkin.New(slot0)

			slot0_1:addSkin(ShipSkin.New(slot0))
		end)

		slot0_1.forbiddenSkinList = {}

		_.each(slot0.forbidden_skin_list, function (slot0)
			table.insert(slot0_1.forbiddenSkinList, {
				id = slot0,
				type = slot0_0.FORBIDDEN_TYPE_HIDE
			})
		end)

		for slot4, slot5 in ipairs(slot0.forbidden_skin_type) do
			slot0_1.forbiddenSkinList[slot4].type = slot5
		end

		for slot4, slot5 in ipairs(slot0_1.forbiddenSkinOverwriteList) do
			slot0_1:RemoveConfigOverwrite(slot4)
		end

		slot0_1.forbiddenSkinOverwriteList = {}
		slot1 = pg.TimeMgr.GetInstance():GetServerTime()

		for slot5, slot6 in ipairs(slot0.forbidden_list) do
			slot7 = pg.shop_template[slot6.id]

			if not slot7 then
				warning("without config in shop_template:" .. slot6.id)
			elseif slot7.genre ~= ShopArgs.SkinShop then
				warning("config genre error in shop_template:" .. slot6.id)
			else
				slot11 = pg.TimeMgr.GetInstance()

				warning(slot6.id, slot6.type, slot11:STimeDescS(slot6.start_time), pg.TimeMgr.GetInstance():STimeDescS(slot6.stop_time))

				slot0_1.forbiddenSkinOverwriteList[slot6.id] = {
					type = slot6.type,
					range = {
						slot6.start_time,
						slot6.stop_time
					},
					order = slot6.sort_order
				}

				slot0_1:CheckConfigOverwrite(slot1, slot6.id, slot0_1.forbiddenSkinOverwriteList[slot6.id])
			end
		end
	end)
end

slot0_0.CheckConfigOverwrite = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot1 == math.clamp(slot1, unpack(slot3.range))

	if slot4 ~= tobool(slot0.overwriteFlag[slot2]) then
		if slot4 then
			slot0:AddConfigOverwrite(slot2, slot3)
		else
			slot0:RemoveConfigOverwrite(slot2)
		end
	end
end

slot0_0.AddConfigOverwrite = function(slot0, slot1, slot2_1)
	if not slot0.overwriteFlag[slot1] then
		slot0.overwriteFlag[slot1] = true
		pg.shop_template[slot1].time = switch(slot2_1.type, {
			[slot0_0.FORBIDDEN_OVERWRITE_TYPE_TIME] = function ()
				local slot0, slot6, slot8
				slot0 = {}

				for slot4, slot5 in ipairs(slot2_1.range) do
					slot8 = pg.TimeMgr.GetInstance()
					slot6 = underscore.map(string.split(slot8:STimeDescS(slot5, "%Y/%m/%d/%H/%M/%S"), "/"), function (slot0)
						return tonumber(slot0)
					end)
					slot0[slot4] = {
						underscore.first(slot6, 3),
						underscore.rest(slot6, 4)
					}
				end

				return slot0
			end,
			[slot0_0.FORBIDDEN_OVERWRITE_TYPE_STOP] = function ()
				return "stop"
			end
		})

		if slot2_1.order >= 0 then
			pg.shop_template[slot1].order = slot2_1.order
		end
	end
end

slot0_0.RemoveConfigOverwrite = function(slot0, slot1)
	if slot0.overwriteFlag[slot1] then
		slot0.overwriteFlag[slot1] = nil
		pg.shop_template[slot1].time = nil
		pg.shop_template[slot1].order = nil
	end
end

slot0_0.getOverDueSkins = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.cacheSkins) do
		table.insert(slot1, slot6)
	end

	slot0.cacheSkins = {}

	return slot1
end

slot0_0.getRawData = function(slot0)
	return slot0.skins
end

slot0_0.getSkinList = function(slot0)
	return _.map(_.values(slot0.skins), function (slot0)
		return slot0.id
	end)
end

slot0_0.addSkin = function(slot0, slot1)
	assert(isa(slot1, ShipSkin), "skin should be an instance of ShipSkin")

	slot0.skins[slot1.id] = slot1

	if ShipSkin.IsChangeSkin(slot1.id) then
		slot0.changeSkinGroupDic[ShipSkin.GetChangeSkinGroupId(slot1.id)] = true
	end

	slot0:addExpireTimer(slot1)

	if slot1:getConfig("skin_type") == ShipSkin.SKIN_TYPE_TB then
		NewEducateHelper.UpdateUnlockBySkinId(slot1.id)
	end

	slot0.facade:sendNotification(slot0_0.SHIP_SKINS_UPDATE)
end

slot0_0.getSkinById = function(slot0, slot1)
	return slot0.skins[slot1]
end

slot0_0.addExpireTimer = function(slot0_1, slot1_1)
	local slot2, slot3
	slot0_1:removeExpireTimer(slot1_1.id)

	if not slot1_1:isExpireType() then
		return
	end

	slot2 = function()
		local slot1, slot0_2
		table.insert(slot0_1.cacheSkins, slot1_1)
		slot0_1:removeSkinById(slot1_1.id)

		slot0_2 = getProxy(BayProxy)
		slot1 = {}

		underscore.each(slot0_2:CanUseShareSkinPhantoms(slot1_1.id), function (slot0)
			if slot0:getSkinId() == slot1_1.id then
				slot0_2:updateShipSkin(slot0.id, slot0.phantomId, slot0:getConfig("skin_id"))
			end
		end)
		slot0_1:sendNotification(GAME.SHIP_SKIN_EXPIRED)
	end

	slot3 = slot1_1:getExpireTime() - pg.TimeMgr.GetInstance():GetServerTime()

	if slot3 <= 0 then
		slot2()
	else
		slot0_1.timers[slot1_1.id] = Timer.New(slot2, slot3, 1)

		slot0_1.timers[slot1_1.id]:Start()
	end
end

slot0_0.removeExpireTimer = function(slot0, slot1)
	if slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0_0.removeSkinById = function(slot0, slot1)
	slot0.skins[slot1] = nil

	slot0:removeExpireTimer(slot1)
	slot0.facade:sendNotification(slot0_0.SHIP_SKINS_UPDATE)
end

slot0_0.hasSkin = function(slot0, slot1)
	if ShipSkin.IsChangeSkin(slot1) then
		return slot0.changeSkinGroupDic[ShipSkin.GetChangeSkinGroupId(slot1)]
	end

	return slot0.skins[slot1] ~= nil
end

slot0_0.hasNonLimitSkin = function(slot0, slot1)
	local slot2
	slot2 = slot0.skins[slot1]

	return slot2 ~= nil and not slot2:isExpireType()
end

slot0_0.getSkinCountById = function(slot0, slot1)
	return slot0:hasSkin(slot1) and 1 or 0
end

slot0_0.InForbiddenSkinListAndHide = function(slot0, slot1_1)
	return _.any(slot0.forbiddenSkinList, function (slot0)
		return slot0.id == slot1_1 and slot0.type == slot0_0.FORBIDDEN_TYPE_HIDE
	end)
end

slot0_0.InForbiddenSkinListAndShow = function(slot0, slot1_1)
	return _.any(slot0.forbiddenSkinList, function (slot0)
		return slot0.id == slot1_1 and slot0.type == slot0_0.FORBIDDEN_TYPE_SHOW
	end)
end

slot0_0.InForbiddenSkinList = function(slot0, slot1_1)
	return _.any(slot0.forbiddenSkinList, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.remove = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = nil
end

slot0_0.GetAllCanPurchaseMeshImageSkins = function(slot0)
	local slot1, slot8, slot9
	slot1 = {}

	for slot6, slot7 in ipairs(slot0:GetAllSkins()) do
		if slot7.type ~= Goods.TYPE_ACTIVITY and slot7.type ~= Goods.TYPE_ACTIVITY_EXTRA then
			slot8 = slot7:getSkinId()
			slot9 = ShipSkin.New({
				id = slot8
			})

			if not slot9:IsLive2d() and not slot9:IsLive2dPlus() and not slot9:IsSpine() and not slot9:IsSpinePlus() then
				table.insert(slot1, slot8)
			end
		end
	end

	return slot1
end

slot0_0.GetAllSkins = function(slot0)
	local slot3, slot4, slot11, slot12, slot13, slot1_1, slot2_1
	slot1_1 = {}

	slot2_1 = function(slot0)
		local slot2
		slot2 = getProxy(ShipSkinProxy):getSkinById(slot0:getSkinId())

		slot0:updateBuyCount(slot2 and not slot2:isExpireType() and 1 or 0)
	end

	slot3 = function(slot0)
		local slot1, slot2, slot3, slot5, slot6
		slot1 = Goods.Create({
			shop_id = slot0
		}, Goods.TYPE_SKIN)

		slot2_1(slot1)

		slot2 = ShopConst.GetShopConfig(slot0)
		slot3 = slot2.collaboration_skin_time
		slot5, slot6 = pg.TimeMgr.GetInstance():inTime(slot2.time)

		if (slot3 == "" or table.equal(slot2.time, slot3)) and slot5 then
			table.insert(slot1_1, slot1)
		end
	end

	for slot7, slot8 in ipairs(pg.shop_template.get_id_list_by_genre[ShopArgs.SkinShop]) do
		slot3(slot8)
	end

	for slot7, slot8 in ipairs(pg.shop_template.get_id_list_by_genre[ShopArgs.SkinShopTimeLimit]) do
		slot3(slot8)
	end

	slot4 = getProxy(ActivityProxy)

	for slot9, slot10 in ipairs(pg.activity_shop_extra.get_id_list_by_commodity_type[DROP_TYPE_SKIN]) do
		slot11 = pg.activity_shop_extra[slot10]
		slot12 = slot4:getActivityById(slot11.activity)

		if slot11.activity == 0 and pg.TimeMgr.GetInstance():inTime(slot11.time) or slot12 and not slot12:isEnd() then
			slot13 = Goods.Create({
				shop_id = slot10
			}, Goods.TYPE_ACTIVITY_EXTRA)

			slot2_1(slot13)
			table.insert(slot1_1, slot13)
		end
	end

	for slot10, slot11 in ipairs(pg.activity_shop_template.get_id_list_by_commodity_type[DROP_TYPE_SKIN]) do
		slot13 = slot4:getActivityById(pg.activity_shop_template[slot11].activity)

		if slot13 and not slot13:isEnd() then
			local slot14_1
			slot14_1 = Goods.Create({
				shop_id = slot11
			}, Goods.TYPE_ACTIVITY)

			slot2_1(slot14_1)

			if not _.any(slot1_1, function (slot0)
				return slot0:getSkinId() == slot14_1:getSkinId()
			end) then
				table.insert(slot1_1, slot14_1)
			end
		end
	end

	for slot10 = #slot1_1, 1, -1 do
		slot11 = slot1_1[slot10]:getSkinId()

		if slot0:InForbiddenSkinList(slot11) or not slot0:InShowTime(slot11) then
			table.remove(slot1_1, slot10)
		end
	end

	return slot1_1
end

slot0_0.GetShopShowingSkins = function(slot0)
	local slot3, slot4, slot11, slot1_1, slot2_1
	slot1_1 = {}

	slot2_1 = function(slot0)
		local slot2
		slot2 = getProxy(ShipSkinProxy):getSkinById(slot0:getSkinId())

		slot0:updateBuyCount(slot2 and not slot2:isExpireType() and 1 or 0)
	end

	slot3 = function(slot0)
		local slot1
		slot1 = Goods.Create({
			shop_id = slot0
		}, Goods.TYPE_SKIN)

		slot2_1(slot1)
		table.insert(slot1_1, slot1)
	end

	for slot7, slot8 in ipairs(pg.shop_template.get_id_list_by_genre[ShopArgs.SkinShop]) do
		slot3(slot8)
	end

	for slot7, slot8 in ipairs(pg.shop_template.get_id_list_by_genre[ShopArgs.SkinShopTimeLimit]) do
		slot3(slot8)
	end

	slot4 = getProxy(ActivityProxy)

	for slot9, slot10 in ipairs(pg.activity_shop_extra.get_id_list_by_commodity_type[DROP_TYPE_SKIN]) do
		slot11 = Goods.Create({
			shop_id = slot10
		}, Goods.TYPE_ACTIVITY_EXTRA)

		slot2_1(slot11)
		table.insert(slot1_1, slot11)
	end

	for slot10, slot11 in ipairs(pg.activity_shop_template.get_id_list_by_commodity_type[DROP_TYPE_SKIN]) do
		local slot12_1
		slot12_1 = Goods.Create({
			shop_id = slot11
		}, Goods.TYPE_ACTIVITY)

		slot2_1(slot12_1)

		if not _.any(slot1_1, function (slot0)
			return slot0:getSkinId() == slot12_1:getSkinId()
		end) then
			table.insert(slot1_1, slot12_1)
		end
	end

	return slot1_1
end

slot0_0.GetAllSkinForShip = function(slot0, slot1)
	local slot2, slot3, slot8, slot9, slot10
	assert(isa(slot1, Ship), "ship should be an instance of Ship")

	slot2 = slot1.groupId
	slot3 = ShipGroup.getSkinList(slot2)

	for slot7 = #slot3, 1, -1 do
		slot8 = slot3[slot7]

		if slot8.skin_type == ShipSkin.SKIN_TYPE_NOT_HAVE_HIDE and not slot0:hasSkin(slot8.id) then
			table.remove(slot3, slot7)
		elseif not slot0:InShowTime(slot8.id) then
			table.remove(slot3, slot7)
		end
	end

	if pg.ship_data_trans[slot2] and not slot1:isRemoulded() then
		slot4 = ShipGroup.GetGroupConfig(slot2).trans_skin

		for slot8 = #slot3, 1, -1 do
			if slot3[slot8].id == slot4 then
				table.remove(slot3, slot8)

				break
			end
		end
	end

	for slot7 = #slot3, 1, -1 do
		slot8 = slot3[slot7]

		if slot8.show_time and (type(slot8.show_time) == "string" and slot8.show_time == "stop" or type(slot8.show_time) == "table" and not pg.TimeMgr.GetInstance():inTime(slot8.show_time)) then
			table.remove(slot3, slot7)
		end

		if slot8.no_showing == "1" then
			table.remove(slot3, slot7)
		elseif PLATFORM == PLATFORM_KR and pg.ship_skin_template[slot8.id].isHX == 1 then
			table.remove(slot3, slot7)
		end
	end

	if PLATFORM_CODE == PLATFORM_CH then
		slot4 = pg.gameset.big_seven_old_skin_timestamp.key_value

		for slot8 = #slot3, 1, -1 do
			if slot3[slot8].skin_type == ShipSkin.SKIN_TYPE_OLD and slot4 < slot1.createTime then
				table.remove(slot3, slot8)
			end
		end
	end

	if #slot0.forbiddenSkinList > 0 then
		for slot7 = #slot3, 1, -1 do
			slot8 = slot3[slot7].id

			if not slot0:hasSkin(slot8) and slot0:InForbiddenSkinListAndHide(slot8) then
				table.remove(slot3, slot7)
			end
		end
	end

	for slot7 = #slot3, 1, -1 do
		slot8 = slot3[slot7]
		slot9 = ShipSkin.GetChangeSkinGroupId(slot8.id)

		if slot9 then
			slot10 = ShipSkin.GetStoreChangeSkinId(slot9, slot1:GetShipPhantomMark())

			if not slot10 then
				if slot8.change_skin.index ~= 1 then
					print("没有缓存的id ，" .. "移除了id" .. slot8.id)
					table.remove(slot3, slot7)
				end
			elseif slot10 ~= slot8.id then
				print("有缓存的id = " .. slot10 .. "移除了id" .. slot8.id)
				table.remove(slot3, slot7)
			end
		end
	end

	return slot3
end

slot0_0.GetShareSkinsForShipGroup = function(slot0, slot1)
	local slot3, slot4, slot16
	slot3 = pg.ship_data_group[pg.ship_data_group.get_id_list_by_group_type[slot1][1]]

	if not slot3.share_group_id or #slot3.share_group_id <= 0 then
		return {}
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot3.share_group_id) do
		for slot14, slot15 in ipairs(pg.ship_skin_template.get_id_list_by_ship_group[slot9]) do
			slot16 = ShipSkin.New({
				id = slot15
			})

			if slot16:CanShare() then
				table.insert(slot4, slot16)
			end
		end
	end

	return slot4
end

slot0_0.GetShareSkinsForShip = function(slot0, slot1)
	local slot3, slot8, slot9, slot10, slot11
	slot3 = slot0:GetShareSkinsForShipGroup(slot1.groupId)

	for slot7 = #slot3, 1, -1 do
		slot8 = slot3[slot7]
		slot9 = ShipSkin.GetChangeSkinGroupId(slot8.id)

		if slot9 then
			slot10 = ShipSkin.GetStoreChangeSkinId(slot9, slot1:GetShipPhantomMark())
			slot11 = slot8:getConfig("change_skin")

			if not slot10 then
				if slot11 and slot11 ~= "" and slot11.index ~= 1 then
					table.remove(slot3, slot7)
				end
			elseif not slot0:hasSkin(slot8.id) then
				if slot11 and slot11 ~= "" and slot11.index ~= 1 then
					table.remove(slot3, slot7)
				end
			elseif slot10 ~= slot8.id then
				table.remove(slot3, slot7)
			end
		end
	end

	return slot3
end

slot0_0.GetAllSkinForARCamera = function(slot0, slot1)
	local slot2, slot3, slot5, slot8
	slot2 = ShipGroup.getSkinList(slot1)

	for slot6 = #slot2, 1, -1 do
		if slot2[slot6].skin_type == ShipSkin.SKIN_TYPE_OLD then
			table.remove(slot2, slot6)
		end
	end

	slot3 = ShipGroup.GetGroupConfig(slot1).trans_skin

	if slot3 ~= 0 then
		slot4 = false
		slot5 = getProxy(CollectionProxy):getShipGroup(slot1)

		if slot5 then
			for slot9, slot10 in ipairs(slot2) do
				if slot10.skin_type == ShipSkin.SKIN_TYPE_REMAKE and slot5.trans then
					slot4 = true

					break
				end
			end
		end

		if not slot4 then
			for slot9 = #slot2, 1, -1 do
				if slot2[slot9].id == slot3 then
					table.remove(slot2, slot9)

					break
				end
			end
		end
	end

	for slot7 = #slot2, 1, -1 do
		slot8 = slot2[slot7]

		if slot8.skin_type == ShipSkin.SKIN_TYPE_NOT_HAVE_HIDE and not slot0:hasSkin(slot8.id) then
			table.remove(slot2, slot7)
		elseif slot8.no_showing == "1" then
			table.remove(slot2, slot7)
		elseif PLATFORM == PLATFORM_KR and pg.ship_skin_template[slot8.id].isHX == 1 then
			table.remove(slot2, slot7)
		elseif not slot0:InShowTime(slot8.id) then
			table.remove(slot2, slot7)
		end
	end

	if #slot0.forbiddenSkinList > 0 then
		for slot7 = #slot2, 1, -1 do
			slot8 = slot2[slot7].id

			if not slot0:hasSkin(slot8) and slot0:InForbiddenSkinListAndHide(slot8) then
				table.remove(slot2, slot7)
			end
		end
	end

	for slot7 = #slot2, 1, -1 do
		slot8 = slot2[slot7]

		if slot8 and slot8.change_skin and slot8.change_skin.index and slot8.change_skin.index ~= 1 then
			table.remove(slot2, slot7)
		end
	end

	return slot2
end

slot0_0.InShowTime = function(slot0, slot1)
	local slot2
	slot2 = pg.ship_skin_template_column_time[slot1]

	if slot2 and slot2.time ~= "" and type(slot2.time) == "table" and #slot2.time > 0 then
		return pg.TimeMgr.GetInstance():passTime(slot2.time)
	end

	return true
end

slot0_0.HasFashion = function(slot0, slot1)
	local slot3
	if #slot0:GetShareSkinsForShip(slot1) > 0 then
		return true
	end

	slot3 = slot0:GetAllSkinForShip(slot1)

	if #slot3 == 1 then
		return checkABExist("painting/" .. slot3[1].painting .. "_n")
	end

	return #slot3 > 1
end

slot0_0.GetEncoreSkins = function(slot0)
	local slot1
	slot1 = {}
	slot2 = getProxy(ActivityProxy)

	slot3 = function(slot0)
		local slot1
		slot1 = slot0:getConfig("config_client")

		if slot1 and slot1[1] and type(slot1[1]) == "table" then
			return pg.TimeMgr.GetInstance():parseTimeFromConfig(slot1[1]) <= pg.TimeMgr.GetInstance():GetServerTime()
		else
			return slot0:isEnd()
		end
	end

	for slot7, slot8 in ipairs(slot2:getActivitiesByTypes({
		ActivityConst.ACTIVITY_TYPE_PT_BUFF,
		ActivityConst.ACTIVITY_TYPE_PT_BUFF_MARK2
	})) do
		if slot8:getDataConfig("type") == 5 and not slot3(slot8) then
			slot12 = "config_data"

			for slot12, slot13 in ipairs(slot8:getConfig(slot12)) do
				table.insert(slot1, slot13)
			end
		end
	end

	for slot8, slot9 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_SKIN_COUPON_COUNTING)) do
		if slot9 and not slot9:isEnd() then
			slot13 = "config_data"

			for slot13, slot14 in ipairs(slot9:getConfig(slot13)[2]) do
				if not table.contains(slot1, slot14) then
					table.insert(slot1, slot14)
				end
			end
		end
	end

	return slot1
end

slot0_0.GetOwnSkins = function(slot0)
	local slot1, slot9
	slot1 = {}

	for slot6, slot7 in pairs(slot0:getRawData()) do
		table.insert(slot1, slot7)
	end

	for slot7, slot8 in pairs(getProxy(CollectionProxy).shipGroups) do
		if slot8.married == 1 then
			slot9 = ShipGroup.getProposeSkin(slot8.id)

			if slot9 then
				table.insert(slot1, ShipSkin.New({
					id = slot9.id
				}))
			end
		end

		if slot8.trans then
			table.insert(slot1, ShipSkin.New({
				id = pg.ship_data_trans[slot8.id].skin_id
			}))
		end
	end

	return slot1
end

slot0_0.GetOwnAndShareSkins = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetOwnSkins()
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		slot2[slot7.id] = slot7
	end

	for slot7, slot8 in pairs(getProxy(CollectionProxy).shipGroups) do
		if slot8.married == 1 then
			for slot13, slot14 in ipairs(slot0:GetShareSkinsForShipGroup(slot8.id)) do
				if not slot2[slot14.id] then
					table.insert(slot1, slot14)
				end
			end
		end
	end

	return slot1
end

slot0_0.GetProbabilitySkins = function(slot0, slot1)
	local slot4, slot6, slot13, slot2_1, slot3_1
	slot2_1 = {}

	slot3_1 = function(slot0)
		local slot2
		slot2 = getProxy(ShipSkinProxy):getSkinById(slot0:getSkinId())

		slot0:updateBuyCount(slot2 and not slot2:isExpireType() and 1 or 0)
	end

	slot4 = function(slot0)
		local slot1, slot2, slot3
		slot1 = Goods.Create({
			shop_id = slot0
		}, Goods.TYPE_SKIN)

		slot3_1(slot1)

		slot2, slot3 = pg.TimeMgr.GetInstance():inTime(ShopConst.GetShopConfig(slot0).time)

		if slot2 then
			table.insert(slot2_1, slot1)
		end
	end

	slot6 = {}

	for slot10, slot11 in ipairs(getProxy(ShipSkinProxy):GetAllSkins()) do
		if slot11:getConfig("genre") ~= ShopArgs.SkinShopTimeLimit then
			slot6[slot11:getSkinId()] = slot11.id
		end
	end

	for slot10, slot11 in ipairs(slot1) do
		slot13 = slot6[slot11[1]]

		if slot13 then
			slot4(slot13)
		end
	end

	return slot2_1
end

slot0_0.GetSkinProbabilitys = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		slot2[slot7[1]] = slot7[2]
	end

	return slot2
end

slot0_0.GetInTimeSkins = function(slot0)
	local slot1, slot6
	slot1 = slot0:GetAllSkins()

	for slot5 = #slot1, 1, -1 do
		slot6 = slot1[slot5]

		if slot6.type == Goods.TYPE_SKIN then
			if slot6:getConfig("time") == "always" then
				table.remove(slot1, slot5)
			end
		elseif slot6.type == Goods.TYPE_ACTIVITY_EXTRA and pg.activity_shop_extra[slot6.id].shop_tag ~= 1 then
			table.remove(slot1, slot5)
		end
	end

	for slot5, slot6 in pairs(slot1) do
		print("=====================", slot6.id, slot6:getSkinId())
	end

	return slot1
end

slot0_0.GetPermanentSkins = function(slot0)
	local slot1, slot6
	slot1 = slot0:GetAllSkins()

	for slot5 = #slot1, 1, -1 do
		slot6 = slot1[slot5]

		if slot6.type == Goods.TYPE_SKIN then
			if slot6:getConfig("time") ~= "always" then
				table.remove(slot1, slot5)
			end
		elseif slot6.type == Goods.TYPE_ACTIVITY_EXTRA then
			if pg.activity_shop_extra[slot6.id].shop_tag ~= 2 then
				table.remove(slot1, slot5)
			end
		elseif slot6.type == Goods.TYPE_ACTIVITY then
			table.remove(slot1, slot5)
		end
	end

	return slot1
end

slot0_0.GetShareSkinsForShipGroupInJuus = function(slot0, slot1)
	local slot3, slot4, slot16
	slot3 = pg.ship_data_group[pg.ship_data_group.get_id_list_by_group_type[slot1][1]]

	if not slot3.share_group_id or #slot3.share_group_id <= 0 then
		return {}
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot3.share_group_id) do
		for slot14, slot15 in ipairs(pg.ship_skin_template.get_id_list_by_ship_group[slot9]) do
			slot16 = ShipSkin.New({
				id = slot15
			})

			if slot16:CanShareInJuus() then
				table.insert(slot4, slot16)
			end
		end
	end

	return slot4
end

return slot0_0
