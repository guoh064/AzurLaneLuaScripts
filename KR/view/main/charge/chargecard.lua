local slot0, slot1_0
slot0 = class("ChargeCard")

slot0.Ctor = function(slot0, slot1)
	slot0.go = slot1
	slot0.tr = tf(slot1)
	slot0.icon = slot0.tr:Find("real_tpl/item_icon")
	slot0.iconTF = slot0.icon:GetComponent(typeof(Image))
	slot0.shipIcon = slot0.tr:Find("real_tpl/item_icon/ship")
	slot0.priceTf = slot0.tr:Find("real_tpl/Price/Text")
	slot0.price = slot0.priceTf:GetComponent(typeof(Text))
	slot0.freeTag = slot0.tr:Find("real_tpl/Price/FreeText")
	slot0.tecShipBuyTag = slot0.tr:Find("real_tpl/Price/BuyText")
	slot0.contain = slot0.tr:Find("real_tpl/Price")
	slot0.rmb = slot0.tr:Find("real_tpl/Price/icon_rmb")
	slot0.gem = slot0.tr:Find("real_tpl/Price/icon_gem")
	slot0.name = slot0.tr:Find("real_tpl/item_name_mask/item_name")
	slot0.itemPanel1 = slot0.tr:Find("real_tpl/itemPanel1")
	slot0.firstTipText = slot0.tr:Find("real_tpl/itemPanel1/Tip/Text")
	slot0.secondTipText = slot0.tr:Find("real_tpl/itemPanel1/Tip2/Text")
	slot0.grid = slot0.tr:Find("real_tpl/itemPanel1/grid")
	slot0.grid1 = slot0.tr:Find("real_tpl/itemPanel1/grid1")
	slot0.itemPanel2 = slot0.tr:Find("real_tpl/itemPanel2")
	slot0.firstTipText2 = slot0.tr:Find("real_tpl/itemPanel2/Tip/Text")
	slot0.addImage = slot0.tr:Find("real_tpl/itemPanel2/addImg")
	slot0.grid2 = slot0.tr:Find("real_tpl/itemPanel2/grid")
	slot0.itemPanel3 = slot0.tr:Find("real_tpl/itemPanel3")
	slot0.firstTipText3 = slot0.tr:Find("real_tpl/itemPanel3/Tip/Text")
	slot0.grid3 = slot0.tr:Find("real_tpl/itemPanel3/grid")
	slot0.limitText = slot0.tr:Find("real_tpl/LimitText")
	slot0.viewBtn = slot0.tr:Find("real_tpl/view")
	slot0.numLeftText = slot0.tr:Find("real_tpl/leftTimeText")
	slot0.focusTip = slot0.tr:Find("real_tpl/focus_tip")
	slot0.tag = slot0.tr:Find("real_tpl/tag")
	slot0.tags = {}

	table.insert(slot0.tags, slot0.tr:Find("real_tpl/tag/hot"))
	table.insert(slot0.tags, slot0.tr:Find("real_tpl/tag/new"))
	table.insert(slot0.tags, slot0.tr:Find("real_tpl/tag/advice"))
	table.insert(slot0.tags, slot0.tr:Find("real_tpl/tag/double"))
	table.insert(slot0.tags, slot0.tr:Find("real_tpl/tag/activity"))
	table.insert(slot0.tags, slot0.tr:Find("real_tpl/tag/time"))
	table.insert(slot0.tags, slot0.tr:Find("real_tpl/tag/discount"))

	slot0.packageTag = slot0.tr:Find("real_tpl/package_tag")
end

slot0.update = function(slot0, slot1_1, slot2, slot3)
	local slot4, slot5
	slot0.goods = slot1_1

	if not IsNil(slot0.shipIcon) then
		setActive(slot0.shipIcon, false)
	end

	slot4 = slot1_1:isChargeType()
	slot4 = slot4 and slot1_1:getShowType() ~= ""

	setActive(slot0.rmb, slot1_1:isChargeType() and not slot4)
	setActive(slot0.gem, not slot1_1:isChargeType() and not slot1_1:isFree())
	setText(slot0.freeTag, i18n("shop_free_tag"))
	setText(slot0.tecShipBuyTag, i18n("word_buy"))
	setActive(slot0.tecShipBuyTag, slot4)
	setActive(slot0.freeTag, slot1_1:isFree())
	setActive(slot0.priceTf, not slot1_1:isFree() and not slot4)
	pg.EasyRedDotMgr.GetInstance():RegisterRedDot(slot0.focusTip, {
		"Charge_Page_Exposure"
	}, function (slot0)
		setActive(slot0, slot1_1:isTip())
	end)
	setActive(slot0.icon, slot1_1:isChargeType())
	setActive(slot0.contain, true)

	if slot0.viewBtn then
		setActive(slot0.viewBtn, slot1_1:isChargeType() and slot1_1:CanViewSkinProbability())
	end

	if slot0.packageTag then
		slot5 = slot1_1:GetPackageTag()

		setActive(slot0.packageTag, slot5 ~= "")
		setText(slot0.packageTag:Find("Text"), slot5)
	end

	if slot1_1:isChargeType() then
		slot0:updateCharge(slot1_1, slot2, slot3)
	else
		slot0:updateGemItem(slot1_1, slot2)
	end

	slot0:destoryTimer()
end

slot0.updateCharge = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16
	setActive(slot0_1.tag, true)

	slot6 = (table.contains(slot3, slot1_1.id) or slot1_1:firstPayDouble()) and 4 or slot1_1:getConfig("tag")

	setActive(slot0_1.tag, slot6 > 0)

	if slot6 > 0 then
		for slot10, slot11 in ipairs(slot0_1.tags) do
			setActive(slot11, slot10 == slot6)
		end
	end

	setActive(slot0_1.numLeftText, false)

	slot7, slot8 = slot1_1:inTime()
	slot9 = slot1_1:getConfig("id") == ActivityConst.FREE_PACKAGE_SHOW_TIME_ID

	if slot7 and (not slot1_1:isFree() or slot9) and slot8 and slot8 > 0 then
		setActive(slot0_1.numLeftText, true)

		slot10, slot11, slot12 = pg.TimeMgr.GetInstance():parseTimeFrom(slot8)

		if slot10 > 0 then
			setText(slot0_1.numLeftText, i18n("shop_goods_left_day", slot10))
		elseif slot11 > 0 then
			setText(slot0_1.numLeftText, i18n("shop_goods_left_hour", slot11))
		elseif slot12 then
			setText(slot0_1.numLeftText, i18n("shop_goods_left_minute", slot12 > 0 and slot12 or 1))
		end

		slot13 = 60
		slot14 = 3600
		slot15 = 86400
		slot16 = nil

		if slot15 <= slot8 then
			slot16 = slot8 % slot15
		elseif slot14 <= slot8 then
			slot16 = slot8 % slot14
		elseif slot13 <= slot8 then
			slot16 = slot8 % slot13
		end

		if slot16 and slot16 > 0 then
			if slot0_1.countDownTimer then
				slot0_1.countDownTimer:Stop()

				slot0_1.countDownTimer = nil
			end

			slot0_1.countDownTimer = Timer.New(function ()
				slot0_1:updateGemItem(slot1_1, slot2_1)
			end, slot16, 1)

			slot0_1.countDownTimer:Start()
		end
	end

	setScrollText(slot0_1.name, slot1_1:getConfig("name_display"))

	if slot1_1:isItemBox() or slot1_1:isGiftBox() or slot1_1:isPassItem() then
		slot0_1:updateImport(slot0_1:GetPayDisplayItemData(slot1_1))
	end

	slot10 = slot1_1:getConfig("limit_type")
	slot11 = slot1_1:getBuyCount()
	slot12 = slot1_1:getLimitCount()

	if slot10 == 2 then
		setText(slot0_1.limitText, i18n("charge_limit_all", slot12 - slot11, slot12))
	elseif slot10 == 4 then
		setText(slot0_1.limitText, i18n("charge_limit_daily", slot12 - slot11, slot12))
	else
		setText(slot0_1.limitText, "")
	end

	slot0_1.price.text = slot1_1:getConfig("money")

	if PLATFORM_CODE == PLATFORM_CHT and slot1_1:IsLocalPrice() then
		setActive(slot0_1.rmb, false)
	end

	slot0_1.iconTF.sprite = GetSpriteFromAtlas("chargeicon/1", "")

	LoadSpriteAsync("chargeicon/" .. slot1_1:getConfig("picture"), function (slot0)
		if slot0 and not IsNil(slot0_1.iconTF) then
			slot0_1.iconTF.sprite = slot0
		end
	end)
end

slot0.UpdateShipIcon = function(slot0_1, slot1)
	local slot3, slot5, slot2_1
	if IsNil(slot0_1.shipIcon) then
		return
	end

	setActive(slot0_1.shipIcon, true)

	slot2_1 = slot0_1.shipIcon
	slot2_1 = slot2_1:Find("icon")
	slot2_1 = slot2_1:GetComponent(typeof(Image))
	slot3 = slot1:getConfigTable().usage_arg[1][1]

	assert(slot3)

	slot5 = ShopConst.GetShopConfig(slot3).effect_args[1]

	assert(slot5)
	LoadSpriteAsync("qicon/" .. pg.ship_skin_template[slot5].prefab, function (slot0)
		if slot0 and not IsNil(slot0_1.shipIcon) then
			slot2_1.sprite = slot0
		end
	end)
end

slot0.updateGemItem = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16
	setText(slot0_1.limitText, "")

	slot3 = slot1_1:getLimitCount()
	slot4 = slot1_1:getBuyCount()

	if slot3 > 0 then
		setText(slot0_1.limitText, i18n("charge_limit_all", slot3 - slot4, slot3))
	end

	slot5 = slot1_1:getConfig("group_limit")

	if slot5 > 0 then
		slot6 = slot1_1:getConfig("group_type")
		slot6 = slot6 or 0

		if slot6 == 1 then
			setText(slot0_1.limitText, i18n("charge_limit_daily", slot5 - slot1_1.groupCount, slot5))
		elseif slot6 == 2 then
			setText(slot0_1.limitText, i18n("charge_limit_weekly", slot5 - slot1_1.groupCount, slot5))
		elseif slot6 == 3 then
			setText(slot0_1.limitText, i18n("charge_limit_monthly", slot5 - slot1_1.groupCount, slot5))
		end
	end

	slot0_1.price.text = slot1_1:GetPrice()

	setActive(slot0_1.icon, true)

	slot6 = slot1_1:getConfig("tag")

	setActive(slot0_1.tag, slot6 > 0)

	if slot6 > 0 then
		for slot10, slot11 in ipairs(slot0_1.tags) do
			setActive(slot11, slot10 == slot6)
		end
	end

	setActive(slot0_1.numLeftText, false)

	slot7, slot8 = slot1_1:inTime()
	slot9 = slot1_1:getConfig("id") == ActivityConst.FREE_PACKAGE_SHOW_TIME_ID

	if slot7 and (not slot1_1:isFree() or slot9) and slot8 and slot8 > 0 then
		setActive(slot0_1.numLeftText, true)

		slot10, slot11, slot12 = pg.TimeMgr.GetInstance():parseTimeFrom(slot8)

		if slot10 > 0 then
			setText(slot0_1.numLeftText, i18n("shop_goods_left_day", slot10))
		elseif slot11 > 0 then
			setText(slot0_1.numLeftText, i18n("shop_goods_left_hour", slot11))
		elseif slot12 then
			setText(slot0_1.numLeftText, i18n("shop_goods_left_minute", slot12 > 0 and slot12 or 1))
		end

		slot13 = 60
		slot14 = 3600
		slot15 = 86400
		slot16 = nil

		if slot15 <= slot8 then
			slot16 = slot8 % slot15
		elseif slot14 <= slot8 then
			slot16 = slot8 % slot14
		elseif slot13 <= slot8 then
			slot16 = slot8 % slot13
		end

		if slot16 and slot16 > 0 then
			if slot0_1.countDownTimer then
				slot0_1.countDownTimer:Stop()

				slot0_1.countDownTimer = nil
			end

			slot0_1.countDownTimer = Timer.New(function ()
				slot0_1:updateGemItem(slot1_1, slot2_1)
			end, slot16, 1)

			slot0_1.countDownTimer:Start()
		end
	end

	setActive(slot0_1.name, true)

	slot10 = slot1_1:getConfig("effect_args")

	if #slot10 > 0 then
		slot11 = Item.getConfigData(slot10[1])

		if slot11 then
			setScrollText(slot0_1.name, slot11.name)
			slot0_1:updateImport(slot0_1:GetShopDisplayItemData(slot1_1))

			slot12 = slot0_1:CheckSkinDiscounItem(slot11.display_icon)

			if slot12 then
				slot0_1:UpdateShipIcon(slot12)
			end
		end

		slot0_1.iconTF.sprite = GetSpriteFromAtlas("chargeicon/1", "")

		LoadSpriteAsync(slot11.icon, function (slot0)
			if slot0 and not IsNil(slot0_1.iconTF) then
				slot0_1.iconTF.sprite = slot0
			end
		end)
	end
end

slot0.CheckSkinDiscounItem = function(slot0, slot1)
	local slot7, slot8
	for slot5, slot6 in pairs(slot1) do
		slot7 = Drop.Create(slot6)
		slot8 = slot7:getConfigTable()

		if slot8.usage and slot8.usage == ItemUsage.USAGE_SHOP_DISCOUNT then
			return slot7
		end
	end

	return nil
end

slot1_0 = function(slot0)
	local slot1
	slot1 = slot0:getConfigTable()

	if slot1.usage and slot1.usage == ItemUsage.USAGE_SKIN_EXP then
		return false
	end

	return true
end

slot0.updateImport = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot8, slot9, slot10
	slot2 = #slot1 >= 2

	setActive(slot0.itemPanel1, slot2)

	if slot2 then
		setActive(slot0.itemPanel2, false)
		setActive(slot0.itemPanel3, false)
		setScrollText(slot0.firstTipText, slot1[1].text)
		setScrollText(slot0.secondTipText, slot1[2].text)

		slot3 = {}

		for slot7, slot8 in ipairs(slot1[1].list) do
			table.insert(slot3, Drop.Create(slot8))
		end

		for slot7 = 1, slot0.grid1.childCount do
			slot8 = slot0.grid:GetChild(slot7 - 1)

			if slot7 <= #slot3 then
				setActive(slot8, slot1_0(slot3[slot7]))
				updateDrop(slot8:Find("itemBg/item"), slot3[slot7])
			else
				setActive(slot8, false)
			end
		end

		slot4 = {}

		for slot8, slot9 in ipairs(slot1[2].list) do
			table.insert(slot4, Drop.Create(slot9))
		end

		for slot8 = 1, slot0.grid1.childCount do
			slot9 = slot0.grid1:GetChild(slot8 - 1)

			if slot8 <= #slot4 then
				setActive(slot9, slot1_0(slot4[slot8]))
				updateDrop(slot9:Find("itemBg/item"), slot4[slot8])
			else
				setActive(slot9, false)
			end
		end
	else
		slot3 = slot1[1].text
		slot4 = slot3 == ""

		setActive(slot0.itemPanel2, not slot4)
		setActive(slot0.itemPanel3, slot4)

		if slot4 then
			setScrollText(slot0.firstTipText3, i18n("shop_item_unlock"))

			slot5 = {}

			for slot9, slot10 in ipairs(slot1[1].list) do
				table.insert(slot5, Drop.Create(slot10))
			end

			for slot9 = 1, slot0.grid3.childCount do
				slot10 = slot0.grid3:GetChild(slot9 - 1)

				if slot9 <= #slot5 then
					setActive(slot10, slot1_0(slot5[slot9]))
					updateDrop(slot10:Find("itemBg/item"), slot5[slot9])
				else
					setActive(slot10, false)
				end
			end
		else
			setScrollText(slot0.firstTipText2, slot3)

			slot5 = {}

			for slot9, slot10 in ipairs(slot1[1].list) do
				table.insert(slot5, Drop.Create(slot10))
			end

			for slot9 = 1, slot0.grid2.childCount do
				slot10 = slot0.grid2:GetChild(slot9 - 1)

				if slot9 <= #slot5 then
					setActive(slot10, slot1_0(slot5[slot9]))
					updateDrop(slot10:Find("itemBg/item"), slot5[slot9])
				else
					setActive(slot10, false)
				end
			end
		end
	end
end

slot0.GetPayDisplayItemData = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = slot1:getConfig("first_text")

	if slot3 ~= "" then
		table.insert(slot2, {
			text = slot3,
			list = slot1:getConfig("first_icon")
		})
	end

	table.insert(slot2, {
		text = slot1:getConfig("second_text"),
		list = slot1:getConfig("display")
	})

	return slot2
end

slot0.GetShopDisplayItemData = function(slot0, slot1)
	local slot2, slot3, slot6
	slot2 = {}
	slot3 = slot1:getConfig("first_text")

	if slot3 ~= "" then
		table.insert(slot2, {
			text = slot3,
			list = slot1:getConfig("first_icon")
		})
	end

	slot6 = Item.getConfigData(slot1:getConfig("effect_args")[1])

	table.insert(slot2, {
		text = slot1:getConfig("second_text"),
		list = slot6.display_icon
	})

	return slot2
end

slot0.destoryTimer = function(slot0)
	if slot0.countDownTimer then
		slot0.countDownTimer:Stop()

		slot0.countDownTimer = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:destoryTimer()
	pg.EasyRedDotMgr.GetInstance():UnRegisterRedDot(slot0.focusTip)
end

return slot0
