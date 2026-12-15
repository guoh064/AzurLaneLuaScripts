local slot0_0
slot0_0 = class("WorldShopLayer", import("view.base.BaseUI"))
slot0_0.Listeners = {
	onUpdateGoods = "updateGoods"
}
slot0_0.optionsPath = {
	"adapt/top/title/option"
}

slot0_0.getUIName = function(slot0)
	return "WorldShopUI"
end

slot0_0.getBGM = function(slot0)
	return "story-richang"
end

slot0_0.init = function(slot0_1)
	for slot4, slot5_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot4] = function (...)
			slot0_0[slot5_1](slot0_1, ...)
		end
	end

	slot0_1.btnBack = slot0_1._tf:Find("adapt/top/title/back_button")
	slot0_1.rtRes = slot0_1._tf:Find("adapt/middle/content/res")
	slot0_1.rtResetTime = slot0_1._tf:Find("adapt/middle/content/resetTimer")
	slot0_1.rtResetTip = slot0_1._tf:Find("adapt/middle/content/resetTip")
	slot0_1.rtShop = slot0_1._tf:Find("adapt/middle/content/world_shop")
	slot0_1.goodsItemList = UIItemList.New(slot0_1.rtShop:Find("content"), slot0_1.rtShop:Find("content/item_tpl"))
	slot0_1.singleWindow = OriginShopSingleWindow.New(slot0_1._tf, slot0_1.event)
	slot0_1.multiWindow = OriginShopMultiWindow.New(slot0_1._tf, slot0_1.event)

	slot0_1:OverlayPanel(slot0_1._tf)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtRes, function ()
		slot0_1:emit(slot0_0.ON_DROP, {
			type = DROP_TYPE_RESOURCE,
			id = WorldConst.ResourceID
		})
	end, SFX_PANEL)
	slot0_1.goodsItemList:make(function (slot0, slot1, slot2)
		local slot3
		slot3 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot4_2, slot6_2
			slot4_2 = Goods.Create(slot0_1.goodsList[slot3], Goods.TYPE_WORLD)

			WorldGoodsCard.New(slot2):update(slot4_2)

			slot6_2 = slot4_2:getLimitCount()

			setText(slot2:Find("item/count_contain/label"), i18n("activity_shop_exchange_count"))
			setText(slot2:Find("item/count_contain/count"), slot6_2 - slot4_2.buyCount .. "/" .. slot6_2)
			setTextColor(slot2:Find("item/count_contain/count"), Color.New(unpack(ActivityGoodsCard.DefaultColor)))
			setTextColor(slot2:Find("item/count_contain/label"), Color.New(unpack(ActivityGoodsCard.DefaultColor)))
			onButton(slot0_1, slot2, function ()
				local slot0, slot1
				slot0 = nowWorld()

				if slot4_2:getConfig("genre") == ShopArgs.WorldCollection and slot0:GetTaskProxy():hasDoingCollectionTask() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("world_collection_task_tip_1"))

					return
				elseif slot4_2.id == 100000 and not underscore.any(underscore.values(slot0.pressingAwardDic), function (slot0)
					return slot0.flag
				end) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("world_complete_item_tip"))

					return
				end

				if not slot4_2:canPurchase() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

					return
				end

				slot1 = slot6_2 > 1 and slot0_1.multiWindow
				slot1 = slot1 or slot0_1.singleWindow

				slot1:ExecuteAction("Open", slot4_2, function (slot0, slot1)
					slot0_1:emit(WorldShopMediator.BUY_ITEM, slot0.id, slot1)
				end)
			end, SFX_PANEL)
		end
	end)
	slot0_1:AddWorldListener()

	slot1 = nowWorld()

	slot0_1:updateGoods(nil, nil, slot1:GetWorldShopGoodsDictionary())

	slot2 = slot1:IsReseted()

	setActive(slot0_1.rtResetTime, slot2)
	setActive(slot0_1.rtResetTip, not slot2)
	setText(slot0_1.rtResetTime:Find("number"), math.floor(slot1:GetResetWaitingTime() / 86400))
	setText(slot0_1.rtResetTip:Find("info"), i18n("world_shop_preview_tip"))

	if slot2 then
		WorldGuider.GetInstance():PlayGuide("WorldG180")
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.singleWindow:isShowing() then
		slot0.singleWindow:Close()

		return
	end

	if slot0.multiWindow:isShowing() then
		slot0.multiWindow:Close()

		return
	end

	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0.btnBack)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0:RemoveWorldListener()
	slot0.singleWindow:Destroy()
	slot0.multiWindow:Destroy()
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1

	GetImageSpriteFromAtlasAsync(Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = WorldConst.ResourceID
	}):getIcon(), "", slot0.rtRes:Find("icon"), true)
	setText(slot0.rtRes:Find("number"), slot0.player:getResource(WorldConst.ResourceID))
end

slot0_0.AddWorldListener = function(slot0)
	nowWorld():AddListener(World.EventUpdateShopGoods, slot0.onUpdateGoods)
end

slot0_0.RemoveWorldListener = function(slot0)
	nowWorld():RemoveListener(World.EventUpdateShopGoods, slot0.onUpdateGoods)
end

slot0_0.updateGoods = function(slot0, slot1, slot2, slot3)
	local slot4, slot8, slot14
	slot4 = pg.TimeMgr.GetInstance()
	slot5 = nowWorld()
	slot6 = slot5.expiredTime
	slot7 = slot5:GetTaskProxy()
	slot8 = {}

	for slot12, slot13 in pairs(slot3) do
		slot14 = ShopConst.GetShopConfig(slot12)

		if slot4:inTime(slot14.time) then
			if not slot4:inTime(slot14.time, slot6 - 1) then
				-- Nothing
			elseif slot12 == 100000 and not nowWorld():IsReseted() then
				-- Nothing
			elseif slot14.genre ~= ShopArgs.WorldCollection or slot13 ~= 0 or not slot7:getRecycleTask(slot14.effect_args[2]) then
				table.insert(slot8, {
					id = slot12,
					count = slot13
				})
			end
		end
	end

	table.sort(slot8, CompareFuncs({
		function (slot0)
			return ShopConst.GetShopConfig(slot0.id).order
		end,
		function (slot0)
			return slot0.id
		end
	}))

	slot0.goodsList = slot8

	slot0.goodsItemList:align(#slot0.goodsList)
end

return slot0_0
