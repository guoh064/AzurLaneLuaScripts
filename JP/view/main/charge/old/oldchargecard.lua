local slot0, slot1_0
slot0 = class("OldChargeCard")

slot0.Ctor = function(slot0, slot1)
	slot0.go = slot1
	slot0.tr = tf(slot1)
	slot0.icon = slot0.tr:Find("real_tpl/item_icon")
	slot0.iconTF = slot0.icon:GetComponent(typeof(Image))
	slot0.shipIcon = slot0.tr:Find("real_tpl/item_icon/ship")
	slot0.tipTF = slot0.tr:Find("real_tpl/tip")
	slot0.tipText = slot0.tipTF:GetComponent(typeof(Text))
	slot0.count = slot0.tr:Find("real_tpl/count")
	slot0.resIcon = slot0.tr:Find("real_tpl/count/icon"):GetComponent(typeof(Image))
	slot0.resCount = slot0.tr:Find("real_tpl/count/Text"):GetComponent(typeof(Text))
	slot0.priceTf = slot0.tr:Find("real_tpl/prince_bg/contain/Text")
	slot0.price = slot0.priceTf:GetComponent(typeof(Text))
	slot0.freeTag = slot0.tr:Find("real_tpl/prince_bg/contain/FreeText")
	slot0.tecShipBuyTag = slot0.tr:Find("real_tpl/prince_bg/contain/BuyText")
	slot0.contain = slot0.tr:Find("real_tpl/prince_bg/contain")
	slot0.rmb = slot0.tr:Find("real_tpl/prince_bg/contain/icon_rmb")
	slot0.gem = slot0.tr:Find("real_tpl/prince_bg/contain/icon_gem")
	slot0.mask = slot0.tr:Find("real_tpl/mask")
	slot0.maskState = slot0.mask:Find("state")
	slot0.name = slot0.tr:Find("real_tpl/item_name_mask/item_name")
	slot0.important = slot0.tr:Find("real_tpl/important")
	slot0.grid = slot0.tr:Find("real_tpl/important/grid")
	slot0.importantTip = slot0.tr:Find("real_tpl/important/tip")
	slot0.desc = slot0.tr:Find("real_tpl/desc")
	slot0.selfTpl = slot0.tr:Find("real_tpl/important/item")
	slot0.limitText = slot0.tr:Find("real_tpl/LimitText")
	slot0.countDown = slot0.tr:Find("real_tpl/countDown")
	slot0.countDownTm = slot0.countDown:Find("Text")
	slot0.viewBtn = slot0.tr:Find("real_tpl/view")
	slot0.timeLeftTag = slot0.tr:Find("real_tpl/time_left")
	slot0.dayLeftTag = slot0.tr:Find("real_tpl/time_left/day")
	slot0.hourLeftTag = slot0.tr:Find("real_tpl/time_left/hour")
	slot0.minLeftTag = slot0.tr:Find("real_tpl/time_left/min")
	slot0.numLeftText = slot0.timeLeftTag:Find("Text")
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

	setActive(slot0.countDown, false)
end

slot0.update = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot0.goods = slot1

	if not IsNil(slot0.shipIcon) then
		setActive(slot0.shipIcon, false)
	end

	slot4 = slot1:isChargeType()
	slot4 = slot4 and slot1:getShowType() ~= ""

	setActive(slot0.desc, true)
	setText(slot0.desc, "")
	setActive(slot0.rmb, slot1:isChargeType() and not slot4)
	setActive(slot0.gem, not slot1:isChargeType() and not slot1:isFree())
	setText(slot0.freeTag, i18n("shop_free_tag"))
	setText(slot0.tecShipBuyTag, i18n("word_buy"))
	setActive(slot0.tecShipBuyTag, slot4)
	setActive(slot0.freeTag, slot1:isFree())
	setActive(slot0.priceTf, not slot1:isFree() and not slot4)
	setActive(slot0.focusTip, slot1:isTip())
	setActive(slot0.icon, slot1:isChargeType())
	setActive(slot0.contain, true)
	setActive(slot0.countDown, false)

	if slot0.viewBtn then
		setActive(slot0.viewBtn, slot1:isChargeType() and slot1:CanViewSkinProbability())
	end

	if slot0.packageTag then
		slot5 = slot1:GetPackageTag()

		setActive(slot0.packageTag, slot5 ~= "")
		setText(slot0.packageTag:Find("Text"), slot5)
	end

	if slot1:isChargeType() then
		slot0:updateCharge(slot1, slot2, slot3)
	else
		slot0:updateGemItem(slot1, slot2)
	end

	slot0:destoryTimer()
end

slot0.updateCharge = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16
	setActive(slot0_1.tag, true)
	setActive(slot0_1.mask, false)
	setActive(slot0_1.maskState, false)

	slot0_1.tipText.text = ""

	setText(slot0_1.desc, "")

	slot4 = not table.contains(slot3, slot1_1.id)
	slot5 = slot4 and slot1_1:firstPayDouble()
	slot6 = slot5 and 4 or slot1_1:getConfig("tag")

	setActive(slot0_1.timeLeftTag, false)
	setActive(slot0_1.tag, slot6 > 0)

	if slot6 > 0 then
		for slot10, slot11 in ipairs(slot0_1.tags) do
			setActive(slot11, slot10 == slot6)
		end
	end

	setActive(slot0_1.timeLeftTag, false)

	slot7, slot8 = slot1_1:inTime()

	if slot7 and not slot1_1:isFree() and slot8 and slot8 > 0 then
		slot9, slot10, slot11 = pg.TimeMgr.GetInstance():parseTimeFrom(slot8)

		if slot9 > 0 then
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, true)
			setActive(slot0_1.hourLeftTag, false)
			setActive(slot0_1.minLeftTag, false)
			setText(slot0_1.numLeftText, slot9)
		elseif slot10 > 0 then
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, false)
			setActive(slot0_1.hourLeftTag, true)
			setActive(slot0_1.minLeftTag, false)
			setText(slot0_1.numLeftText, slot10)
		elseif slot11 > 0 then
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, false)
			setActive(slot0_1.hourLeftTag, false)
			setActive(slot0_1.minLeftTag, true)
			setText(slot0_1.numLeftText, slot11)
		else
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, false)
			setActive(slot0_1.hourLeftTag, false)
			setActive(slot0_1.minLeftTag, true)
			setText(slot0_1.numLeftText, 0)
		end

		slot12 = 60
		slot13 = 3600
		slot14 = 86400
		slot15 = nil

		if slot14 <= slot8 then
			slot15 = slot8 % slot14
		elseif slot13 <= slot8 then
			slot15 = slot8 % slot13
		elseif slot12 <= slot8 then
			slot15 = slot8 % slot12
		end

		if slot15 and slot15 > 0 then
			if slot0_1.countDownTimer then
				slot0_1.countDownTimer:Stop()

				slot0_1.countDownTimer = nil
			end

			slot0_1.countDownTimer = Timer.New(function ()
				slot0_1:updateGemItem(slot1_1, slot2_1)
			end, slot15, 1)

			slot0_1.countDownTimer:Start()
		end
	end

	setActive(slot0_1.resIcon, not slot1_1:isItemBox())
	setActive(slot0_1.resCount, not slot1_1:isItemBox())

	slot9 = slot1_1:isGem()

	setActive(slot0_1.name, not slot9)
	setScrollText(slot0_1.name, slot1_1:getConfig("name_display"))

	slot12 = slot1_1:isItemBox() or slot1_1:isGiftBox()

	setActive(slot0_1.important, slot12)
	setActive(slot0_1.count, slot9 or slot1_1:isMonthCard())

	if slot1_1:isItemBox() or slot1_1:isGiftBox() or slot1_1:isPassItem() then
		slot0_1:updateImport(slot1_1:getConfig("display"), slot1_1:getConfig("descrip"))
	end

	slot10 = slot1_1:getConfig("limit_type")
	slot11 = slot1_1.buyCount
	slot12 = slot1_1:getLimitCount()

	if slot10 == 2 then
		setText(slot0_1.limitText, i18n("charge_limit_all", slot12 - slot11, slot12))
		setActive(slot0_1.mask, slot12 - slot11 <= 0)
	elseif slot10 == 4 then
		setText(slot0_1.limitText, i18n("charge_limit_daily", slot12 - slot11, slot12))
		setActive(slot0_1.mask, slot12 - slot11 <= 0)
	else
		setText(slot0_1.limitText, "")
	end

	if slot1_1:isGem() then
		setActive(slot0_1.tipTF, true)

		if slot5 then
			slot0_1.tipText.text = i18n("charge_double_gem_tip", slot1_1:getConfig("gem") * slot1_1:getConfig("first_pay_double"))
		elseif slot1_1:hasExtraGem() then
			slot0_1.tipText.text = i18n("charge_extra_gem_tip", slot1_1:getConfig("extra_gem"))
		else
			setActive(slot0_1.tipTF, false)
		end
	elseif slot1_1:isGiftBox() then
		-- Nothing
	elseif slot1_1:isMonthCard() then
		slot13 = slot2_1:getCardById(VipCard.MONTH)

		if slot13 and not slot13:isExpire() then
			slot16 = math.floor((slot13:getLeftDate() - pg.TimeMgr.GetInstance():GetServerTime()) / 86400)

			setActive(slot0_1.mask, (slot1_1:getConfig("limit_arg") or 0) < slot16)
			setText(slot0_1.limitText, i18n("charge_month_card_lefttime_tip", slot16))
		end

		setText(slot0_1.desc, string.gsub(slot1_1:getConfig("descrip"), "$1", slot4 and slot1_1:getConfig("gem") or slot1_1:getConfig("extra_gem")))
	elseif slot1_1:isItemBox() then
		-- Nothing
	elseif slot1_1:isPassItem() then
		-- Nothing
	end

	slot0_1.resCount.text = "x" .. slot1_1:getConfig("gem")
	slot0_1.price.text = slot1_1:getConfig("money")

	if PLATFORM_CODE == PLATFORM_CHT and slot1_1:IsLocalPrice() then
		setActive(slot0_1.rmb, false)
	end

	slot0_1.iconTF.sprite = GetSpriteFromAtlas("chargeicon/1", "")

	LoadSpriteAsync("chargeicon/" .. slot1_1:getConfig("picture"), function (slot0)
		if slot0 and not IsNil(slot0_1.iconTF) then
			slot0_1.iconTF.sprite = slot0

			slot0_1.iconTF:SetNativeSize()
		end
	end)
	setButtonEnabled(slot0_1.tr, not isActive(slot0_1.mask))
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
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15
	setActive(slot0_1.mask, false)
	setActive(slot0_1.maskState, false)
	setText(slot0_1.limitText, "")

	slot0_1.tipText.text = ""
	slot3 = slot1_1:getLimitCount()
	slot4 = slot1_1.buyCount
	slot4 = slot4 or 0

	if slot3 > 0 then
		setText(slot0_1.limitText, i18n("charge_limit_all", slot3 - slot4, slot3))
		setActive(slot0_1.mask, slot3 <= slot4)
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

	slot0_1.price.text = slot1_1:getConfig("resource_num")
	slot0_1.tipText.text = ""

	setActive(slot0_1.count, false)
	setActive(slot0_1.icon, true)
	setText(slot0_1.desc, "")

	slot6 = slot1_1:getConfig("tag")

	setActive(slot0_1.tag, slot6 > 0)

	if slot6 > 0 then
		for slot10, slot11 in ipairs(slot0_1.tags) do
			setActive(slot11, slot10 == slot6)
		end
	end

	setActive(slot0_1.timeLeftTag, false)

	slot7, slot8 = slot1_1:inTime()

	if slot7 and not slot1_1:isFree() and slot8 and slot8 > 0 then
		slot9, slot10, slot11 = pg.TimeMgr.GetInstance():parseTimeFrom(slot8)

		if slot9 > 0 then
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, true)
			setActive(slot0_1.hourLeftTag, false)
			setActive(slot0_1.minLeftTag, false)
			setText(slot0_1.numLeftText, slot9)
		elseif slot10 > 0 then
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, false)
			setActive(slot0_1.hourLeftTag, true)
			setActive(slot0_1.minLeftTag, false)
			setText(slot0_1.numLeftText, slot10)
		elseif slot11 > 0 then
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, false)
			setActive(slot0_1.hourLeftTag, false)
			setActive(slot0_1.minLeftTag, true)
			setText(slot0_1.numLeftText, slot11)
		else
			setActive(slot0_1.timeLeftTag, true)
			setActive(slot0_1.dayLeftTag, false)
			setActive(slot0_1.hourLeftTag, false)
			setActive(slot0_1.minLeftTag, true)
			setText(slot0_1.numLeftText, 0)
		end

		slot12 = 60
		slot13 = 3600
		slot14 = 86400
		slot15 = nil

		if slot14 <= slot8 then
			slot15 = slot8 % slot14
		elseif slot13 <= slot8 then
			slot15 = slot8 % slot13
		elseif slot12 <= slot8 then
			slot15 = slot8 % slot12
		end

		if slot15 and slot15 > 0 then
			if slot0_1.countDownTimer then
				slot0_1.countDownTimer:Stop()

				slot0_1.countDownTimer = nil
			end

			slot0_1.countDownTimer = Timer.New(function ()
				slot0_1:updateGemItem(slot1_1, slot2_1)
			end, slot15, 1)

			slot0_1.countDownTimer:Start()
		end
	end

	setActive(slot0_1.name, true)

	slot9 = slot1_1:getConfig("effect_args")

	if #slot9 > 0 then
		slot10 = Item.getConfigData(slot9[1])

		if slot10 then
			setScrollText(slot0_1.name, slot10.name)
			slot0_1:updateImport(slot10.display_icon, slot10.display)

			slot11 = slot0_1:CheckSkinDiscounItem(slot10.display_icon)

			if slot11 then
				slot0_1:UpdateShipIcon(slot11)
			end
		end

		slot0_1.iconTF.sprite = GetSpriteFromAtlas("chargeicon/1", "")

		LoadSpriteAsync(slot10.icon, function (slot0)
			if slot0 and not IsNil(slot0_1.iconTF) then
				slot0_1.iconTF.sprite = slot0

				slot0_1.iconTF:SetNativeSize()
			end
		end)
	end

	setButtonEnabled(slot0_1.tr, not isActive(slot0_1.mask))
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

slot0.updateImport = function(slot0, slot1, slot2)
	local slot3, slot8
	setActive(slot0.important, true)

	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		table.insert(slot3, Drop.Create(slot8))
	end

	for slot7 = 1, slot0.grid.childCount do
		slot8 = slot0.grid:GetChild(slot7 - 1)

		if slot7 <= #slot3 then
			setActive(slot8, slot1_0(slot3[slot7]))
			updateDrop(slot8, slot3[slot7])
		else
			setActive(slot8, false)
		end
	end

	setText(slot0.importantTip, string.gsub(slot2, "$1", #slot3))
end

slot0.updateCountdown = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1
	slot2 = false

	if slot1 then
		slot3_1 = pg.TimeMgr.GetInstance()
		slot2 = slot3_1:DiffDay(slot3_1:GetServerTime(), pg.TimeMgr.GetInstance():Table2ServerTime(slot1)) < 365
	end

	setActive(slot0_1.countDown, slot2)

	slot3_1 = pg.TimeMgr.GetInstance()

	slot4_1 = function()
		if slot0_1.updateTimer then
			slot0_1.updateTimer:Stop()

			slot0_1.updateTimer = nil
		end
	end

	slot4_1()

	slot5_1 = slot3_1:Table2ServerTime(slot1)
	slot0_1.updateTimer = Timer.New(function ()
		local slot0, slot1, slot2, slot3, slot4
		slot0 = slot3_1:GetServerTime()

		if slot5_1 < slot0 then
			slot4_1()
		end

		slot1 = slot5_1 - slot0

		if slot1 < 0 then
			slot1 = 0
		end

		slot2 = math.floor(slot1 / 86400)

		if slot2 > 0 then
			setText(slot0_1.countDownTm, i18n("skin_remain_time") .. slot2 .. i18n("word_date"))
		else
			slot3 = math.floor(slot1 / 3600)

			if slot3 > 0 then
				setText(slot0_1.countDownTm, i18n("skin_remain_time") .. slot3 .. i18n("word_hour"))
			else
				slot4 = math.floor(slot1 / 60)

				if slot4 > 0 then
					setText(slot0_1.countDownTm, i18n("skin_remain_time") .. slot4 .. i18n("word_minute"))
				else
					setText(slot0_1.countDownTm, i18n("skin_remain_time") .. slot1 .. i18n("word_second"))
				end
			end
		end
	end, 1, -1)

	slot0_1.updateTimer:Start()
	slot0_1.updateTimer.func()
end

slot0.destoryTimer = function(slot0)
	if slot0.updateTimer then
		slot0.updateTimer:Stop()

		slot0.updateTimer = nil
	end

	if slot0.countDownTimer then
		slot0.countDownTimer:Stop()

		slot0.countDownTimer = nil
	end
end

return slot0
