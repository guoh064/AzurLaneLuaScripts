slot0 = class("NewServerGiftPage", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "NewServerGiftPage"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
end

slot0.initData = function(slot0)
	slot0.player = getProxy(PlayerProxy):getData()
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_GIFT)
	slot0.goodIdList = slot0.activity:getConfig("config_data")

	slot0:updateGiftGoodsVOList()
end

slot0.initUI = function(slot0_1)
	slot0_1.content = slot0_1._tf:Find("scrollrect/content")
	slot0_1.soldOutTF = slot0_1._tf:Find("sold_out")

	setText(slot0_1.soldOutTF:Find("Text"), i18n("newserver_soldout"))
	setActive(slot0_1.soldOutTF, #slot0_1.giftGoodsVOList == 0)

	slot0_1.giftItemList = UIItemList.New(slot0_1.content, slot0_1._tf:Find("gift_tpl"))
	slot0_1.chargeCardTable = {}

	slot0_1.giftItemList:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventInit then
			slot0_1:initGift(go(slot2))
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:updateGift(go(slot2), slot1)
		end
	end)
	slot0_1.giftItemList:align(#slot0_1.giftGoodsVOList)
end

slot0.initGift = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = OldChargeCard.New(slot1)

	onButton(slot0_1, slot2_1.tr, function ()
		slot0_1:confirm(slot2_1.goods)
	end, SFX_PANEL)

	slot0_1.chargeCardTable[slot1] = slot2_1
end

slot0.updateGift = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.chargeCardTable[slot1]

	if not slot3 then
		slot0.initGift(slot1)

		slot3 = slot0.chargeCardTable[slot1]
	end

	slot4 = slot0.giftGoodsVOList[slot2]

	if slot4 then
		slot3:update(slot4, slot0.player, slot0.firstChargeIds)
	end
end

slot0.confirm = function(slot0_1, slot1_1)
	local slot2, slot5, slot4_1
	if not slot1_1 then
		return
	end

	slot1_1 = Clone(slot1_1)
	slot2 = {}
	slot4_1 = Item.getConfigData(slot1_1:getConfig("effect_args")[1])
	slot5 = slot4_1.display_icon

	if type(slot5) == "table" then
		for slot9, slot10 in ipairs(slot5) do
			table.insert(slot2, {
				type = slot10[1],
				id = slot10[2],
				count = slot10[3]
			})
		end
	end

	slot0_1:emit(NewServerCarnivalMediator.GIFT_OPEN_ITEM_PANEL, {
		isLocalPrice = false,
		isChargeType = false,
		isMonthCard = false,
		commodity = slot1_1,
		icon = slot4_1.icon,
		name = slot4_1.name,
		tipExtra = i18n("charge_title_getitem"),
		extraItems = slot2,
		price = slot1_1:getConfig("resource_num"),
		tagType = slot1_1:getConfig("tag"),
		onYes = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("charge_scene_buy_confirm", slot1_1:getConfig("resource_num"), slot4_1.name),
				onYes = function ()
					slot0_1:emit(NewServerCarnivalMediator.GIFT_BUY_ITEM, slot1_1.id, 1)
				end
			})
		end
	})
end

slot0.onUpdatePlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0.onUpdateGift = function(slot0)
	slot0:updateGiftGoodsVOList()
	slot0.giftItemList:align(#slot0.giftGoodsVOList)
	setActive(slot0.soldOutTF, #slot0.giftGoodsVOList == 0)
end

slot0.updateGiftGoodsVOList = function(slot0)
	local slot1
	slot0.normalList = getProxy(ShopsProxy):GetNormalList()
	slot0.giftGoodsVOList = {}

	for slot4, slot5 in pairs(slot0.goodIdList) do
		table.insert(slot0.giftGoodsVOList, Goods.Create({
			shop_id = slot5
		}, Goods.TYPE_NEW_SERVER))
	end

	slot1 = {}

	for slot5, slot6 in ipairs(slot0.giftGoodsVOList) do
		slot6:updateBuyCount(ChargeConst.getBuyCount(slot0.normalList, slot6.id))

		if slot6:canPurchase() then
			table.insert(slot1, slot6)
		end
	end

	slot0.giftGoodsVOList = slot1
end

slot0.isTip = function(slot0)
	if not slot0.playerId then
		slot0.playerId = getProxy(PlayerProxy):getData().id
	end

	return PlayerPrefs.GetInt("newserver_gift_first_" .. slot0.playerId) == 0
end

slot0.OnDestroy = function(slot0)
end

return slot0
