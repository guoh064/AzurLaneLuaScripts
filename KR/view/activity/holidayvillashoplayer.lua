slot0 = class("HolidayVillaShopLayer", import(".SixthAnniversaryIslandShopLayer"))

slot0.getUIName = function(slot0)
	return "HolidayVillaShopUI"
end

slot0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	setText(slot0.rtRes:Find("Text"), getProxy(ActivityProxy):getActivityById(ActivityConst.HOLIDAY_ACT_ID):getVitemNumber(66005))
end

slot0.refreshAllGoodsCard = function(slot0)
	slot0.goodsList = slot0.shop:getSortGoods()

	slot0.goodsItemList:align(#slot0.goodsList)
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
				slot0_1:emit(HolidayVillaShopMediator.OPEN_GOODS_WINDOW, slot0_1.goodsList[slot1_2])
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

return slot0
