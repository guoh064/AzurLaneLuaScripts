local slot0_0, slot1_0, slot2_0
slot0_0 = class("NewProbabilitySkinShopView", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ProbabilitySkinShopItem"
end

slot0_0.OnLoaded = function(slot0)
	slot0.purchaseBtn = slot0._tf:Find("frame")
	slot0.tipTxt = slot0._tf:Find("tip/Text"):GetComponent(typeof(Text))
	slot0.icon = slot0._tf:Find("frame/icon/Image"):GetComponent(typeof(Image))
	slot0.tag = slot0._tf:Find("frame/icon/tag"):GetComponent(typeof(Image))
	slot0.nameTxt = slot0._tf:Find("frame/name/Text"):GetComponent(typeof(Text))
	slot0.priceTxt = slot0._tf:Find("frame/price"):GetComponent(typeof(Text))
	slot0.descTxt = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.limitTxt = slot0._tf:Find("frame/count"):GetComponent(typeof(Text))
	slot0.uiList = UIItemList.New(slot0._tf:Find("frame/awards"), slot0._tf:Find("frame/awards/award"))

	slot0._tf:SetSiblingIndex(2)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:UpdateCommodity(slot1)
	slot0:UpdateTip()
end

slot0_0.Flush = function(slot0, slot1)
	slot0:UpdateCommodity(slot1)
end

slot1_0 = function(slot0)
	return ({
		"hot",
		"new_tag",
		"tuijian",
		"shuangbei_tag",
		"activity",
		"xianshi"
	})[slot0] or "hot"
end

slot2_0 = function(slot0, slot1)
	local slot2_1
	slot2_1 = slot1:getConfig("display")

	slot0.uiList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2_1[slot1 + 1]

			updateDrop(slot2, {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			})
		end
	end)
	slot0.uiList:align(#slot2_1)
end

slot0_0.UpdateCommodity = function(slot0_1, slot1_1)
	local slot3, slot4
	slot0_1.icon.sprite = LoadSprite("ChargeIcon/" .. slot1_1:getConfig("picture"))
	slot3 = slot0_1.icon

	slot3:SetNativeSize()

	slot0_1.nameTxt.text = slot1_1:getConfig("name_display")
	slot0_1.priceTxt.text = GetMoneySymbol() .. slot1_1:getConfig("money")
	slot0_1.limitTxt.text = slot1_1:GetLimitDesc()
	slot0_1.descTxt.text = slot1_1:getConfig("descrip")
	slot0_1.tag.sprite = LoadSprite("chargeTag", slot1_0(slot1_1:getConfig("tag")))
	slot4 = slot0_1.tag

	slot4:SetNativeSize()
	slot2_0(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.purchaseBtn, function ()
		if slot1_1:canPurchase() then
			slot0_1:OnCharge(slot1_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))
		end
	end, SFX_PANEL)
end

slot0_0.OnCharge = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1
	slot3 = slot2_1:GetExtraServiceItem()

	slot0_1:emit(NewProbabilitySkinShopMediator.OPEN_CHARGE_ITEM_PANEL, {
		isChargeType = true,
		isMonthCard = false,
		commodity = slot1,
		infoTip = slot2_1:GetInfoTip(),
		icon = "chargeicon/" .. slot2_1:getConfig("picture"),
		name = slot2_1:getConfig("name_display"),
		tipExtra = i18n("charge_title_getitem"),
		extraItems = slot3,
		price = slot2_1:getConfig("money"),
		isLocalPrice = slot2_1:IsLocalPrice(),
		tagType = slot2_1:getConfig("tag"),
		descExtra = slot2_1:getConfig("descrip_extra"),
		limitArgs = slot2_1:getConfig("limit_args"),
		onYes = function ()
			if ChargeConst.isNeedSetBirth() then
				slot0_1:emit(NewProbabilitySkinShopMediator.OPEN_CHARGE_BIRTHDAY)
			else
				slot0_1:emit(NewProbabilitySkinShopMediator.CHARGE, slot2_1.id)
			end
		end
	})
end

slot0_0.UpdateTip = function(slot0)
	slot0.tipTxt.text = i18n("probabilityskinshop_tip")
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
