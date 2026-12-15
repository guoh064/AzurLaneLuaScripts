local slot0_0
slot0_0 = class("NewEducateRankLayer", import("view.newEducate.base.NewEducateBaseUI"))
slot0_0.TYPE = {
	ATTR = PowerRank.TYPE_TB_ATTR_SUM,
	ENDLESS = PowerRank.TYPE_TB_ENDLESS_WAVE
}

slot0_0.getUIName = function(slot0)
	return "NewEducateRankUI"
end

slot0_0.init = function(slot0)
	local slot1, slot2
	slot1 = slot0._tf:Find("window")

	setText(slot1:Find("tip"), i18n("child2_rank_refresh_tip"))

	slot2 = slot1:Find("header")

	setText(slot2:Find("rank"), i18n("child2_rank_header_rank"))
	setText(slot2:Find("info"), i18n("child2_rank_header_info"))

	slot0.headerValueTF = slot2:Find("value")
	slot0.toggleTFs = {
		[slot0_0.TYPE.ATTR] = slot1:Find("toggles/attr")
	}

	setText(slot1:Find("toggles/attr/Text"), i18n("child2_rank_toggle_attr"))

	slot0.toggleTFs[slot0_0.TYPE.ENDLESS] = slot1:Find("toggles/endless")

	setText(slot1:Find("toggles/endless/Text"), i18n("child2_rank_toggle_endless"))

	slot0.playerRankTF = slot1:Find("player")
	slot0.rankRect = slot1:Find("view/content"):GetComponent("LScrollRect")
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot4_1, slot5_1
	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 1
	})

	slot3 = slot0_1._tf

	slot4_1 = function()
		slot0_1:closeView()
	end

	slot5_1 = SFX_PANEL

	onButton(slot0_1, slot3:Find("mask"), slot4_1, slot5_1)

	for slot4_1, slot5_1 in pairs(slot0_1.toggleTFs) do
		onToggle(slot0_1, slot5_1, function (slot0)
			if slot0 and (not slot0_1.curType or slot0_1.curType ~= slot4_1) then
				slot0_1.curType = slot4_1

				slot0_1:UpdateView()
			end

			quickPlayAnimation(slot5_1, slot0 and "Anim_NewEducateRankUI_sel" or "Anim_NewEducateRankUI_sel2")
		end, SFX_PANEL)
	end

	slot0_1.rankRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.rankRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.playerCard = NewEducateRankCard.New(slot0_1.playerRankTF, NewEducateRankCard.TYPE_SELF, slot0_1)

	slot0_1:InitData()
	triggerToggle(slot0_1.toggleTFs[slot0_0.TYPE.ATTR], true)
	NewEducateGuideSequence.CheckGuide(slot0_1.__cname)
end

slot0_0.InitData = function(slot0)
	slot0.cards = {}
	slot0.rankVOs = {}
	slot0.playerRankVOs = {}
	slot0.charId = slot0.contextData.char.id
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = NewEducateRankCard.New(slot1, NewEducateRankCard.TYPE_OTHER, slot0)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displayRankVOs[slot1 + 1], slot0.curType)
end

slot0_0.UpdateView = function(slot0)
	setText(slot0.headerValueTF, slot0.curType == slot0_0.TYPE.ATTR and i18n("child2_rank_header_attr") or i18n("child2_rank_header_wave"))

	if not slot0.rankVOs[slot0.curType] or getProxy(BillboardProxy):canFetch(slot0.curType, slot0.charId) then
		slot0:emit(NewEducateRankMediator.ON_GET_RANK, slot0.curType, slot0.charId)
	else
		slot0:UpdataRankList()
	end
end

slot0_0.UpdataRankList = function(slot0)
	local slot2
	slot0.displayRankVOs = {}
	slot1 = slot0.rankVOs[slot0.curType]

	for slot5, slot6 in ipairs(slot0.rankVOs[slot0.curType]) do
		table.insert(slot0.displayRankVOs, slot6)
	end

	slot0.rankRect:SetTotalCount(#slot0.displayRankVOs)

	slot2 = slot0.playerRankVOs[slot0.curType]

	setActive(slot0.playerRankTF, slot2)

	if slot2 then
		slot0.playerCard:Update(slot2, slot0.curType)
	end
end

slot0_0.OnGetRankDone = function(slot0, slot1, slot2, slot3, slot4)
	slot0.rankVOs[slot1] = slot3
	slot0.playerRankVOs[slot1] = slot4

	slot0:UpdataRankList()
end

slot0_0.willExit = function(slot0)
	ClearLScrollrect(slot0.rankRect)

	for slot4, slot5 in ipairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil

	slot0.playerCard:Dispose()
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
