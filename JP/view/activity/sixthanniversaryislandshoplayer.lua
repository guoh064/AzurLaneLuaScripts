slot0 = class("SixthAnniversaryIslandShopLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "SixthAnniversaryIslandShopUI"
end

slot0.setShop = function(slot0, slot1)
	slot0.shop = slot1
	slot0.goodsList = slot1:getSortGoods()
	slot0.activity = getProxy(ActivityProxy):getActivityById(slot1.activityId)
end

slot0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	setText(slot0.rtRes:Find("Text"), slot0.player:getResById(350) or 0)
end

slot0.init = function(slot0_1)
	local slot1, slot2, slot3, slot5
	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1._tf)

	slot1 = slot0_1._tf
	slot1 = slot1:Find("main")

	setText(slot1:Find("time/Text"), i18n("islandshop_tips1"))

	slot0_1.rtTime = slot1:Find("time/Text_2")
	slot0_1.rtRes = slot1:Find("tpl")
	slot2 = slot0_1._tf
	slot2 = slot2:Find("main/view/content")
	slot0_1.goodsItemList = UIItemList.New(slot2, slot2:Find("goods"))
	slot3 = slot0_1.goodsItemList

	slot3:make(function (slot0, slot1_2, slot2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			slot0_1.goodsCardDic[slot0_1.goodsList[slot1_2].id] = slot2

			onButton(slot0_1, slot2, function ()
				slot0_1:emit(SixthAnniversaryIslandShopMediator.OPEN_GOODS_WINDOW, slot0_1.goodsList[slot1_2])
			end, SFX_PANEL)
			slot0_1:updateGoodsCard(slot2, slot0_1.goodsList[slot1_2])
		end
	end)

	slot5 = slot0_1._tf

	onButton(slot0_1, slot5:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot5 = slot0_1._tf

	onButton(slot0_1, slot5:Find("main/btn_back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
end

slot0.updateGoodsCard = function(slot0, slot1_1, slot2)
	local slot3, slot5, slot7, slot6_1
	slot3 = slot2:CheckCntLimit()

	setActive(slot1_1:Find("mask"), not slot3)
	setGray(slot1_1, slot3 and not slot2:CheckArgLimit())

	slot5 = slot2:GetConsume()

	setActive(slot1_1:Find("btn_unable"), slot5:getOwnedCount() < slot5.count)
	setButtonEnabled(slot1_1, slot3)

	slot6_1 = slot2:getDropInfo()

	updateDrop(slot1_1:Find("icon/IconTpl"), slot6_1)
	onNextTick(function ()
		changeToScrollText(slot1_1:Find("Text"), slot6_1:getConfig("name"))
	end)
	GetImageSpriteFromAtlasAsync(Drop.New({
		type = slot2:getConfig("resource_category"),
		id = slot2:getConfig("resource_type")
	}):getIcon(), "", slot1_1:Find("res_icon"))
	setText(slot1_1:Find("btn_pay/cost"), slot2:getConfig("resource_num"))
	setText(slot1_1:Find("btn_unable/cost"), slot2:getConfig("resource_num"))

	slot7 = slot2:getConfig("num_limit")

	if slot7 == 0 then
		setText(slot1_1:Find("limit"), i18n("common_no_limit"))
	else
		setText(slot1_1:Find("limit"), i18n("islandshop_tips2") .. math.max(slot2:GetPurchasableCnt(), 0) .. "/" .. slot7)
	end
end

slot0.refreshGoodsCard = function(slot0, slot1)
	slot0:updateGoodsCard(slot0.goodsCardDic[slot1], slot0.shop:getGoodsById(slot1))
end

slot0.didEnter = function(slot0_1)
	local slot1_1
	slot1_1 = pg.TimeMgr.GetInstance()
	slot0_1.timer = Timer.New(function ()
		local slot0, slot1
		slot0 = slot0_1
		slot1 = slot0_1.delta and slot0_1.delta - 1
		slot0.delta = slot1 or slot0_1.activity.stopTime - slot1_1:GetServerTime()
		slot0 = string.format("%d" .. i18n("word_date") .. "%d" .. i18n("word_hour"), slot1_1:parseTimeFrom(slot0_1.delta))

		if slot0_1.strTime ~= slot0 then
			setText(slot0_1.rtTime, slot0)
		end
	end, 1)

	slot0_1.timer.func()
	slot0_1.timer:Start()

	slot0_1.goodsCardDic = {}

	slot0_1.goodsItemList:align(#slot0_1.goodsList)
end

slot0.willExit = function(slot0)
	slot0.timer:Stop()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
