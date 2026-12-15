local slot0_0
slot0_0 = class("RefluxShopView", import("..base.BaseSubView"))
slot0_0.GiftPackType = {
	Gold = 3,
	Money = 1,
	Diamond = 2
}
slot0_0.GiftPackTypeName = {
	"pack_type_1",
	"pack_type_2",
	"pack_type_3"
}
slot0_0.Special_ID_Gold = 1
slot0_0.Special_ID_Gem = 14

slot0_0.getUIName = function(slot0)
	return "RefluxShopUI"
end

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:updateUI()
	slot0_0.SaveEnterTag()
end

slot0_0.OnDestroy = function(slot0)
	local slot6, slot7
	for slot4, slot5 in pairs(slot0_0.GiftPackType) do
		slot6 = slot0.packTimerList[slot5]

		if slot6 then
			slot6:Stop()

			slot0.packTimerList[slot5] = nil
		end

		slot7 = slot0.packNextTimerList[slot5]

		if slot7 then
			slot7:Stop()

			slot0.packNextTimerList[slot5] = nil
		end
	end
end

slot0_0.OnBackPress = function(slot0)
	slot0:Hide()
end

slot0_0.initData = function(slot0)
	slot0.refluxProxy = getProxy(RefluxProxy)
	slot0.shopProxy = getProxy(ShopsProxy)
end

slot0_0.initUI = function(slot0_1)
	local slot2
	setActive(slot0_1._tf:Find("BG/MoneyTip"), false)

	slot0_1.itemTpl = slot0_1._tf:Find("ItemTpl")
	slot0_1.packTpl = slot0_1._tf:Find("PackTpl")
	slot0_1.packContainerTF = slot0_1._tf:Find("Container")
	slot0_1.packItemList = UIItemList.New(slot0_1.packContainerTF, slot0_1.packTpl)

	slot0_1.packItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot1 = slot1 + 1

			slot0_1:updatePack(slot2, slot0_1.goodVOList[slot1], slot1)
		end
	end)

	slot0_1.packTimerList = {}
	slot0_1.packNextTimerList = {}
	slot2 = slot0_1.itemTpl:Find("CommonItemTemplate")

	setActive(slot2:Find("icon_bg/count"), true)
	setLocalScale(slot2, {
		x = 0.45,
		y = 0.45
	})
end

slot0_0.updateData = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0:getCurDayGiftPackIDList()
	slot2 = false

	if slot1[1] then
		slot2 = Goods.Create({
			shop_id = slot1[1]
		}, Goods.TYPE_CHARGE)
	end

	slot3 = Goods.Create({
		shop_id = slot1[2]
	}, Goods.TYPE_GIFT_PACKAGE)
	slot4 = Goods.Create({
		shop_id = slot1[3]
	}, Goods.TYPE_GIFT_PACKAGE)
	slot0.goodVOList = {
		slot2,
		slot3,
		slot4
	}
end

slot0_0.updateUI = function(slot0)
	slot0:updateData()
	slot0:updatePackList()
end

slot0_0.updateOutline = function(slot0)
	local slot1
	slot1 = slot0.packContainerTF.childCount

	for slot5 = 1, slot1 do
		slot7 = slot0.packContainerTF:GetChild(slot5 - 1)
		slot9 = slot7:Find("TimeLimit/Text"):GetComponent(typeof(Text))
		slot9.material = Object.Instantiate(slot9.material)
		slot11 = slot7:Find("Price/Text"):GetComponent(typeof(Text))
		slot11.material = Object.Instantiate(slot11.material)
		slot13 = slot7:Find("Mask/Text"):GetComponent(typeof(Text))
		slot13.material = Object.Instantiate(slot13.material)
	end
end

slot0_0.updateItem = function(slot0, slot1, slot2)
	local slot3, slot4, slot8
	slot3 = slot1:Find("Frame")
	slot4 = slot1:Find("Icon")
	slot5 = slot1:Find("Count")
	slot8 = slot2.count
	slot8 = slot8 or slot2[3]

	setText(slot5, slot8)
	setActive(slot3, false)
	setActive(slot4, false)
	setActive(slot5, false)

	slot9 = findTF(slot1, "CommonItemTemplate")

	setActive(slot9, true)
	updateDrop(slot9, {
		type = slot2.type or slot2[1],
		id = slot2.id or slot2[2],
		count = slot8
	})
end

slot0_0.updatePack = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot7, slot8, slot11, slot12, slot13, slot14, slot15, slot17, slot18, slot19, slot20, slot22, slot23, slot24, slot25, slot10_1, slot21_1
	if slot2_1 == false then
		setActive(slot1, false)

		return
	elseif slot3 == slot0_0.GiftPackType.Money and slot0_1:isBuyEver(slot2_1.id) then
		setActive(slot1, false)

		return
	else
		setActive(slot1, true)
	end

	slot4, slot5 = nil

	if slot3 ~= slot0_0.GiftPackType.Money then
		slot5 = Item.getConfigData(slot2_1:getConfig("effect_args")[1])
	end

	slot7 = nil

	setImageSprite(slot1:Find("PackIcon"), LoadSprite(slot3 == slot0_0.GiftPackType.Money and "chargeicon/" .. slot2_1:getConfig("picture") or slot5.icon), true)

	slot8 = slot1:Find("PackName")

	if slot3 == slot0_0.GiftPackType.Money then
		setText(slot8, slot2_1:getConfig("name_display"))
	else
		setText(slot8, slot5.name)
	end

	slot10_1 = nil
	slot10_1 = (slot3 ~= slot0_0.GiftPackType.Money or slot2_1:getConfig("display")) and slot5.display_icon
	slot11 = UIItemList.New(slot1:Find("ItemList"), slot0_1.itemTpl)

	slot11:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateItem(slot2, slot10_1[slot1 + 1])
		end
	end)
	slot11:align(#slot10_1)

	slot12 = slot1:Find("DescFrame/Text")

	if slot3 == slot0_0.GiftPackType.Money then
		setText(slot12, slot2_1:getConfig("descrip"))
	else
		setText(slot12, slot5.display)
	end

	slot13 = slot1:Find("TimeLimit")
	slot14 = slot13:Find("Text")
	slot15 = slot3 ~= slot0_0.GiftPackType.Money and slot0_1:isHaveNextPack(slot0_0.GiftPackTypeName[slot3])

	if slot15 and not slot0_1:isBuyEver(slot2_1.id) then
		setActive(slot13, true)
		slot0_1:updatePackTimeLimit(slot14, slot3)
	else
		setActive(slot13, false)
	end

	setActive(slot1:Find("MoneyTag"), slot3 == slot0_0.GiftPackType.Money)

	slot17 = slot1:Find("Price/IconMoney")
	slot18 = slot1:Find("Price/Icon")
	slot19 = slot1:Find("Price/Icon/Res")
	slot20 = slot1:Find("Price/Text")

	if slot3 == slot0_0.GiftPackType.Money then
		setActive(slot17, true)
		setActive(slot18, false)
		setText(slot20, slot2_1:getConfig("money"))
	else
		setActive(slot17, false)
		setActive(slot18, true)
		setText(slot20, slot2_1:getConfig("resource_num"))

		slot21_1 = slot2_1:getConfig("resource_type")
		slot22 = nil

		if slot21_1 == slot0_0.Special_ID_Gem then
			slot22 = "props/gem"
		elseif slot21_1 == slot0_0.Special_ID_Gold then
			slot22 = "props/gold"
		end

		setImageSprite(slot19, LoadSprite(slot22), true)
	end

	slot21_1 = slot1:Find("Mask")
	slot22 = slot0_1:isBuyEver(slot2_1.id)

	setActive(slot21_1, slot22)

	if slot22 then
		slot23 = slot21_1:Find("NextTime")
		slot24 = slot21_1:Find("Text")
		slot25 = slot21_1:Find("Sellout")

		if slot0_1:isHaveNextPack(slot0_0.GiftPackTypeName[slot3]) then
			setActive(slot23, true)
			setActive(slot24, true)
			setActive(slot25, false)
			slot0_1:updatePackNextTime(slot24, slot3)
		else
			setActive(slot23, false)
			setActive(slot24, false)
			setActive(slot25, true)
		end
	end

	onButton(slot0_1, slot1, function ()
		if not isActive(slot21_1) then
			slot0_1:confirm(slot2_1)
		end
	end, SFX_PANEL)
end

slot0_0.updatePackTimeLimit = function(slot0_1, slot1_1, slot2_1)
	local slot7, slot5_1, slot6_1
	slot5_1 = slot0_1:calcNextGiftPackSecByType(slot0_0.GiftPackTypeName[slot2_1], slot0_1:getCurDay())
	slot6_1 = slot0_1.packTimerList[slot2_1]

	if slot6_1 then
		slot6_1:Stop()

		slot0_1.packTimerList[slot2_1] = nil
	end

	slot7 = function()
		if slot5_1 >= 0 then
			setText(slot1_1, pg.TimeMgr.GetInstance():DescCDTime(slot5_1))

			slot5_1 = slot5_1 - 1
		else
			slot6_1:Stop()

			slot0_1.packTimerList[slot2_1] = nil
		end
	end

	slot6_1 = Timer.New(slot7, 1, -1)

	slot6_1:Start()

	slot0_1.packTimerList[slot2_1] = slot6_1

	slot7()
end

slot0_0.updatePackNextTime = function(slot0_1, slot1_1, slot2_1)
	local slot7, slot5_1, slot6_1
	slot5_1 = slot0_1:calcNextGiftPackSecByType(slot0_0.GiftPackTypeName[slot2_1], slot0_1:getCurDay())
	slot6_1 = slot0_1.packNextTimerList[slot2_1]

	if slot6_1 then
		slot6_1:Stop()

		slot0_1.packNextTimerList[slot2_1] = nil
	end

	slot7 = function()
		if slot5_1 >= 0 then
			setText(slot1_1, pg.TimeMgr.GetInstance():DescCDTime(slot5_1))

			slot5_1 = slot5_1 - 1
		else
			slot6_1:Stop()

			slot0_1.packNextTimerList[slot2_1] = nil
		end
	end

	slot6_1 = Timer.New(slot7, 1, -1)

	slot6_1:Start()

	slot0_1.packNextTimerList[slot2_1] = slot6_1

	slot7()
end

slot0_0.updatePackList = function(slot0)
	slot0.packItemList:align(#slot0.goodVOList)
end

slot0_0.isShowRedPot = function()
	if PlayerPrefs.GetInt("RefluxShop_Enter_Day", 0) < getProxy(RefluxProxy).signCount then
		return true
	else
		return false
	end
end

slot0_0.SaveEnterTag = function()
	PlayerPrefs.SetInt("RefluxShop_Enter_Day", getProxy(RefluxProxy).signCount)
end

slot0_0.getCurDay = function(slot0)
	local slot3, slot4
	slot3 = pg.TimeMgr.GetInstance():DiffDay(slot0.refluxProxy.returnTimestamp, pg.TimeMgr.GetInstance():GetServerTime())
	slot4 = #pg.return_giftpack_template.all

	if slot3 < slot4 then
		return slot3 + 1
	else
		return slot4
	end
end

slot0_0.getLevelIndex = function(slot0, slot1)
	local slot4
	slot2 = slot1 or slot0:getCurDay()
	slot4 = slot0.refluxProxy.returnLV
	slot5 = nil

	for slot9, slot10 in ipairs(pg.return_giftpack_template[slot2].level) do
		slot12 = slot10[2]

		if slot10[1] <= slot4 and slot4 <= slot12 then
			return slot9
		end
	end
end

slot0_0.getCurDayGiftPackIDByType = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot2 or slot0:getCurDay()

	if slot3 > #pg.return_giftpack_template.all then
		return false
	end

	slot4 = pg.return_giftpack_template[slot3][slot1]
	slot5 = slot3

	while slot4 == "" and slot5 > 1 do
		slot5 = slot5 - 1
		slot4 = pg.return_giftpack_template[slot5][slot1]
	end

	if slot4 == "" then
		return false
	else
		return slot4[slot0:getLevelIndex(slot5)]
	end
end

slot0_0.getCurDayGiftPackIDList = function(slot0)
	local slot1
	slot1 = slot0:getCurDay()

	return {
		[slot0_0.GiftPackType.Money] = slot0:getCurDayGiftPackIDByType("pack_type_1", slot1),
		[slot0_0.GiftPackType.Diamond] = slot0:getCurDayGiftPackIDByType("pack_type_2", slot1),
		[slot0_0.GiftPackType.Gold] = slot0:getCurDayGiftPackIDByType("pack_type_3", slot1)
	}
end

slot0_0.getNextGiftPackDayByType = function(slot0, slot1, slot2)
	local slot3, slot5
	slot3 = slot2 or slot0:getCurDay()

	if slot3 >= #pg.return_giftpack_template.all then
		return false
	end

	slot3 = slot3 + 1
	slot4 = pg.return_giftpack_template[slot3][slot1]
	slot5 = slot3

	while slot4 == "" and slot5 > 1 and slot5 <= #pg.return_giftpack_template.all do
		slot4 = pg.return_giftpack_template[slot5][slot1]
		slot5 = slot5 + 1
	end

	if slot4 == "" then
		return false
	else
		return slot5
	end
end

slot0_0.isHaveNextPack = function(slot0, slot1, slot2)
	return slot0:getNextGiftPackDayByType(slot1, slot2 or slot0:getCurDay()) ~= false
end

slot0_0.calcNextGiftPackSecByType = function(slot0, slot1, slot2)
	return slot0.refluxProxy.returnTimestamp + (slot0:getNextGiftPackDayByType(slot1, slot2 or slot0:getCurDay()) - 1) * 86400 - pg.TimeMgr.GetInstance():GetServerTime()
end

slot0_0.isBuyEver = function(slot0, slot1)
	slot2 = getProxy(ShopsProxy)

	return 0 + ChargeConst.getBuyCount(slot2:getChargedList(), slot1) + ChargeConst.getBuyCount(slot2:GetNormalList(), slot1) > 0
end

slot0_0.confirm = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot8, slot9, slot7_1
	if not slot1_1 then
		return
	end

	slot1_1 = Clone(slot1_1)

	if slot1_1:isChargeType() then
		slot3 = table.contains(slot0_1.firstChargeIds, slot1_1.id) or slot1_1:firstPayDouble()
		slot4 = slot3 and 4 or slot1_1:getConfig("tag")

		if slot1_1:isMonthCard() or slot1_1:isGiftBox() or slot1_1:isItemBox() or slot1_1:isPassItem() then
			slot5 = slot1_1:GetExtraServiceItem()
			slot6 = slot1_1:GetExtraDrop()
			slot7_1 = slot1_1:GetBonusItem()
			slot8, slot9 = nil

			if slot1_1:isPassItem() then
				slot8 = i18n("battlepass_pay_tip")
			elseif slot1_1:isMonthCard() then
				slot8 = i18n("charge_title_getitem_month")
				slot9 = i18n("charge_title_getitem_soon")
			else
				slot8 = i18n("charge_title_getitem")
			end

			slot0_1:emit(RefluxMediator.OPEN_CHARGE_ITEM_PANEL, {
				isChargeType = true,
				commodity = slot1_1,
				infoTip = slot1_1:GetInfoTip(),
				icon = "chargeicon/" .. slot1_1:getConfig("picture"),
				name = slot1_1:getConfig("name_display"),
				tipExtra = slot8,
				extraItems = slot5,
				price = slot1_1:getConfig("money"),
				isLocalPrice = slot1_1:IsLocalPrice(),
				tagType = slot4,
				isMonthCard = slot1_1:isMonthCard(),
				tipBonus = slot9,
				bonusItem = slot7_1,
				extraDrop = slot6,
				descExtra = slot1_1:getConfig("descrip_extra"),
				limitArgs = slot1_1:getConfig("limit_args"),
				onYes = function ()
					if ChargeConst.isNeedSetBirth() then
						slot0_1:emit(RefluxMediator.OPEN_CHARGE_BIRTHDAY)
					else
						pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
							shopId = slot1_1.id
						})
					end
				end
			})
		elseif slot1_1:isGem() then
			slot6 = slot1_1:getConfig("gem")

			slot0_1:emit(RefluxMediator.OPEN_CHARGE_ITEM_BOX, {
				isChargeType = true,
				commodity = slot1_1,
				icon = "chargeicon/" .. slot1_1:getConfig("picture"),
				name = slot1_1:getConfig("name_display"),
				price = slot1_1:getConfig("money"),
				isLocalPrice = slot1_1:IsLocalPrice(),
				tagType = slot4,
				normalTip = i18n("charge_start_tip", slot1_1:getConfig("money"), slot3 and slot6 + slot1_1:getConfig("gem") or slot6 + slot1_1:getConfig("extra_gem")),
				onYes = function ()
					if ChargeConst.isNeedSetBirth() then
						slot0_1:emit(RefluxMediator.OPEN_CHARGE_BIRTHDAY)
					else
						pg.m02:sendNotification(GAME.CHARGE_OPERATION, {
							shopId = slot1_1.id
						})
					end
				end
			})
		end
	else
		slot2 = {}
		slot4 = Item.getConfigData(slot1_1:getConfig("effect_args")[1])
		slot5 = slot4.display_icon

		if type(slot5) == "table" then
			for slot9, slot10 in ipairs(slot5) do
				table.insert(slot2, Drop.Create(slot10))
			end
		end

		slot6 = slot1_1:getConfig("resource_type") == slot0_0.Special_ID_Gold
		slot7_1 = nil
		slot7_1 = (not slot6 or i18n("charge_scene_buy_confirm_gold", slot1_1:getConfig("resource_num"), slot4.name)) and i18n("charge_scene_buy_confirm", slot1_1:getConfig("resource_num"), slot4.name)

		slot0_1:emit(RefluxMediator.OPEN_CHARGE_ITEM_PANEL, {
			isLocalPrice = false,
			isChargeType = false,
			isMonthCard = false,
			commodity = slot1_1,
			icon = slot4.icon,
			name = slot4.name,
			tipExtra = i18n("charge_title_getitem"),
			extraItems = slot2,
			price = slot1_1:getConfig("resource_num"),
			tagType = slot1_1:getConfig("tag"),
			isForceGold = slot6,
			onYes = function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					content = slot7_1,
					onYes = function ()
						pg.m02:sendNotification(GAME.SHOPPING, {
							count = 1,
							id = slot1_1.id
						})
					end
				})
			end
		})
	end
end

slot0_0.getAllRefluxPackID = function()
	local slot0, slot7, slot8, slot9
	slot0 = {}

	for slot4, slot5 in ipairs(pg.return_giftpack_template.all) do
		slot6 = pg.return_giftpack_template[slot5]
		slot7 = slot6.pack_type_1
		slot8 = slot6.pack_type_2
		slot9 = slot6.pack_type_3

		if type(slot7) == "table" then
			for slot13, slot14 in pairs(slot7) do
				table.insert(slot0, slot14)
			end
		end

		if type(slot8) == "table" then
			for slot13, slot14 in pairs(slot8) do
				table.insert(slot0, slot14)
			end
		end

		if type(slot9) == "table" then
			for slot13, slot14 in pairs(slot9) do
				table.insert(slot0, slot14)
			end
		end
	end

	return slot0
end

return slot0_0
