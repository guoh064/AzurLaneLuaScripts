local slot0_0
slot0_0 = class("SkinCoupunShoppingCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot7, slot10, slot11, slot12, slot16, slot17, slot3_1, slot4_1, slot6_1, slot8_1, slot9_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shopId
	slot4_1 = slot2.cnt
	slot5 = getProxy(ShipSkinProxy)
	slot6_1 = _.detect(slot5:GetAllSkins(), function (slot0)
		return slot0.id == slot3_1
	end)

	if not slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_shopId_noFound"))

		return
	end

	if not slot6_1:canPurchase() then
		return
	end

	slot7 = slot6_1:getSkinId()
	slot8_1 = getProxy(ShipSkinProxy)
	slot9_1 = ShipSkin.New({
		id = slot7
	})

	slot10 = function(slot0_2)
		local slot3, slot1_2
		slot1_2 = slot6_1:getConfig("resource_num") - slot0_2.discount

		if getProxy(PlayerProxy):getRawData()[id2res(slot6_1:getConfig("resource_type"))] < slot1_2 then
			GoShoppingMsgBox(i18n("switch_to_shop_tip_3", i18n("word_gem")), ChargeScene.TYPE_DIAMOND)

			return
		end

		slot3 = pg.ConnectionMgr.GetInstance()

		slot3:Send(11202, {
			cmd = 1,
			activity_id = slot0_2.actId,
			arg1 = slot3_1,
			arg2 = slot4_1,
			arg_list = {}
		}, 11203, function (slot0)
			local slot1
			if slot0.result == 0 then
				SkinCouponActivity.UseSkinCoupon(slot0_2.actId)
				slot8_1:addSkin(slot9_1)

				slot1 = getProxy(PlayerProxy):getData()

				slot1:consume({
					[id2res(slot6_1:getConfig("resource_type"))] = slot1_2
				})
				getProxy(PlayerProxy):updatePlayer(slot1)
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_buy_success"))
				slot0_1:sendNotification(GAME.SKIN_COUPON_SHOPPING_DONE, {
					id = slot3_1,
					awards = {}
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
			end
		end)
	end

	slot11 = {}
	slot12 = SkinCouponActivity.GetSkinCouponActivities(slot3_1)

	if #slot12 == 0 then
		return
	end

	slot16 = {
		function (slot0)
			return -slot0:GetDiscountPrice()
		end
	}

	slot17 = function(slot0)
		return slot0.id
	end

	slot16[2] = slot17

	table.sort(slot12, CompareFuncs(slot16))

	for slot16, slot17 in ipairs(slot12) do
		if slot17:GetCanUsageCnt() > 0 then
			table.insert(slot11, {
				actId = slot17.id,
				drop = Drop.New({
					count = 1,
					type = DROP_TYPE_VITEM,
					id = slot17:GetItemId()
				}),
				discount = slot17:GetDiscountPrice()
			})
		end
	end

	slot0_1:sendNotification(GAME.OPEN_SKIN_COUPON_MULTI_MSG_BOX, {
		itemList = slot11,
		unuseItemList = slot0_0.GetAllSkinCouponList(slot3_1),
		skinId = slot7,
		skinName = slot9_1.skinName,
		price = slot6_1:getConfig("resource_num"),
		onYes = slot10
	})
end

slot0_0.GetAllSkinCouponList = function(slot0)
	local slot1
	slot1 = slot0_0.GetActivitySkinCouponList(slot0)

	table.insertto(slot1, slot0_0.GetSkinCouponList())
	table.sort(slot1, CompareFuncs({
		function (slot0)
			return -slot0.discount
		end,
		function (slot0)
			return slot0.id
		end
	}))

	return slot1
end

slot0_0.GetActivitySkinCouponList = function(slot0)
	local slot1, slot2, slot8
	slot1 = {}
	slot2 = {}
	slot3 = ipairs
	slot4 = pg.activity_template.get_id_list_by_type[ActivityConst.ACTIVITY_TYPE_SKIN_COUPON] or {}

	for slot6, slot7 in slot3(slot4) do
		slot8 = getProxy(ActivityProxy):RawGetActivityById(slot7)

		if slot8 and not slot8:isEnd() and not slot8:IncludeShop(slot0) then
			table.insert(slot2, slot8)
		end
	end

	for slot6, slot7 in ipairs(slot2) do
		if slot7:GetCanUsageCnt() > 0 then
			table.insert(slot1, {
				actId = slot7.id,
				drop = Drop.New({
					count = 1,
					type = DROP_TYPE_VITEM,
					id = slot7:GetItemId()
				}),
				discount = slot7:GetDiscountPrice()
			})
		end
	end

	return slot1
end

slot0_0.GetSkinCouponList = function()
	local slot0, slot1, slot2
	slot0 = slot0_0.GetVoucherDropList()
	slot1 = slot0_0.GetExclusiveDiscountDropList()

	if #slot0 <= 0 and #slot1 <= 0 then
		return {}
	end

	slot2 = {}

	for slot6, slot7 in ipairs(slot0) do
		table.insert(slot2, slot7)
	end

	for slot6, slot7 in ipairs(slot1) do
		table.insert(slot2, slot7.id)
	end

	return slot2
end

slot0_0.GetVoucherDropList = function()
	local slot0
	slot0 = {}

	for slot5, slot6 in pairs(getProxy(BagProxy):GetSkinShopDiscountItemList()) do
		table.insert(slot0, {
			drop = {
				count = 1,
				type = DROP_TYPE_ITEM,
				id = slot6.id
			},
			discount = slot6:getConfig("usage_arg")[2]
		})
	end

	return slot0
end

slot0_0.GetExclusiveDiscountDropList = function()
	local slot0
	slot0 = {}

	for slot5, slot6 in pairs(getProxy(BagProxy):getRawData()) do
		table.insert(slot0, {
			drop = {
				count = 1,
				type = DROP_TYPE_ITEM,
				id = slot6.id
			},
			discount = slot6:getConfig("usage_arg")[2]
		})
	end

	return slot0
end

return slot0_0
