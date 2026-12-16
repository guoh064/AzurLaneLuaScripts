local slot0_0
slot0_0 = class("ActivityShopPage", import(".BaseShopPage"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)
end

slot0_0.getBGM = function(slot0)
	return string.format("ActivityShop%s", slot0.shop.activityId)
end

slot0_0.GetPaintingName = function(slot0)
	local slot1
	assert(slot0.shop)

	slot1 = pg.activity_template[slot0.shop.activityId]
	slot3 = getProxy(ActivityProxy):checkHxActivity(slot0.shop.activityId)

	if slot1 and slot1.config_client then
		if slot1.config_client.use_secretary or slot3 then
			slot6 = getProxy(SettingsProxy):getCurrentSecretaryIndex()
			slot0.tempFlagShip = getProxy(BayProxy):getShipById(getProxy(PlayerProxy):getData().characters[1])

			return slot0.tempFlagShip:getPainting(), true, "build"
		elseif slot1.config_client.painting then
			return slot1.config_client.painting, true
		end
	end

	return "aijiang_pt"
end

slot0_0.GetBg = function(slot0, slot1)
	return slot1:getBgPath()
end

slot0_0.GetPaintingEnterVoice = function(slot0)
	slot1, slot2, slot3 = slot0.shop:GetEnterVoice()

	return slot2, slot1, slot3
end

slot0_0.GetPaintingCommodityUpdateVoice = function(slot0)
	slot1, slot2, slot3 = slot0.shop:GetPurchaseVoice()

	return slot2, slot1, slot3
end

slot0_0.GetPaintingAllPurchaseVoice = function(slot0)
	slot1, slot2, slot3 = slot0.shop:GetPurchaseAllVoice()

	return slot2, slot1, slot3
end

slot0_0.GetPaintingTouchVoice = function(slot0)
	slot1, slot2, slot3 = slot0.shop:GetTouchVoice()

	return slot2, slot1, slot3
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0.scrollRectSpecial = slot0._tf:Find("scrollRectSpecial")
	slot0.groupList = UIItemList.New(slot0.scrollRectSpecial:Find("viewport/view"), slot0.scrollRectSpecial:Find("viewport/view/group"))
end

slot0_0.OnInit = function(slot0)
end

slot0_0.OnUpdatePlayer = function(slot0)
	slot0:RefreshResItemList()
end

slot0_0.GetResDataList = function(slot0)
	return slot0.shop:GetResList()
end

slot0_0.OnSetUp = function(slot0)
	slot0:SetResIcon()
	slot0:UpdateTip()
end

slot0_0.OnUpdateAll = function(slot0)
	slot0:InitCommodities()
	slot0:RefreshResItemList()
end

slot0_0.OnUpdateCommodity = function(slot0, slot1)
	local slot2
	if slot0.shop:HasNpcLimit() then
		slot0:OnUpdateAll()

		return
	end

	slot2 = nil

	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.goodsVO.id == slot1.id then
			slot2 = slot7

			break
		end
	end

	if slot2 then
		slot3, slot4, slot5 = slot0.shop:getBgPath()

		slot2:update(slot1, nil, slot4, slot5)
	end

	slot0:RefreshResItemList()
end

slot0_0.SetResIcon = function(slot0, slot1)
	slot0:RefreshResItemList()
end

slot0_0.RefreshUI = function(slot0)
	setActive(slot0.tipTextGo, true)
	setActive(slot0.helpBtn, false)
	setActive(slot0.resolveBtn, false)
	setActive(slot0.refreshBtn, false)
end

slot0_0.UpdateTip = function(slot0)
	slot0.tipText.text = "<size=" .. (#slot0.shop:GetResList() > 1 and 25 or 27) .. ">" .. i18n("activity_shop_lable", slot0.shop:getOpenTime()) .. "</size>"
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ActivityGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.tf, function ()
		local slot0
		slot0 = slot0_1

		slot0:OnClickCommodity(slot2_1.goodsVO, function (slot0, slot1)
			slot0_1:OnPurchase(slot0, slot1)
		end)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot5, slot6, slot7 = slot0.shop:getBgPath()

	slot3:update(slot0.displays[slot1 + 1], nil, slot6, slot7)
end

slot0_0.TipPurchase = function(slot0, slot1, slot2, slot3, slot4)
	local slot8
	slot5, slot6 = slot1:GetTranCntWhenFull(slot2)

	if slot5 > 0 then
		slot8 = pg.MsgboxMgr.GetInstance()

		slot8:ShowMsgBox({
			content = i18n("pt_shop_tran_tip", math.max(slot2 - slot5, 0), slot3, slot5 * slot6.count, slot6:getConfig("name")),
			onYes = slot4
		})
	else
		slot4()
	end
end

slot0_0.OnPurchase = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot1:getDropInfo()

	if slot3.type == DROP_TYPE_ITEM then
		slot4 = getProxy(BagProxy):RawGetItemById(slot3.id)

		if slot4 and slot4:IsShipExpType() and slot4:IsMaxCnt() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("item_is_max_cnt"))

			return
		end
	end

	slot0:emit(NewShopMainMediator.ON_ACT_SHOPPING, slot0.shop.activityId, 1, slot1.id, slot2)
end

slot0_0.OnClickCommodity = function(slot0, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot8, slot9
	slot3 = slot1:CheckCntLimit()

	if not slot3 then
		return
	end

	if slot3 and not slot1:CheckArgLimit() then
		slot5, slot6, slot7, slot8 = slot1:CheckArgLimit()

		if slot6 == ShopArgs.LIMIT_ARGS_META_SHIP_EXISTENCE then
			pg.TipsMgr.GetInstance():ShowTips(i18n("meta_shop_exchange_limit_tip", (ShipGroup.getDefaultShipConfig(slot8) or {}).name or ""))
		elseif slot6 == ShopArgs.LIMIT_ARGS_SALE_START_TIME then
			slot9 = {
				year = slot8[1][1],
				month = slot8[1][2],
				day = slot8[1][3],
				hour = slot8[2][1],
				min = slot8[2][2],
				sec = slot8[2][3]
			}

			pg.TipsMgr.GetInstance():ShowTips(i18n("meta_shop_exchange_limit_2_tip", slot9.year, slot9.month, slot9.day, slot9.hour, slot9.min, slot9.sec))
		end

		return
	end

	slot0_0.super.OnClickCommodity(slot0, slot1, slot2)
end

slot0_0.Show = function(slot0_1)
	local slot1
	slot1 = pg.activity_template[slot0_1.shop.activityId]

	if slot1 and slot1.config_client and slot1.config_client.category then
		setActive(go(slot0_1.lScrollrect), false)
		setActive(slot0_1.scrollRectSpecial, true)
		slot0_1.groupList:make(function (slot0, slot1, slot2)
			local slot4
			if slot0 == UIItemList.EventUpdate then
				local slot3_2
				slot3_2 = slot0_1.splitCommodities[slot1 + 1]

				setText(slot2:Find("title/name"), i18n(slot0_1.spiltNameCodes[slot1 + 1]))

				slot4 = UIItemList.New(slot2:Find("items"), slot2:Find("items/ActivityShopNewTpl"))

				slot4:make(function (slot0, slot1, slot2)
					local slot5, slot6, slot7
					if slot0 == UIItemList.EventUpdate then
						local slot3_3
						slot3_3 = ActivityGoodsCard.New(slot2)
						slot0_1.cards[slot2] = slot3_3

						onButton(slot0_1, slot3_3.tf, function ()
							slot0_1:OnClickCommodity(slot3_3.goodsVO, function (slot0, slot1)
								slot0_1:OnPurchase(slot0, slot1)
							end)
						end, SFX_PANEL)

						slot5, slot6, slot7 = slot0_1.shop:getBgPath()

						slot3_3:update(slot3_2[slot1 + 1], nil, slot6, slot7)
					end
				end)
				slot4:align(#slot3_2)
			end
		end)
		slot0_1.groupList:align(#slot0_1.splitCommodities)

		slot0_1.canvasGroup.alpha = 1
		slot0_1.canvasGroup.blocksRaycasts = true
	else
		setActive(go(slot0_1.lScrollrect), true)

		if slot0_1.scrollRectSpecial then
			setActive(slot0_1.scrollRectSpecial, false)
		end

		slot0_0.super.Show(slot0_1)
	end

	if slot0_1.shop:GetBGM() ~= "" then
		pg.BgmMgr.GetInstance():Push(slot0_1.__cname, slot0_1.shop:GetBGM())
	end
end

slot0_0.Hide = function(slot0)
	local slot1
	slot1 = pg.activity_template[slot0.shop.activityId]

	if slot1 and slot1.config_client and slot1.config_client.category then
		for slot5, slot6 in pairs(slot0.cards) do
			slot6:Dispose()
		end

		slot0.splitCommodities = {}
		slot0.spiltNameCodes = {}
		slot0.cards = {}
		slot0.canvasGroup.alpha = 0
		slot0.canvasGroup.blocksRaycasts = false
	else
		slot0_0.super.Hide(slot0)
	end

	setActive(go(slot0.lScrollrect), true)

	if slot0.scrollRectSpecial then
		setActive(slot0.scrollRectSpecial, false)
	end

	if slot0.shop:GetBGM() ~= "" then
		pg.BgmMgr.GetInstance():Pop(slot0.__cname)
	end
end

slot0_0.SetUp = function(slot0, slot1, slot2, slot3)
	slot0:SetShop(slot1)
	slot0:InitCommodities()

	slot0.cards = {}

	slot0:Show()
	slot0:SetPlayer(slot2)
	slot0:SetItems(slot3)
	slot0:InitCommodities()
	slot0:OnSetUp()
	slot0:SetPainting()
	slot0:RefreshUI()
end

slot0_0.InitCommodities = function(slot0)
	local slot1
	slot1 = pg.activity_template[slot0.shop.activityId]

	if slot1 and slot1.config_client and slot1.config_client.category then
		slot0.splitCommodities = slot0.shop:GetSplitCommodities()
		slot0.spiltNameCodes = slot0.shop:GetSplitNameCodes()

		slot0.groupList:align(#slot0.splitCommodities)
	else
		slot0_0.super.InitCommodities(slot0)
	end
end

return slot0_0
