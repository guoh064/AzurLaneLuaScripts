slot0 = class("ShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot9, slot13, slot15, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot8_1, slot10_1, slot11_1, slot12_1
	slot2_1 = slot1:getBody()
	slot3_1 = slot2_1.id
	slot4_1 = slot2_1.count
	slot5_1 = ShopConst.GetShopConfig(slot3_1)

	if not slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_shopId_noFound"))

		return
	end

	if slot5_1.type == DROP_TYPE_WORLD_ITEM and not nowWorld():IsActivate() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_shop_bag_unactivated"))

		return
	end

	slot6_1 = getProxy(PlayerProxy)
	slot7 = slot6_1:getData()

	if slot5_1.type == DROP_TYPE_ITEM then
		for slot13, slot14 in pairs(Item.getConfigData(slot5_1.effect_args[1]).display_icon) do
			if slot14[1] == 1 then
				if slot14[2] == 1 and slot7:GoldMax(slot14[3]) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

					return
				end

				if slot14[2] == 2 and slot7:OilMax(slot14[3]) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

					return
				end
			end
		end
	end

	if slot5_1.type == DROP_TYPE_RESOURCE then
		if slot5_1.effect_args[1] == 1 and slot7:GoldMax(slot5_1.num * slot4_1) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))

			return
		end

		if slot5_1.effect_args[1] == 2 then
			if slot5_1.num == -1 and slot5_1.genre == ShopArgs.BuyOil then
				slot8_1 = ShopArgs.getOilByLevel(slot7.level)
			end

			if slot7:OilMax(slot8_1 * slot4_1) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))

				return
			end
		end
	end

	if slot4_1 == 0 then
		return
	end

	slot8_1 = getProxy(ShopsProxy)
	slot9 = slot8_1:getShopStreet()
	slot10_1 = false
	slot11_1 = slot5_1.resource_num
	slot12_1 = getProxy(NavalAcademyProxy)

	if slot11_1 == -1 then
		if slot5_1.effect_args == ShopArgs.EffectShopStreetLevel then
			slot11_1 = pg.navalacademy_shoppingstreet_template[slot9.level].lv_up_cost[2] * slot4_1
		else
			slot13 = switch(slot5_1.effect_args, {
				[ShopArgs.EffectTradingPortLevel] = function ()
					return slot12_1._goldVO
				end,
				[ShopArgs.EffectOilFieldLevel] = function ()
					return slot12_1._oilVO
				end,
				[ShopArgs.EffectClassLevel] = function ()
					return slot12_1._classVO
				end
			})

			if slot13 then
				slot11_1 = slot13:bindConfigTable()[slot13:GetLevel()].use[2] * slot4_1
			end
		end
	else
		slot11_1 = slot5_1.resource_num * slot4_1

		if slot9 and slot5_1.genre == ShopArgs.ShoppingStreetLimit then
			slot10_1 = true
			slot11_1 = math.ceil(slot9:getGoodsById(slot3_1).discount / 100 * slot11_1)
		end
	end

	if slot5_1.limit_args then
		for slot16, slot17 in ipairs(slot5_1.limit_args) do
			if type(slot17) == "table" and slot17[1] == "level" and slot7.level < slot17[2] then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_limit_level", slot17[2]))

				return
			end
		end
	end

	if slot5_1.discount ~= 0 and CommonCommodity.InCommodityDiscountTime(slot5_1.id) then
		slot11_1 = slot11_1 * (100 - slot5_1.discount) / 100
	end

	if slot7[id2res(slot5_1.resource_type)] < slot11_1 then
		slot13 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot5_1.resource_type
		}):getName()

		if slot5_1.resource_type == 1 then
			slot15 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

			GoShoppingMsgBox(slot15, ChargeScene.TYPE_ITEM, {
				{
					59001,
					slot11_1 - slot7[id2res(slot5_1.resource_type)],
					slot11_1
				}
			})
		elseif slot5_1.resource_type == 4 or slot5_1.resource_type == 14 then
			GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)

			if slot5_1.id == NewShopMainMediator.FAST_BUILD_ITEM_ID then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
			end
		elseif not ItemTipPanel.ShowItemTip(DROP_TYPE_RESOURCE, slot5_1.resource_type) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", slot13))
		end

		return
	end

	slot13 = {}

	table.insert(slot13, function (slot0)
		local slot2, slot3, slot4, slot5
		if slot5_1.genre == ShopArgs.GiftPackage or slot5_1.genre == ShopArgs.NewServerShop then
			slot2 = GetItemsOverflowDic({
				Drop.New({
					count = 1,
					type = DROP_TYPE_ITEM,
					id = slot5_1.effect_args[1]
				})
			})
			slot3, slot4 = CheckOverflow(slot2)

			if not slot3 then
				switch(slot4, {
					gold = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_shop"))
					end,
					oil = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_shop"))
					end,
					equip = function ()
						NoPosMsgBox(i18n("switch_to_shop_tip_noPos"), openDestroyEquip, gotoChargeScene)
					end,
					ship = function ()
						NoPosMsgBox(i18n("switch_to_shop_tip_noDockyard"), openDockyardClear, gotoChargeScene, openDockyardIntensify)
					end
				})

				return
			end

			if not CheckShipExpOverflow(slot2) then
				slot5 = pg.MsgboxMgr.GetInstance()

				slot5:ShowMsgBox({
					content = i18n("player_expResource_mail_fullBag"),
					onYes = slot0
				})

				return
			end
		end

		slot0()
	end)
	seriesAsync(slot13, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(16001, {
			id = slot3_1,
			number = slot4_1
		}, 16002, function (slot0)
			local slot3
			if slot0.result == 0 then
				local slot1_3, slot2_3
				slot1_3 = slot6_1:getData()

				slot1_3:consume({
					[id2res(slot5_1.resource_type)] = slot11_1
				})

				slot2_3 = nil

				if slot10_1 then
					slot3 = slot8_1:getShopStreet()
					slot2_3 = slot3.type

					slot3:getGoodsById(slot3_1):reduceBuyCount()
					slot8_1:UpdateShopStreet(slot3)
				else
					switch(slot5_1.genre, {
						[ShopArgs.BuyOil] = function ()
							slot1_3:increaseBuyOilCount()
						end,
						[ShopArgs.ArenaShopLimit] = function ()
							local slot0, slot1, slot2
							slot0 = getProxy(ShopsProxy)
							slot1 = slot0:getMeritorousShop()
							slot2 = slot1:getGoodsById(slot3_1)

							slot2:increaseBuyCount()
							slot1:updateGoods(slot2)

							slot2_3 = slot1.type

							slot0:updateMeritorousShop(slot1)
						end,
						[ShopArgs.GiftPackage] = function ()
							slot8_1:GetNormalByID(slot3_1):increaseBuyCount()
						end,
						[ShopArgs.NewServerShop] = function ()
							slot8_1:GetNormalByID(slot3_1):increaseBuyCount()
						end,
						[ShopArgs.SkinShop] = function ()
							assert(false, "must be used ShoppingCommand")
						end,
						[ShopArgs.SkinShopTimeLimit] = function ()
							assert(false, "must be used ShoppingCommand")
						end,
						[ShopArgs.guildShop] = function ()
							local slot0
							slot0 = getProxy(ShopsProxy):getGuildShop()

							slot0:getGoodsById(slot3_1):reduceBuyCount()
							slot8_1:updateGuildShop(slot0)
						end,
						[ShopArgs.WorldShop] = function ()
							local slot0
							slot0 = nowWorld()

							slot0:UpdateWorldShopGoods({
								{
									goods_id = slot3_1,
									count = slot4_1
								}
							})
						end,
						[ShopArgs.WorldCollection] = function ()
							local slot0
							slot0 = nowWorld()

							slot0:UpdateWorldShopGoods({
								{
									goods_id = slot3_1,
									count = slot4_1
								}
							})
						end,
						[ShopArgs.CruiseSkin] = function ()
							slot8_1:GetNormalByID(slot3_1):increaseBuyCount()
						end,
						[ShopArgs.CruiseGearSkin] = function ()
							slot8_1:GetNormalByID(slot3_1):increaseBuyCount()
						end
					})
				end

				slot6_1:updatePlayer(slot1_3)

				if slot5_1.group > 0 then
					slot8_1:updateNormalGroupList(slot5_1.group, slot5_1.group_buy_count)
				end

				if slot5_1.genre == ShopArgs.CruiseSkin or slot5_1.genre == ShopArgs.CruiseGearSkin then
					slot8_1:UpdateCruiseShop()
				end

				switch(slot5_1.effect_args, {
					[ShopArgs.EffecetShipBagSize] = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("shop_extendship_success"))
					end,
					[ShopArgs.EffecetEquipBagSize] = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("shop_extendequip_success"))
					end,
					[ShopArgs.EffectCommanderBagSize] = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("shop_extendcommander_success"))
					end,
					[ShopArgs.EffectSpWeaponBagSize] = function ()
						pg.TipsMgr.GetInstance():ShowTips(i18n("shop_spweapon_success"))
					end
				})

				if slot5_1.limit_args then
					for slot6, slot7 in ipairs(slot5_1.limit_args) do
						if type(slot7) == "table" and (slot5_1.type == DROP_TYPE_DORM3D_FURNITURE or slot5_1.type == DROP_TYPE_DORM3D_GIFT) then
							if slot7[1] == "dailycount" then
								if slot5_1.type == DROP_TYPE_DORM3D_FURNITURE then
									getProxy(ApartmentProxy):AddDailyFurnitureShopCount(slot5_1.effect_args[1], slot5_1.effect_args[2] or 1)
								elseif slot5_1.type == DROP_TYPE_DORM3D_GIFT then
									getProxy(ApartmentProxy):AddDailyGiftShopCount(slot5_1.effect_args[1], slot5_1.effect_args[2] or 1)
								end
							elseif slot7[1] == "count" then
								if slot5_1.type == DROP_TYPE_DORM3D_FURNITURE then
									getProxy(ApartmentProxy):AddPermanentFurnitureShopCount(slot5_1.effect_args[1], slot5_1.effect_args[2] or 1)
								elseif slot5_1.type == DROP_TYPE_DORM3D_GIFT then
									getProxy(ApartmentProxy):AddPermanentGiftShopCount(slot5_1.effect_args[1], slot5_1.effect_args[2] or 1)
								end
							end
						end
					end
				end

				if slot5_1.group_limit > 0 and (slot5_1.type == DROP_TYPE_DORM3D_FURNITURE or slot5_1.type == DROP_TYPE_DORM3D_GIFT) then
					if slot5_1.type == DROP_TYPE_DORM3D_FURNITURE then
						getProxy(ApartmentProxy):AddDailyFurnitureShopCount(slot5_1.effect_args[1], slot5_1.effect_args[2] or 1)
					elseif slot5_1.type == DROP_TYPE_DORM3D_GIFT then
						getProxy(ApartmentProxy):AddDailyGiftShopCount(slot5_1.effect_args[1], slot5_1.effect_args[2] or 1)
					end
				end

				slot3 = {}

				if slot5_1.type == 0 then
					slot0_1:sendNotification(GAME.EXTEND, {
						id = slot3_1,
						count = slot4_1
					})
				else
					slot3 = PlayerConst.addTranDrop(slot0.drop_list)

					if not slot2_1.silentTip then
						pg.TipsMgr.GetInstance():ShowTips(i18n("common_buy_success"))
					end
				end

				if not slot2_1.isQuickShopping then
					slot0_1:sendNotification(GAME.SHOPPING_DONE, {
						id = slot3_1,
						shopType = slot2_3,
						normalList = slot8_1:GetNormalList(),
						normalGroupList = slot8_1:GetNormalGroupList(),
						awards = slot3
					})
				end

				return
			end

			originalPrint(slot0.result)

			if slot0.result == 4400 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shopping_error_time_limit"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
			end
		end)
	end)
end

return slot0
