slot0 = class("IslandShopItemLayer", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandShopItemUI"
end

slot0.OnLoaded = function(slot0)
	slot0.panel = slot0._tf:Find("panel")
	slot0.closeBtn = slot0.panel:Find("closeBtn")
	slot0.icon = slot0.panel:Find("icon")
	slot0.discount = slot0.panel:Find("discount")
	slot0.remainTimer = slot0.panel:Find("remainTimer")
	slot0.name = slot0.panel:Find("name")
	slot0.desc = slot0.panel:Find("desc")
	slot0.buyDesc = slot0.panel:Find("buyDesc")
	slot0.count = slot0.panel:Find("count/number_panel/value")
	slot0.leftBtn = slot0.panel:Find("count/left")
	slot0.rightBtn = slot0.panel:Find("count/right")
	slot0.minBtn = slot0.panel:Find("count/min")
	slot0.maxBtn = slot0.panel:Find("count/max")
	slot0.bottomItemList = UIItemList.New(slot0.panel:Find("itemList/Viewport/Content"), slot0.panel:Find("itemList/Viewport/Content/IslandItemTpl"))
	slot0.buyBtn = slot0.panel:Find("buyBtn")
	slot0.consumeIcon = slot0.buyBtn:Find("consume/icon")
	slot0.consumeCount = slot0.buyBtn:Find("consume/count")

	setText(slot0._tf:Find("panel/title"), i18n("island_3Dshop_buy_confirm"))
	setText(slot0._tf:Find("panel/buyBtn/text"), i18n("island_3Dshop_buy"))
	setText(slot0._tf:Find("panel/getDesc"), i18n("island_3Dshop_buy_tip0"))
end

slot0.OnInit = function(slot0_1)
	local slot3
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0.SetUp = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot6, slot8, slot9, slot10, slot5_1_1, slot7_1, slot11_1, slot12_1
	if slot0_1.charaId then
		GetImageSpriteFromAtlasAsync("island/islandshipiconall/" .. slot0_1.charaId, "", slot0_1.icon)
	else
		GetImageSpriteFromAtlasAsync(slot2_1:GetIcon(), "", slot0_1.icon)
	end

	setText(slot0_1.name, slot2_1:GetName())
	setText(slot0_1.desc, slot2_1:GetDescription())
	setActive(slot0_1.discount, slot2_1:GetDiscount() ~= 0)
	setText(slot0_1.discount:Find("Text"), "-" .. slot2_1:GetDiscount() .. "%")

	slot3 = slot2_1:IsTimeLimitCommodity()

	setActive(slot0_1.remainTimer, slot3)

	if slot3 then
		local slot5_1, slot6_1
		slot4 = slot2_1:getConfig("time")[2]
		slot5_1 = pg.TimeMgr.GetInstance()
		slot5_1 = slot5_1:Table2ServerTime({
			year = slot4[1][1],
			month = slot4[1][2],
			day = slot4[1][3],
			hour = slot4[2][1],
			min = slot4[2][2],
			sec = slot4[2][3]
		})
		slot6_1 = 86400

		slot0_1:StartTimer(function ()
			local slot1
			slot1 = slot5_1 - pg.TimeMgr.GetInstance():GetServerTime()

			if slot1 < slot6_1 then
				setText(slot0_1.remainTimer:Find("text"), pg.TimeMgr.GetInstance():DescCDTime(slot1))
			else
				setText(slot0_1.remainTimer:Find("text"), i18n("island_3Dshop_goods_time", math.floor(slot1 / slot6_1)))
			end
		end)
	end

	slot4 = i18n("island_3Dshop_buy_no")

	if slot2_1:GetMaxNum() ~= 0 then
		slot4 = slot4 .. i18n("island_3Dshop_last", slot2_1:GetMaxNum() - slot2_1.purchasedNum)
	end

	setText(slot0_1.buyDesc, slot4)

	slot5_1_1 = slot2_1:GetMaxNum() - slot2_1.purchasedNum

	if slot2_1:GetMaxNum() == 0 then
		slot5_1_1 = 999
	end

	slot6 = slot2_1:GetResourceConsume()
	slot7_1 = (100 - slot2_1:GetDiscount()) / 100 * slot6[3]
	slot8 = 1
	slot9 = slot6[1]
	slot10 = slot6[2]

	if slot9 == DROP_TYPE_RESOURCE then
		slot11_1 = getProxy(PlayerProxy):getRawData()

		if slot10 == 1 then
			slot8 = math.floor(slot11_1.gold / slot7_1)
		elseif slot10 == 4 or slot10 == 14 then
			slot8 = math.floor(slot11_1:getTotalGem() / slot7_1)
		end
	elseif slot9 == DROP_TYPE_ISLAND_ITEM then
		slot8 = math.floor(getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetOwnCount(slot10) / slot7_1)
	end

	slot5_1_1 = math.clamp(slot8, 1, slot5_1_1)
	slot11_1 = slot2_1:GetItemsWithPt()

	slot12_1 = function(slot0)
		local slot4
		slot4 = slot5_1_1
		slot0 = math.clamp(slot0, 1, slot4)
		slot0_1.curCount = slot0

		setText(slot0_1.count, slot0)

		for slot4 = 1, #slot0_1.itemsCountTFs do
			setText(slot0_1.itemsCountTFs[slot4], slot11_1[slot4][3] * slot0_1.curCount)
		end

		setText(slot0_1.consumeCount, math.ceil(slot7_1 * slot0_1.curCount))
	end

	pressPersistTrigger(slot0_1.leftBtn, 0.5, function (slot0)
		slot12_1(slot0_1.curCount - 1)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1.rightBtn, 0.5, function (slot0)
		slot12_1(slot0_1.curCount + 1)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1.minBtn, 0.5, function (slot0)
		slot12_1(slot0_1.curCount - 10)
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot0_1.maxBtn, 0.5, function (slot0)
		slot12_1(slot0_1.curCount + 10)
	end, nil, true, true, 0.1, SFX_PANEL)

	slot0_1.itemsCountTFs = {}

	slot0_1.bottomItemList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot11_1[slot1 + 1]

			updateCustomDrop(slot2, {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}, {
				style = "island"
			})
			table.insert(slot0_1.itemsCountTFs, slot2:Find("icon_bg/count_bg/count"))
		end
	end)
	slot0_1.bottomItemList:align(#slot11_1)
	slot12_1(1)

	if slot6[1] == DROP_TYPE_RESOURCE then
		GetImageSpriteFromAtlasAsync(Drop.New({
			type = slot6[1],
			id = slot6[2]
		}):getIcon(), "", slot0_1.consumeIcon)
	elseif slot6[1] == DROP_TYPE_ISLAND_ITEM then
		GetImageSpriteFromAtlasAsync(Drop.New({
			type = slot6[1],
			id = slot6[2]
		}):getIcon(), "", slot0_1.consumeIcon)
	end

	onButton(slot0_1, slot0_1.buyBtn, function ()
		slot0_1:emit(IslandMediator.BUY_COMMODITY, {
			{
				key = slot1_1,
				value1 = slot2_1.id,
				value2 = slot0_1.curCount
			}
		})
	end, SFX_PANEL)
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SHOP_OP_DONE, slot0.Hide)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SHOP_OP_DONE, slot0.Hide)
end

slot0.OnShow = function(slot0, slot1, slot2, slot3)
	slot0:BlurPanel(slot0._tf)

	slot0.shopId = slot1
	slot0.commodity = slot2

	slot0:SetUp(slot1, slot2)

	if slot3 then
		slot0.charaId = slot3
	end
end

slot0.Refresh = function(slot0)
	slot0:SetUp(slot0.shopId, slot0.commodity)
end

slot0.StartTimer = function(slot0, slot1)
	slot0.timer = Timer.New(slot1, 1, -1)

	slot0.timer:Start()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.OnHide = function(slot0)
	slot0:RemoveTimer()
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0.OnDestroy = function(slot0)
end

return slot0
