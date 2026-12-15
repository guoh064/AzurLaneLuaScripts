local slot0_0
slot0_0 = class("ChargeOrPurchaseHandler", pm.Mediator)

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)
	pg.m02:registerMediator(slot0)
end

slot0_0.ChargeOrPurchaseAsyn = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = nil

	seriesAsync({
		function (slot0_2)
			local slot1
			slot1 = slot0_1

			slot1:FetchFirstChargeIds(slot1_1, function (slot0)
				slot3_1 = slot0

				slot0_2()
			end)
		end,
		function (slot0)
			slot0_1:ChargeOrPurchase(slot3_1, slot1_1)
			slot0()
		end
	}, slot2)
end

slot0_0.FetchFirstChargeIds = function(slot0, slot1, slot2_1)
	local slot4, slot3_1
	if not slot1:isChargeType() then
		slot2_1()

		return
	end

	slot3_1 = getProxy(ShopsProxy)

	slot4 = function()
		slot2_1(slot3_1:getFirstChargeList())
	end

	if slot3_1:ShouldRefreshChargeList() then
		pg.m02:sendNotification(GAME.GET_CHARGE_LIST, {
			callback = slot4
		})
	else
		slot4()
	end
end

slot0_0.ChargeOrPurchase = function(slot0, slot1, slot2)
	if slot2:isChargeType() then
		if slot2:isMonthCard() or slot2:isGiftBox() or slot2:isItemBox() or slot2:isPassItem() then
			return slot0:ChargeMonthCardAndGiftPack(slot1, slot2)
		elseif slot2:isGem() then
			return slot0:ChargeGem(slot1, slot2)
		end
	else
		slot0:PurchaseItem(slot2)
	end
end

slot0_0.PurchaseItem = function(slot0_1, slot1_1)
	local slot2, slot3_1
	slot2 = slot1_1:getDropInfo()

	assert(slot2.type == DROP_TYPE_ITEM)

	slot3_1 = Item.getConfigData(slot2.id)

	slot0_1:ShowMsgBox({
		isLocalPrice = false,
		isChargeType = false,
		isMonthCard = false,
		commodity = slot1_1,
		icon = slot3_1.icon,
		name = slot3_1.name,
		tipExtra = i18n("charge_title_getitem"),
		extraItems = slot1_1:GetDropList(),
		price = slot1_1:getConfig("resource_num"),
		tagType = slot1_1:getConfig("tag"),
		onYes = function ()
			slot0_1:Purchase(slot3_1.name, slot1_1)
		end
	})
end

slot0_0.ChargeMonthCardAndGiftPack = function(slot0_1, slot1, slot2_1)
	local slot5, slot7, slot8
	slot5 = slot2_1:GetGemCnt()
	slot7, slot8 = slot2_1:GetChargeTip()

	slot0_1:ShowMsgBox({
		isChargeType = true,
		commodity = slot2_1,
		infoTip = slot2_1:GetInfoTip(),
		icon = "chargeicon/" .. slot2_1:getConfig("picture"),
		name = slot2_1:getConfig("name_display"),
		tipExtra = slot7,
		extraItems = slot2_1:GetExtraServiceItem(),
		price = slot2_1:getConfig("money"),
		isLocalPrice = slot2_1:IsLocalPrice(),
		tagType = (table.contains(slot1, slot2_1.id) or slot2_1:firstPayDouble()) and 4 or slot2_1:getConfig("tag"),
		isMonthCard = slot2_1:isMonthCard(),
		tipBonus = slot8,
		bonusItem = slot2_1:GetBonusItem(),
		extraDrop = slot2_1:GetExtraDrop(),
		descExtra = slot2_1:getConfig("descrip_extra"),
		onYes = function ()
			slot0_1:Charge(slot2_1)
		end
	})
end

slot0_0.ChargeGem = function(slot0_1, slot1, slot2_1)
	local slot4, slot6, slot9, slot10, slot11, slot12
	slot4 = slot2_1:getConfig("gem")
	slot6 = table.contains(slot1, slot2_1.id) or slot2_1:firstPayDouble()
	slot9 = slot2_1:getConfig("name_display")
	slot10 = slot2_1:getConfig("money")
	slot11 = slot2_1:IsLocalPrice()
	slot12 = i18n("charge_start_tip", slot2_1:getConfig("money"), slot6 and slot4 + slot2_1:getConfig("gem") or slot4 + slot2_1:getConfig("extra_gem"))

	slot0_1:ShowMsgBox({
		isChargeType = true,
		commodity = slot2_1,
		infoTip = slot2_1:GetInfoTip(),
		icon = "chargeicon/" .. slot2_1:getConfig("picture"),
		name = slot9,
		price = slot10,
		isLocalPrice = slot11,
		tagType = slot6 and 4 or slot2_1:getConfig("tag"),
		normalTip = slot12,
		onYes = function ()
			slot0_1:Charge(slot2_1)
		end
	})
end

slot0_0.ShowMsgBox = function(slot0, slot1)
	slot0:addSubLayers(Context.New({
		mediator = ChargeItemPanelMediator,
		viewComponent = ChargeItemPanelLayer,
		data = {
			panelConfig = slot1
		}
	}))
end

slot0_0.Purchase = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = pg.MsgboxMgr.GetInstance()

	slot3:ShowMsgBox({
		content = i18n("charge_scene_buy_confirm", slot2_1:getConfig("resource_num"), slot1),
		onYes = function ()
			pg.m02:sendNotification(GAME.SHOPPING, {
				count = 1,
				id = slot2_1.id
			})
		end
	})
end

slot0_0.Charge = function(slot0, slot1)
	if ChargeConst.isNeedSetBirth() then
		slot0:addSubLayers(Context.New({
			mediator = ChargeBirthdayMediator,
			viewComponent = ChargeBirthdayLayer,
			data = {}
		}))
	else
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = slot1.id
		})
	end
end

slot0_0.addSubLayers = function(slot0, slot1, slot2, slot3)
	local slot5
	assert(isa(slot1, Context), "should be an instance of Context")

	slot5 = getProxy(ContextProxy):getCurrentContext()

	if slot2 then
		while slot5.parent do
			slot5 = slot5.parent
		end
	end

	slot0:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = slot5,
		context = slot1,
		callback = slot3
	})
end

slot0_0.Dispose = function(slot0)
	pg.m02:removeMediator(slot0.__cname)
end

return slot0_0
