local slot0_0
slot0_0 = class("ChargeDiamondCard")
slot0_0.NewTagType = 2
slot0_0.DoubleTagType = 4

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0.go = slot1
	slot0.tr = tf(slot1)
	slot0.firstTag = slot0.tr:Find("FirstTag")
	slot0.iconImg = slot0.tr:Find("IconImg")
	slot0.diamondCountText = slot0.tr:Find("Count/Text")
	slot0.tipTF = slot0.tr:Find("Tip")
	slot0.firstTipTag = slot0.tr:Find("Tip/Text/FirstTag")
	slot0.exTipTag = slot0.tr:Find("Tip/Text")
	slot0.firstEXTip = slot0.tr:Find("Tip/Text")
	slot0.priceText = slot0.tr:Find("Price/Text")
	slot0.priceIcon = slot0.tr:Find("Price/Icon")
	slot0.monthTF = slot2
	slot0.goods = nil
	slot0.parentContext = slot3
end

slot0_0.update = function(slot0_1, slot1, slot2, slot3)
	local slot5
	slot0_1.goods = slot1

	if slot1:isMonthCard() then
		setActive(slot0_1.tr, false)
		slot0_1:updateForMonthTF(slot1, slot2)

		return
	end

	slot5 = table.contains(slot3, slot1.id) or slot1:firstPayDouble()

	setActive(slot0_1.firstTag, (slot5 and slot0_0.DoubleTagType or slot1:getConfig("tag")) == slot0_0.DoubleTagType)

	if slot5 then
		setScrollText(slot0_1.firstEXTip, i18n("charge_double_gem_tip", slot1:getConfig("gem")))
		setActive(slot0_1.exTipTag, false)
		setActive(slot0_1.firstEXTip, true)
		setActive(slot0_1.tipTF, true)
	elseif slot1:hasExtraGem() then
		setScrollText(slot0_1.firstEXTip, i18n("charge_extra_gem_tip", slot1:getConfig("extra_gem")))
		setActive(slot0_1.exTipTag, true)
		setActive(slot0_1.firstEXTip, true)
		setActive(slot0_1.tipTF, true)
	else
		setActive(slot0_1.tipTF, false)
	end

	setText(slot0_1.diamondCountText, slot1:getConfig("gem"))
	setText(slot0_1.priceText, slot1:getConfig("money"))

	if PLATFORM_CODE == PLATFORM_CHT then
		setActive(slot0_1.priceIcon, not slot1:IsLocalPrice())
	end

	LoadSpriteAsync("chargeicon/" .. slot1:getConfig("picture"), "", function (slot0)
		if slot0 and not IsNil(slot0_1.iconImg) then
			setImageSprite(slot0_1.iconImg, slot0, true)
		end
	end)
end

slot0_0.updateForMonthTF = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot13, slot16, slot17, slot12_1
	slot3 = slot0_1.monthTF:Find("IconImg")
	slot4 = slot0_1.monthTF:Find("ResCountText")
	slot5 = slot0_1.monthTF:Find("Price/Text")
	slot6 = slot0_1.monthTF:Find("ItemIconTpl")
	slot7 = slot0_1.monthTF:Find("ItemIconList")
	slot8 = slot0_1.monthTF:Find("Mask")
	slot9 = slot0_1.monthTF:Find("Price/Icon")
	slot10 = slot0_1.monthTF:Find("leftTimeText")

	setScrollText(slot0_1.monthTF:Find("Tip/Text"), slot1:getConfig("first_text"))
	setScrollText(slot0_1.monthTF:Find("Tip2/Text"), slot1:getConfig("second_text"))
	setScrollText(slot0_1.monthTF:Find("title/Text"), slot1:getConfig("name_display"))
	setText(slot4, slot1:getConfig("gem") + slot1:getConfig("extra_gem"))
	setText(slot5, slot1:getConfig("money"))

	if PLATFORM_CODE == PLATFORM_CHT then
		setActive(slot9, not slot1:IsLocalPrice())
	end

	slot12_1 = slot1:GetDropList()

	if #slot12_1 > 0 then
		slot13 = UIItemList.New(slot7, slot6)

		slot13:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				updateDrop(slot2:Find("itemBg/item"), slot12_1[slot1 + 1])
			end
		end)
		slot13:align(#slot12_1)
	end

	slot13 = slot2:getCardById(VipCard.MONTH)

	if slot13 and not slot13:isExpire() then
		slot16 = math.floor((slot13:getLeftDate() - pg.TimeMgr.GetInstance():GetServerTime()) / 86400)
		slot17 = slot1:getConfig("limit_arg")
		slot17 = slot17 or 0

		setScrollText(slot10, i18n("charge_month_card_lefttime_tip", slot16))
		setScrollText(slot0_1.monthTF:Find("Mask/leftTimeGo/Text"), i18n("charge_month_card_lefttime_tip", slot16))
		setActive(slot10, true)
		setActive(slot8, slot17 < slot16)
		setActive(slot0_1.monthTF:Find("NewTag"), false)
		setButtonEnabled(slot0_1.monthTF, slot16 <= slot17)
	else
		setActive(slot10, false)
		setActive(slot8, false)
		setActive(slot0_1.monthTF:Find("NewTag"), true)
		setButtonEnabled(slot0_1.monthTF, true)
	end

	onButton(slot0_1.parentContext, slot0_1.monthTF, function ()
		triggerButton(slot0_1.tr)
	end, SFX_PANEL)
end

slot0_0.destoryTimer = function(slot0)
end

return slot0_0
