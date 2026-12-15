slot0 = class("SixthAnniversaryIslandShopWindowLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "SixthAnniversaryIslandGoodsWindow"
end

slot0.setGoods = function(slot0, slot1)
	slot0.goods = slot1
	slot0.singleCost = slot1:getConfig("resource_num")
	slot0.max = math.floor(Drop.New({
		type = slot1:getConfig("resource_category"),
		id = slot1:getConfig("resource_type")
	}):getOwnedCount() / slot0.singleCost)

	if slot1:getConfig("num_limit") ~= 0 then
		slot0.max = math.min(slot0.max, math.max(slot1:GetPurchasableCnt(), 0))
	end
end

slot0.init = function(slot0_1)
	local slot1, slot4
	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1._tf)

	slot1 = slot0_1._tf
	slot1 = slot1:Find("content/calc")

	setText(slot1:Find("cost/Text"), i18n("islandshop_tips3"))

	slot0_1.rtCost = slot1:Find("cost/number")
	slot0_1.rtCount = slot1:Find("dashboard/view/Text")

	onButton(slot0_1, slot1:Find("dashboard/minus_10"), function ()
		slot0_1:updateCount(-10)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("dashboard/plus_10"), function ()
		slot0_1:updateCount(10)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("dashboard/view/minus"), function ()
		slot0_1:updateCount(-1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("dashboard/view/plus"), function ()
		slot0_1:updateCount(1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("dashboard/plus_max"), function ()
		slot0_1:updateCount(slot0_1.max - slot0_1.count)
	end, SFX_PANEL)

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("content/bottom/btn_cancel"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot4 = slot0_1._tf

	onButton(slot0_1, slot4:Find("content/bottom/btn_confirm"), function ()
		local slot0
		if slot0_1.max < slot0_1.count then
			slot0 = pg.TipsMgr.GetInstance()

			slot0:ShowTips(i18n("islandshop_tips4", Drop.New({
				type = slot0_1.goods:getConfig("resource_category"),
				id = slot0_1.goods:getConfig("resource_type")
			}):getName()))

			return
		end

		slot0_1:emit(SixthAnniversaryIslandShopWindowMediator.SHOPPING_CONFIRM, slot0_1.count)
	end, SFX_CANCEL)
end

slot0.updateCount = function(slot0, slot1)
	slot0.count = math.clamp(slot0.count + slot1, 1, math.max(slot0.max, 1))

	setText(slot0.rtCount, slot0.count)
	setText(slot0.rtCost, slot0.count * slot0.singleCost)
end

slot0.didEnter = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.goods
	slot2 = slot1:getDropInfo()
	slot3 = slot0._tf:Find("content/main")

	updateDrop(slot3:Find("icon/IconTpl"), slot2)

	slot4, slot5 = slot2:getOwnedCount()

	setActive(slot3:Find("owner"), slot5)

	if slot5 then
		setText(slot3:Find("owner"), i18n("word_own1") .. slot4)
	end

	setText(slot3:Find("line/name"), slot2:getConfig("name"))
	setText(slot3:Find("line/content/Text"), string.gsub(slot2.desc or slot2:getConfig("desc"), "<[^>]+>", ""))
	GetImageSpriteFromAtlasAsync(Drop.New({
		type = slot1:getConfig("resource_category"),
		id = slot1:getConfig("resource_type")
	}):getIcon(), "", slot0._tf:Find("content/calc/cost/icon"))

	slot0.count = 1

	slot0:updateCount(0)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
