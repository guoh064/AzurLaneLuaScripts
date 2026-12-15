local slot0_0
slot0_0 = class("UseItemCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot12, slot13, slot14, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot10_1, slot11_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.count
	slot5_1 = slot2.arg
	slot6_1 = getProxy(BagProxy)
	slot7_1 = slot6_1:getItemById(slot3_1)
	slot8_1 = slot7_1:getConfig("usage")
	slot9 = slot2.skip_check
	slot10_1 = slot2.callback
	slot11_1 = slot2.isEquipBox

	if slot4_1 == 0 then
		return
	end

	if slot7_1.count < slot4_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_item_1"))

		return
	end

	if not slot0_0.Check(slot7_1, slot4_1) then
		return
	end

	if slot8_1 == ItemUsage.GUILD_DONATE or slot8_1 == ItemUsage.GUILD_OPERATION then
		if not getProxy(GuildProxy):getRawData() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("not_exist_guild_use_item"))

			return
		end
	elseif slot8_1 == ItemUsage.SKIN_SHOP_DISCOUNT or slot8_1 == ItemUsage.USAGE_SHOP_DISCOUNT then
		slot12, slot13 = slot7_1:GetConsumeForSkinShopDiscount(slot5_1[1])
		slot14 = getProxy(PlayerProxy):getRawData():getResource(slot13)

		if slot12 > 0 and slot14 < slot12 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

			return
		end
	end

	slot12 = pg.ConnectionMgr.GetInstance()

	slot12:Send(15002, {
		id = slot3_1,
		count = slot4_1,
		arg = slot5_1
	}, 15003, function (slot0)
		local slot1, slot2, slot3, slot4, slot5, slot6
		if slot0.result == 0 then
			slot1 = {}
			slot5 = slot4_1

			slot6_1:removeItemById(slot3_1, slot5)

			for slot5, slot6 in ipairs(slot0.drop_list) do
				print(slot5, slot6)
			end

			if slot8_1 == ItemUsage.FOOD then
				slot0_1:sendNotification(GAME.ADD_FOOD, {
					id = slot3_1,
					count = slot4_1
				})
			elseif slot8_1 == ItemUsage.DROP or slot8_1 == ItemUsage.DROP_TEMPLATE or slot8_1 == ItemUsage.DROP_APPOINTED or slot8_1 == ItemUsage.INVITATION or slot8_1 == ItemUsage.SKIN_SELECT or slot8_1 == ItemUsage.RANDOM_SKIN or slot8_1 == ItemUsage.SHIP_GIFT or slot8_1 == ItemUsage.REPAIR_LOVE_LETTER then
				slot1 = PlayerConst.addTranDrop(slot0.drop_list)
			elseif slot8_1 == ItemUsage.MESH_IMAGE_SKIN_EXCHANGE then
				slot1 = PlayerConst.addTranDrop(slot0.drop_list)

				if slot5_1[2] then
					slot0_1:sendNotification(GAME.SKIN_SHOPPIGN_DONE, {
						id = slot5_1[2]
					})
				end
			elseif slot8_1 == ItemUsage.USAGE_SKIN_EXP then
				slot2 = getProxy(ShipSkinProxy)
				slot3 = slot5_1[1]
				slot4 = ShopConst.GetShopConfig(slot3)
				slot6 = pg.TimeMgr.GetInstance()

				slot2:addSkin(ShipSkin.New({
					id = slot4.effect_args[1],
					end_time = slot6:GetServerTime() + slot4.time_second
				}))
				slot0_1:sendNotification(GAME.SKIN_SHOPPIGN_DONE, {
					id = slot3
				})
			elseif slot8_1 == ItemUsage.SKIN_SHOP_DISCOUNT or slot8_1 == ItemUsage.USAGE_SHOP_DISCOUNT then
				slot1 = PlayerConst.addTranDrop(slot0.drop_list)
				slot2, slot3 = slot7_1:GetConsumeForSkinShopDiscount(slot5_1[1])

				if slot2 > 0 then
					slot4 = getProxy(PlayerProxy):getData()

					slot4:consume({
						[id2res(slot3)] = slot2
					})
					getProxy(PlayerProxy):updatePlayer(slot4)
				end

				slot0_1:sendNotification(GAME.SKIN_SHOPPIGN_DONE, {
					id = slot5_1[1]
				})
			elseif slot8_1 == ItemUsage.DORM_LV_UP then
				slot0_1:sendNotification(GAME.EXTEND_BACKYARD_AREA)
			elseif slot8_1 == ItemUsage.GUILD_DONATE then
				slot2 = getProxy(GuildProxy):getRawData()

				if slot2 then
					slot2:AddExtraDonateCnt(slot4_1)
					pg.TipsMgr.GetInstance():ShowTips(i18n("guild_use_donateitem_success", slot4_1))
				end
			elseif slot8_1 == ItemUsage.GUILD_OPERATION then
				slot2 = getProxy(GuildProxy):getRawData()

				if slot2 then
					slot2:AddExtraBattleCnt(slot4_1)
					pg.TipsMgr.GetInstance():ShowTips(i18n("guild_use_battleitem_success", slot4_1))
				end
			elseif slot8_1 == ItemUsage.REDUCE_COMMANDER_TIME then
				slot0_1:sendNotification(GAME.REFRESH_COMMANDER_BOXES)
			elseif slot8_1 == ItemUsage.EX_RE_MAP then
				slot1 = PlayerConst.addTranDrop(slot0.drop_list)

				getProxy(ChapterProxy):addRemasterPassCount(slot5_1[1], ChapterConst.GetActivityIDByReChapterID(slot5_1[1]), slot4_1)
			else
				assert(false, "未处理类型" .. slot8_1)
			end

			slot2 = QRJ_ITEM_ID_RANGE

			if slot2[1] <= slot3_1 and slot3_1 <= slot2[2] then
				table.sort(slot1, function (slot0, slot1)
					return slot0.count < slot1.count
				end)
			end

			if slot10_1 then
				slot10_1(slot1)
			end

			slot0_1:sendNotification(GAME.USE_ITEM_DONE, {
				drops = slot1,
				isEquipBox = slot11_1
			})
		else
			if slot10_1 then
				slot10_1({})
			end

			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

slot0_0.Check = function(slot0, slot1)
	slot4, slot5 = CheckOverflow(GetItemsOverflowDic(slot0:GetOverflowCheckItems(slot1)))

	if not slot4 then
		switch(slot5, {
			gold = function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title"))
			end,
			oil = function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title"))
			end,
			equip = function ()
				NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)
			end,
			ship = function ()
				NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)
			end
		})

		return false
	end

	return true
end

return slot0_0
