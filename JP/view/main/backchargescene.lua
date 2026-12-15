local slot0_0
slot0_0 = class("ChargeScene", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "BackChargeUI"
end

slot0_0.init = function(slot0)
end

slot0_0.didEnter = function(slot0)
	slot0.diamondPanel = findTF(slot0._tf, "frame/viewContainer/diamondPanel")
	slot0.blurPanel = slot0._tf:Find("blur_panel")
	slot0.detail = slot0.blurPanel:Find("detail")
	slot0.damondItems = {}

	setText(findTF(slot0._tf, "frame/viewContainer/leftPanel/desc"), i18n("Supplement_pay2"))
	setText(findTF(slot0._tf, "tip"), i18n("Supplement_pay5"))
	slot0:initDamonds()
	slot0:refundUpdate()
end

slot0_0.refundUpdate = function(slot0)
	local slot1
	slot0:updateDamondsData()
	slot0:sortDamondItems()

	if #slot0.tempDamondVOs <= 0 then
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			modal = true,
			hideNo = true,
			hideClose = true,
			content = i18n("Supplement_pay3"),
			onYes = function ()
				Application.Quit()
			end
		})
	end
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setChargedList = function(slot0, slot1)
	slot0.chargedList = slot1
end

slot0_0.initDamonds = function(slot0)
	slot0.diamondUIItemList = slot0:initDiamondList(slot0.diamondPanel)
end

slot0_0.confirm = function(slot0, slot1)
	if not slot1 then
		return
	end

	slot0:emit(BackChargeMediator.CHARGE, slot1.id)
end

slot0_0.initDiamondList = function(slot0_1, slot1)
	local slot6, slot4_1, slot5_1
	slot4_1 = function(slot0)
		local slot1_2
		slot1_2 = BackChargeDiamondCard.New(slot0, slot0_1)

		onButton(slot0_1, slot1_2.tr, function ()
			slot0_1:confirm(slot1_2.goods)
		end, SFX_PANEL)

		slot0_1.damondItems[slot0] = slot1_2
	end

	slot5_1 = function(slot0, slot1)
		local slot2, slot3
		slot2 = slot0_1.damondItems[slot1]

		if not slot2 then
			slot4_1(slot1)

			slot2 = slot0_1.damondItems[slot1]
		end

		slot3 = slot0_1.tempDamondVOs[slot0 + 1]

		if slot3 then
			slot2:update(slot3, slot0_1.player, slot0_1.firstChargeIds)
		end
	end

	slot6 = UIItemList.New(slot1:Find("content"), slot1:Find("ItemTpl"))

	slot6:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot4_1(go(slot2))
		elseif slot0 == UIItemList.EventUpdate then
			slot5_1(slot1, go(slot2))
		end
	end)

	return slot6
end

slot0_0.updateDamondsData = function(slot0)
	local slot6
	slot1 = pg.pay_data_display
	slot0.damondItemVOs = {}
	slot6 = getProxy(PlayerProxy):getRefundInfo()
	slot7 = getProxy(ServerProxy):getLastServer(getProxy(UserProxy):getData().uid)
	slot6 = slot6 or {}

	for slot11 = 1, #slot6 do
		slot12 = Goods.Create({
			shop_id = slot6[slot11].shopId
		}, Goods.TYPE_CHARGE)
		slot12.buyTime = slot6[slot11].buyTime
		slot12.refundTime = slot6[slot11].refundTime

		table.insert(slot0.damondItemVOs, slot12)
	end
end

slot0_0.sortDamondItems = function(slot0_1)
	if slot0_1.damondItemVOs == nil then
		return
	end

	slot0_1.tempDamondVOs = {}

	for slot4, slot5 in ipairs(slot0_1.damondItemVOs) do
		if slot5:isChargeType() then
			slot5:updateBuyCount(slot0_1:getBuyCount(slot0_1.chargedList, slot5.id))
			table.insert(slot0_1.tempDamondVOs, slot5)
		end
	end

	table.sort(slot0_1.tempDamondVOs, function (slot0, slot1)
		local slot3, slot5, slot6, slot7, slot8, slot9, slot10, slot11
		slot3 = not table.contains(slot0_1.firstChargeIds, slot0.id) and slot0:firstPayDouble() and 1 or 0
		slot5 = not table.contains(slot0_1.firstChargeIds, slot1.id) and slot1:firstPayDouble() and 1 or 0
		slot6 = 0
		slot7 = 0
		slot8 = nil

		if slot6 ~= slot7 then
			return slot6 < slot7
		end

		slot9 = slot0:getConfig("tag") == 2 and 1 or 0
		slot10 = slot1:getConfig("tag") == 2 and 1 or 0

		if slot3 == slot5 and slot9 == slot10 then
			return slot0.id < slot1.id
		else
			slot11 = slot5 < slot3 or slot3 == slot5 and slot10 < slot9

			return slot11
		end
	end)

	if page == slot0_0.TYPE_DIAMOND then
		slot0_1.diamondUIItemList:align(#slot0_1.tempDamondVOs)
	elseif page == slot0_0.TYPE_GIFT then
		slot0_1.giftRect:SetTotalCount(#slot0_1.tempDamondVOs, slot0_1.giftRect.value)
	end
end

slot0_0.getBuyCount = function(slot0, slot1, slot2)
	local slot3
	if not slot1 then
		return 0
	end

	slot3 = slot1[slot2]

	return slot3 and slot3.buyCount or 0
end

slot0_0.showItemDetail = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot17, slot18, slot19, slot5_1, slot7_1
	slot2 = slot1.icon
	slot3 = slot1.name and slot1.name or ""
	slot4 = slot1.tipBonus or ""
	slot5_1 = slot1.bonusItem
	slot6 = slot1.tipExtra and slot1.tipExtra or ""

	if slot1.extraItems then
		slot7_1 = slot1.extraItems

		if not slot7_1 then
			slot7_1 = {}
		end
	end

	slot8 = slot1.price and slot1.price or 0
	slot9 = slot1.isChargeType
	slot10 = slot1.isMonthCard
	slot11 = slot1.tagType
	slot12 = slot1.normalTip

	setActive(slot0_1.detail:Find("window2"), slot12)
	setActive(slot0_1.detail:Find("window"), not slot12)
	slot0_1:bindDetailTF(slot12 and slot0_1.detail:Find("window2") or slot0_1.detail:Find("window"))

	if slot0_1.detailNormalTip then
		setActive(slot0_1.detailNormalTip, slot12)
	end

	if slot0_1.detailContain then
		setActive(slot0_1.detailContain, not slot12)
	end

	if slot12 then
		if slot0_1.detailNormalTip:GetComponent("Text") then
			setText(slot0_1.detailNormalTip, slot12)
		else
			setButtonText(slot0_1.detailNormalTip, slot12)
		end
	end

	setActive(slot0_1.detailTag, slot11 > 0)

	if slot11 > 0 then
		for slot16_1, slot17 in ipairs(slot0_1.detailTags) do
			setActive(slot17, slot16_1 == slot11)
		end
	end

	slot0_1.detailIconTF.sprite = GetSpriteFromAtlas("chargeicon/1", "")

	LoadSpriteAsync(slot2, function (slot0)
		if slot0 then
			slot0_1.detailIconTF.sprite = slot0
		end
	end)
	setText(slot0_1.detailName, slot3)
	setActive(slot0_1.detailRmb, slot9)
	setActive(slot0_1.detailGem, not slot9)
	setText(slot0_1.detailPrice, slot8)

	if slot0_1.detailDescExtra ~= nil then
		setActive(slot0_1.detailDescExtra, slot1.descExtra and slot1.descExtra ~= "")
		setText(slot0_1.detailDescExtra, slot1.descExtra or "")
	end

	if slot0_1.detailContain then
		SetActive(slot0_1.normal, slot10)

		if slot10 then
			local slot16_1
			updateDrop(slot0_1.detailItem, slot5_1)
			onButton(slot0_1, slot0_1.detailItem, function ()
				slot0_1:emit(slot0_0.ON_DROP, slot5_1)
			end, SFX_PANEL)

			slot13, slot14 = contentWrap(slot5_1:getConfig("name"), 10, 2)

			if slot13 then
				slot14 = slot14 .. "..."
			end

			setText(slot0_1.detailItem:Find("name"), slot14)

			slot16_1 = slot0_1.detailTip

			setText(slot16_1, slot4)
		end

		setText(slot0_1.detailTip2, slot6)

		for slot16_1 = #slot7_1, slot0_1.detailItemList.childCount - 1 do
			Destroy(slot0_1.detailItemList:GetChild(slot16_1))
		end

		for slot16_1 = slot0_1.detailItemList.childCount, #slot7_1 - 1 do
			cloneTplTo(slot0_1.detailItem, slot0_1.detailItemList)
		end

		for slot16_1 = 1, #slot7_1 do
			slot17 = slot0_1.detailItemList:GetChild(slot16_1 - 1)

			updateDrop(slot17, slot7_1[slot16_1])

			slot18, slot19 = contentWrap(slot7_1[slot16_1]:getConfig("name"), 8, 2)

			if slot18 then
				slot19 = slot19 .. "..."
			end

			setText(slot17:Find("name"), slot19)
			onButton(slot0_1, slot17, function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					hideNo = true,
					type = MSGBOX_TYPE_SINGLE_ITEM,
					drop = slot7_1[slot16_1]
				})
			end, SFX_PANEL)
		end
	end

	onButton(slot0_1, slot0_1.detail:Find("back_sign"), function ()
		SetActive(slot0_1.detail, false)
		slot0_1:revertDetailBlur()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.detailWindow:Find("button_container/button_cancel"), function ()
		SetActive(slot0_1.detail, false)
		slot0_1:revertDetailBlur()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.detailWindow:Find("button_container/button_ok"), slot1.onYes or function ()
	end, SFX_PANEL)
	setActive(slot0_1.detail, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.blurPanel)
end

slot0_0.bindDetailTF = function(slot0, slot1)
	slot0.detailWindow = slot1
	slot0.detailName = slot0.detailWindow:Find("goods/name")
	slot0.detailIcon = slot0.detailWindow:Find("goods/icon")
	slot0.detailIconTF = slot0.detailIcon:GetComponent(typeof(Image))
	slot0.detailRmb = slot0.detailWindow:Find("prince_bg/contain/icon_rmb")
	slot0.detailGem = slot0.detailWindow:Find("prince_bg/contain/icon_gem")
	slot0.detailPrice = slot0.detailWindow:Find("prince_bg/contain/Text")
	slot0.detailTag = slot0.detailWindow:Find("goods/tag")
	slot0.detailTags = {}

	table.insert(slot0.detailTags, slot0.detailTag:Find("hot"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("new"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("advice"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("double"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("discount"))

	slot0.detailTagDoubleTF = slot0.detailTag:Find("double")
	slot0.detailTagAdviceTF = slot0.detailTag:Find("advice")
	slot0.detailContain = slot0.detailWindow:Find("container")

	if slot0.detailContain then
		slot0.extra = slot0.detailWindow:Find("container/items")
		slot0.detailTip2 = slot0.extra:Find("Text")
		slot0.detailItemList = slot0.extra:Find("scrollview/list")
		slot0.normal = slot0.detailWindow:Find("container/normal_items")
		slot0.detailTip = slot0.normal:Find("Text")
		slot0.detailItem = slot0.normal:Find("item_tpl")
		slot0.detailDescExtra = slot0.detailWindow:Find("container/Text")
	end

	slot0.detailNormalTip = slot0.detailWindow:Find("NormalTips")
end

slot0_0.revertDetailBlur = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.blurPanel, slot0._tf)
end

slot0_0.willExit = function(slot0)
	slot0:revertDetailBlur()
end

slot0_0.onBackPressed = function(slot0)
end

return slot0_0
