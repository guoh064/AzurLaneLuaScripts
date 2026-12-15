slot0 = class("SkinShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot11, slot12, slot14, slot3_1, slot4_1, slot5_1, slot6_1, slot9_1, slot10_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.count
	slot5_1 = ShopConst.GetShopConfig(slot3_1)

	if not slot3_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_shopId_noFound"))

		return
	end

	if slot4_1 == 0 then
		return
	end

	slot6_1 = getProxy(ShopsProxy)
	slot7 = slot6_1:getShopStreet()
	slot8 = false
	slot9_1 = slot5_1.resource_num * slot4_1
	slot10_1 = getProxy(PlayerProxy)
	slot11 = slot10_1:getData()

	if slot5_1.limit_args then
		for slot15, slot16 in ipairs(slot5_1.limit_args) do
			if type(slot16) == "table" and slot16[1] == "level" and slot11.level < slot16[2] then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_limit_level", slot16[2]))

				return
			end
		end
	end

	if slot5_1.discount ~= 0 and CommonCommodity.InCommodityDiscountTime(slot5_1.id) then
		slot9_1 = slot9_1 * (100 - slot5_1.discount) / 100
	end

	if slot11[id2res(slot5_1.resource_type)] < slot9_1 then
		slot12 = Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot5_1.resource_type
		}):getName()

		if slot5_1.resource_type == 1 then
			slot14 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

			GoShoppingMsgBox(slot14, ChargeScene.TYPE_ITEM, {
				{
					59001,
					slot9_1 - slot11[id2res(slot5_1.resource_type)],
					slot9_1
				}
			})
		elseif slot5_1.resource_type == 4 or slot5_1.resource_type == 14 then
			GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)
			pg.TrackerMgr.GetInstance():Tracking(TRACKING_BUILD_OR_SKIN_FAILD)
		elseif not ItemTipPanel.ShowItemTip(DROP_TYPE_RESOURCE, slot5_1.resource_type) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buyProp_noResource_error", slot12))
		end

		return
	end

	seriesAsync({}, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(16001, {
			id = slot3_1,
			number = slot4_1
		}, 16002, function (slot0_3)
			local slot2, slot3
			if slot0_3.result == 0 then
				local slot1_3
				slot1_3 = {}
				slot2 = slot10_1:getData()

				slot2:consume({
					[id2res(slot5_1.resource_type)] = slot9_1
				})

				slot3 = nil

				switch(slot5_1.genre, {
					[ShopArgs.SkinShop] = function ()
						local slot1
						slot1_3 = PlayerConst.addTranDrop(slot0_3.drop_list)
						slot1 = getProxy(ShipSkinProxy)

						slot1:addSkin(ShipSkin.New({
							id = slot5_1.effect_args[1]
						}))
					end,
					[ShopArgs.SkinShopTimeLimit] = function ()
						local slot0, slot1, slot2, slot4
						slot0 = slot5_1.effect_args[1]
						slot1 = getProxy(ShipSkinProxy)
						slot2 = slot1:getSkinById(slot0)

						if slot2 and slot2:isExpireType() then
							slot1:addSkin(ShipSkin.New({
								id = slot0,
								end_time = slot5_1.time_second * slot4_1 + slot2.endTime
							}))
						elseif not slot2 then
							slot4 = pg.TimeMgr.GetInstance()

							slot1:addSkin(ShipSkin.New({
								id = slot0,
								end_time = slot5_1.time_second * slot4_1 + slot4:GetServerTime()
							}))
						end
					end
				})
				slot10_1:updatePlayer(slot2)

				if slot5_1.group > 0 then
					slot6_1:updateNormalGroupList(slot5_1.group, slot5_1.group_buy_count)
				end

				slot0_1:sendNotification(GAME.SKIN_SHOPPIGN_DONE, {
					id = slot3_1,
					shopType = slot3,
					normalList = slot6_1:GetNormalList(),
					normalGroupList = slot6_1:GetNormalGroupList(),
					awards = slot1_3
				})

				return
			end

			originalPrint(slot0_3.result)

			if slot0_3.result == 4400 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("shopping_error_time_limit"))
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0_3.result))
			end
		end)
	end)
end

return slot0
