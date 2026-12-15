slot0 = class("ChargeTecShipGiftSellLayer", import("...base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ChargeTecShipGiftSellLayer"
end

slot0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initUIText()
end

slot0.didEnter = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:updateGiftList()
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0.initData = function(slot0)
	local slot1, slot2, slot3
	slot0.showGoodVO = slot0.contextData.showGoodVO
	slot0.chargedList = slot0.contextData.chargedList
	slot0.goodVOList = slot0.showGoodVO:getSameLimitGroupTecGoods()
	slot0.normalGoodVO = nil
	slot0.highGoodVO = nil
	slot0.upGoodVO = nil

	for slot4, slot5 in ipairs(slot0.goodVOList) do
		if slot5:getConfig("limit_arg") == 1 then
			slot0.highGoodVO = slot5
		elseif slot5:getConfig("limit_arg") == 2 then
			slot0.normalGoodVO = slot5
		elseif slot5:getConfig("limit_arg") == 3 then
			slot0.upGoodVO = slot5
		end
	end

	slot0.goodVOShowList = {}
	slot1 = ChargeConst.getBuyCount(slot0.chargedList, slot0.normalGoodVO.id)
	slot2 = ChargeConst.getBuyCount(slot0.chargedList, slot0.highGoodVO.id)
	slot3 = ChargeConst.getBuyCount(slot0.chargedList, slot0.upGoodVO.id)

	if slot1 == 0 and slot2 == 0 and slot3 == 0 then
		table.insert(slot0.goodVOShowList, slot0.normalGoodVO)
		table.insert(slot0.goodVOShowList, slot0.highGoodVO)
	elseif slot1 > 0 and slot2 == 0 and slot3 == 0 then
		table.insert(slot0.goodVOShowList, slot0.normalGoodVO)
		table.insert(slot0.goodVOShowList, slot0.upGoodVO)
	elseif (slot1 <= 0 or slot3 <= 0) and slot2 > 0 then
		-- Nothing
	end
end

slot0.initUIText = function(slot0)
	setText(slot0._tf:Find("Adapt/TipBG/Text"), i18n("tech_package_tip"))
end

slot0.findUI = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.bg = slot1:Find("BG")
	slot1 = slot0_1._tf
	slot0_1.itemTpl = slot1:Find("ItemTpl")
	slot1 = slot0_1._tf
	slot0_1.giftTpl = slot1:Find("GiftTpl")
	slot1 = slot0_1._tf
	slot0_1.giftContainer = slot1:Find("List")
	slot0_1.giftUIItemList = UIItemList.New(slot0_1.giftContainer, slot0_1.giftTpl)
	slot1 = slot0_1.giftUIItemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateGiftTF(slot2, slot0_1.goodVOShowList[slot1 + 1])
		end
	end)
end

slot0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
end

slot0.updateGiftTF = function(slot0_1, slot1, slot2_1)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot15, slot17, slot20, slot23, slot24, slot18_1, slot19_1
	slot4 = slot1:Find("BG/Special")
	slot5 = slot1:Find("Buy/Normal")
	slot6 = slot1:Find("Buy/Special")
	slot7 = slot1:Find("Buy/Up")
	slot8 = slot1:Find("Buy/Disable")
	slot9 = slot1:Find("Title")
	slot10 = slot1:Find("GiftImage")
	slot11 = slot1:Find("Desc1")
	slot12 = slot1:Find("Desc2")
	slot13 = slot1:Find("List")
	slot15 = slot2_1:getConfig("limit_arg") == 2
	slot17 = ChargeConst.getBuyCount(slot0_1.chargedList, slot0_1.normalGoodVO.id) > 0

	setActive(slot1:Find("BG/Normal"), slot15)
	setActive(slot4, not slot15)
	setActive(slot5, slot15 and not slot17)
	setActive(slot6, slot2_1:getConfig("limit_arg") == 1)

	slot20 = slot2_1:getConfig("limit_arg") == 3

	setActive(slot7, slot20)
	setActive(slot8, slot15 and slot17)

	if slot15 and slot17 then
		setGray(slot1, true, true)
	end

	slot18_1 = function()
		pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
			shopId = slot2_1.id
		})
		slot0_1:closeView()
	end

	onButton(slot0_1, slot5, function ()
		slot18_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot6, function ()
		slot18_1()
	end, SFX_PANEL)
	onButton(slot0_1, slot7, function ()
		slot18_1()
	end, SFX_PANEL)
	setText(slot9, slot2_1:getConfig("name_display"))
	setText(slot11, slot2_1:getConfig("descrip"))
	setText(slot12, slot2_1:getConfig("descrip_extra"))

	slot24 = slot2_1

	setImageSprite(slot10, LoadSprite("chargeicon/" .. slot2_1.getConfig(slot24, "picture")), true)

	slot19_1 = {}
	slot23 = "display"

	for slot23, slot24 in ipairs(slot2_1:getConfig(slot23)) do
		table.insert(slot19_1, Drop.Create(slot24))
	end

	slot20 = UIItemList.New(slot13, slot0_1.itemTpl)

	slot20:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot6_2
			slot4 = slot2:Find("Container"):GetChild(0)
			slot5 = slot2:Find("TextMask/Text")
			slot6_2 = slot19_1[slot1 + 1]

			updateDrop(slot4, slot6_2)
			onButton(slot0_1, slot4, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot6_2)
			end, SFX_PANEL)
			setScrollText(slot5, slot6_2:getName())
		end
	end)
	slot20:align(#slot19_1)
end

slot0.updateGiftList = function(slot0)
	slot0.giftUIItemList:align(#slot0.goodVOShowList)
end

return slot0
