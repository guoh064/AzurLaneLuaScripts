local slot0_0
slot0_0 = class("FragmentShopPage", import(".ShamShopPage"))

slot0_0.GetPaintingCommodityUpdateVoice = function(slot0)
end

slot0_0.CanOpen = function(slot0, slot1, slot2)
	return pg.SystemOpenMgr.GetInstance():isOpenSystem(slot2.level, "FragmentShop")
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
end

slot0_0.CustomInit = function(slot0_1)
	onButton(slot0_1, slot0_1.resolveBtn, function ()
		if not slot0_1.resolvePanel then
			slot0_1.resolvePanel = FragResolvePanel.New(slot0_1)
			slot0_1.resolvePanel.event = slot0_1.event

			slot0_1.resolvePanel:Load()
		end

		slot0_1.resolvePanel.buffer:Reset()
		slot0_1.resolvePanel.buffer:Trigger("control")
	end, SFX_PANEL)
	getProxy(CommanderManualProxy):TaskProgressAdd(2023, 1)
end

slot0_0.OnUpdatePlayer = function(slot0)
	slot0:RefreshResItemList()
end

slot0_0.OnFragmentSellUpdate = function(slot0)
	if slot0.resolvePanel then
		slot0.resolvePanel.buffer:Reset()
		slot0.resolvePanel.buffer:Trigger("control")
	end
end

slot0_0.OnUpdateItems = function(slot0)
	slot0:RefreshResItemList()
end

slot0_0.GetResDataList = function(slot0)
	local slot1
	slot1 = {}

	table.insert(slot1, Drop.New({
		count = 0,
		type = DROP_TYPE_RESOURCE,
		id = PlayerConst.ResBlueprintFragment
	}))

	if not LOCK_UR_SHIP then
		table.insert(slot1, Drop.New({
			count = 0,
			type = DROP_TYPE_ITEM,
			id = pg.gameset.urpt_chapter_max.description[1]
		}))
	end

	for slot5, slot6 in ipairs(slot1) do
		slot6.count = slot6:getOwnedCount()
	end

	return slot1
end

slot0_0.OnUpdateCommodity = function(slot0, slot1)
	local slot2
	slot2 = nil

	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.goodsVO.id == slot1.id then
			slot2 = slot7

			break
		end
	end

	if slot2 then
		slot2.goodsVO = slot1

		ActivityGoodsCard.StaticUpdate(slot2.tf, slot1, slot0_0.TYPE_FRAGMENT)
	end
end

slot0_0.RefreshUI = function(slot0)
	slot0:UpdateTip()
	setActive(slot0.tipTextGo, true)
	setActive(slot0.helpBtn, false)
	setActive(slot0.resolveBtn, true)
	setActive(slot0.refreshBtn, false)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = ActivityGoodsCard.New(slot1)

	onButton(slot0_1, slot2_1.tf, function ()
		local slot0
		if not slot2_1.goodsVO:canPurchase() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("buy_countLimit"))

			return
		end

		slot0 = slot0_1

		slot0:OnClickCommodity(slot2_1.goodsVO, function (slot0, slot1)
			slot0_1:OnPurchase(slot0, slot1)
		end)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]
	slot3.goodsVO = slot4

	ActivityGoodsCard.StaticUpdate(slot3.tf, slot4, slot0_0.TYPE_FRAGMENT)
end

slot0_0.OnPurchase = function(slot0, slot1, slot2)
	slot0:emit(NewShopMainMediator.ON_FRAGMENT_SHOPPING, slot1.id, slot2)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.resolvePanel then
		slot0.resolvePanel:Destroy()

		slot0.resolvePanel = nil
	end
end

return slot0_0
