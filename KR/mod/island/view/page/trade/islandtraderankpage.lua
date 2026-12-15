local slot0_0
slot0_0 = class("IslandTradeRankPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandTradeRankUI"
end

slot0_0.OnLoaded = function(slot0_1)
	setText(slot0_1._tf:Find("title/Text"), i18n("island_trade_rank_num_label"))
	setText(slot0_1._tf:Find("title/Text_1"), i18n("island_trade_rank_info_label"))
	setText(slot0_1._tf:Find("title/Text_2"), i18n("island_trade_rank_price_label"))
	setText(slot0_1._tf:Find("tpl/main/visit/Text"), i18n("island_visit_title"))
	setText(slot0_1._tf:Find("tpl/main/invite/Text"), i18n("island_trade_invite_label"))

	slot0_1.scrollrect = slot0_1._tf:Find("scrollrect"):GetComponent("LScrollRect")

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.selfRankCard = IslandTradeRankCard.New(slot0_1._tf:Find("tpl"))
	slot0_1.cards = {}
end

slot0_0.Show = function(slot0_1, slot1, slot2)
	slot0_0.super.Show(slot0_1)

	slot0_1.mode = slot2

	seriesAsync({
		function (slot0)
			slot0_1:RequestRank(slot0)
		end
	}, function ()
		local slot0, slot1
		slot0, slot1, slot0_1.rankNums = slot0_1:GetDislays()

		slot0_1:DisplayResult(slot1, slot0)
		slot0_1:UpdateSelfRank(slot0)
	end)
end

slot0_0.GetDislays = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6
	slot1, slot2 = nil

	if slot0_1.mode == IslandTradePage.MODE_SELL then
		slot1, slot2 = getProxy(IslandProxy):GetIsland():GetTradeAgency():GetSellRanks()
	elseif slot0_1.mode == IslandTradePage.MODE_PURCHAS then
		slot1, slot2 = getProxy(IslandProxy):GetIsland():GetTradeAgency():GetRanks()
	end

	slot3 = {}

	table.insert(slot3, slot2)

	for slot7, slot8 in ipairs(slot1) do
		if slot8:IsVaild() then
			table.insert(slot3, slot8)
		end
	end

	table.sort(slot3, function (slot0, slot1)
		if slot0_1.mode == IslandTradePage.MODE_SELL then
			return slot1.value < slot0.value
		elseif slot0_1.mode == IslandTradePage.MODE_PURCHAS then
			return slot0.value < slot1.value
		end
	end)

	slot4 = {}
	slot5 = 0
	slot6 = 0

	for slot10, slot11 in ipairs(slot3) do
		if slot11.value ~= slot5 then
			slot4[slot11.value] = slot6 + 1
			slot5 = slot11.value
		end
	end

	return slot2, slot3, slot4
end

slot0_0.RequestRank = function(slot0, slot1)
	slot0:emit(IslandBaseMediator.REQ_TRADE_RANK, slot1)
end

slot0_0.DisplayResult = function(slot0, slot1, slot2)
	slot0.displays = {}

	for slot6, slot7 in ipairs(slot1) do
		if slot7.id ~= slot2.id then
			table.insert(slot0.displays, slot7)
		end
	end

	slot0.scrollrect:SetTotalCount(#slot0.displays)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandTradeRankCard.New(slot1)

	onButton(slot0_1, slot2_1.visitBtn, function ()
		slot0_1:emit(IslandBaseMediator.ENTER_ISLAND, slot2_1.id)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]
	slot5 = slot0.rankNums[slot4.value]

	assert(slot5, slot4.value)
	slot3:Update(slot5, slot4, slot1)
end

slot0_0.UpdateSelfRank = function(slot0_1, slot1)
	local slot3
	slot3 = slot0_1.selfRankCard

	slot3:Update(slot0_1.rankNums[slot1.value], slot1, 0)
	onButton(slot0_1, slot0_1.selfRankCard.inviteBtn, function ()
		slot0_1:emit(IslandTradePage.OPEN_INVITE_PAGE)
	end, SFX_PANEL)
end

slot0_0.OnDestory = function(slot0)
	ClearLScrollrect(slot0.scrollrect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil

	slot0.selfRankCard:Dispose()
end

return slot0_0
