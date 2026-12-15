slot0 = class("IslandBookItemPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandBookItemUI"
end

slot0.GetIllustrationType = function(slot0)
	return IslandIllustration.TYPES.ITEM
end

slot0.GetHelpTip = function(slot0)
	return i18n("island_guide_help_item")
end

slot0.OnLoaded = function(slot0_1)
	setText(slot0_1._tf:Find("adapt/top/title/Text"), i18n("island_guide"))
	setText(slot0_1._tf:Find("adapt/top/title/Text/en"), i18n("island_guide_en"))

	slot0_1.viewTF = slot0_1._tf:Find("view")

	setActive(slot0_1._tf:Find("tpl"), false)

	slot0_1.scrollRect = slot0_1.viewTF:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.rightTF = slot0_1._tf:Find("right")
	slot0_1.rightNameTF = slot0_1.rightTF:Find("name")
	slot0_1.rightEnNameTF = slot0_1.rightTF:Find("zs/Text")
	slot0_1.rightDescTF = slot0_1.rightTF:Find("desc")
	slot0_1.rightProgressTF = slot0_1.rightTF:Find("progress")
	slot0_1.unlockBtn = slot0_1.rightTF:Find("unlock_btn")

	setText(slot0_1.unlockBtn:Find("Text"), i18n("island_guide_do_active"))

	slot0_1.getPointBtn = slot0_1.rightTF:Find("get_btn")

	setText(slot0_1.getPointBtn:Find("Text"), i18n("island_guide_collectionpoint"))

	slot0_1.pointPanel = slot0_1._tf:Find("adapt/point_panel")
	slot0_1.pointLevelTF = slot0_1.pointPanel:Find("Text")
	slot0_1.pointAwardTF = slot0_1.pointPanel:Find("award")
	slot0_1.pointAwardIcon = slot0_1.pointPanel:Find("award/icon")
	slot0_1.getPointAwardBtn = slot0_1.pointPanel:Find("award/get")
	slot0_1.gotAllPointAwardTF = slot0_1.pointPanel:Find("award/got")
	slot0_1.openAwardWinBtn = slot0_1.pointPanel:Find("award_btn")
	slot0_1.pointSliderTF = slot0_1.pointPanel:Find("slider")
	slot0_1.pointProgressTF = slot0_1.pointPanel:Find("slider/progress")
	slot0_1.awardListBox = IslandBookAwardListBox.New(slot0_1._tf, slot0_1.event, setmetatable({
		ShowMsgBox = function (slot0, slot1)
			slot0_1:ShowMsgBox(slot1)
		end,
		type = slot0_1:GetIllustrationType()
	}, {
		__index = slot0_1.contextData
	}))
end

slot0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.unlockBtn, function ()
		local slot0
		slot0 = slot0_1:GetCanUnlockIds()

		if #slot0 > 0 then
			slot0_1:emit(IslandMediator.UNLOCK_ILLUSTRATION, slot0)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getPointBtn, function ()
		slot0_1.getPointBtn:GetComponent(typeof(Animation)):Play()
		slot0_1:emit(IslandMediator.GET_COLLECT_POINT, slot0_1.canGetPointIds)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.openAwardWinBtn, function ()
		slot0_1.openAwardWinBtn:GetComponent(typeof(Animation)):Play()
		slot0_1.awardListBox:ExecuteAction("Show")
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getPointAwardBtn, function ()
		slot0_1.pointAwardTF:GetComponent(typeof(Animation)):Play()
		slot0_1:emit(IslandMediator.GET_POINT_AWARD, slot0_1.curLevelId)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/help"), function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_WHITOUT_BTN,
			content = slot0_1:GetHelpTip(),
			title = i18n("island_guide_character_help")
		})
	end, SFX_PANEL)

	slot0_1.cards = {}
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_UNLOCK_ILLUSTRATION_DONE, slot0.OnUnlockDone)
	slot0:AddListener(GAME.ISLAND_GET_COLLECT_POINT_DONE, slot0.Flush)
	slot0:AddListener(GAME.ISLAND_GET_POINT_AWARD_DONE, slot0.OnGetPointAwardDone)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_UNLOCK_ILLUSTRATION_DONE, slot0.OnUnlockDone)
	slot0:RemoveListener(GAME.ISLAND_GET_COLLECT_POINT_DONE, slot0.Flush)
	slot0:RemoveListener(GAME.ISLAND_GET_POINT_AWARD_DONE, slot0.OnGetPointAwardDone)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandIllustrationCard.New(slot1)
	slot0_1.cards[slot1] = slot2_1

	onButton(slot0_1, slot2_1._go, function ()
		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateSelected(nil)
		end

		slot0_1.showIllustration = slot2_1.illustration

		slot2_1:UpdateSelected(slot0_1.showIllustration.id)
		slot0_1:FlushRightPanel()
	end, SFX_PANEL)
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.showList[slot1 + 1]

	if slot4 then
		slot3:Update(slot4, slot0.showIllustration and slot0.showIllustration.id)
	end

	if slot0.triggerFirstCard and slot1 == 0 then
		slot0.triggerFirstCard = nil

		triggerButton(slot3._go)
	end
end

slot0.OnShow = function(slot0)
	slot0.triggerFirstCard = true

	slot0:Flush()
end

slot0.GetCanUnlockIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.showList) do
		if slot6:GetStatus() == IslandIllustration.STATUS.CAN_UNLOCK then
			table.insert(slot1, slot6.id)
		end
	end

	return slot1
end

slot0.OnUnlockDone = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		slot6:PlayUnlockAnim(slot1.ids)
	end

	slot0:Flush()
end

slot0.OnGetPointAwardDone = function(slot0, slot1)
	slot2 = slot1.dropData.abilitys or {}

	for slot6, slot7 in ipairs(slot2) do
		pg.TipsMgr.GetInstance():ShowTips(pg.island_ability_template[slot7.id].unlock_text)
	end

	slot0:Flush()
end

slot0.Flush = function(slot0)
	slot0.bookAgency = getProxy(IslandProxy):GetIsland():GetBookAgency()
	slot0.showList = slot0.bookAgency:GetListByType(slot0:GetIllustrationType())

	table.sort(slot0.showList, CompareFuncs({
		function (slot0)
			return slot0:GetStatus() == IslandIllustration.STATUS.CAN_UNLOCK and 0 or 1
		end,
		function (slot0)
			return pg.island_illustrated_guide[slot0.id].order
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0.scrollRect:SetTotalCount(#slot0.showList, -1)
	slot0:FlushRightPanel()
	slot0:FlushPointAwardInfos()
	slot0:FlushPointInfos()
end

slot0.FlushRightPanel = function(slot0)
	local slot1
	if not slot0.showIllustration then
		return
	end

	slot1 = slot0.showIllustration:GetStatus()

	setText(slot0.rightNameTF, slot0.showIllustration:GetName())
	setText(slot0.rightEnNameTF, slot0.showIllustration:GetEnName())
	setText(slot0.rightDescTF, slot1 == IslandIllustration.STATUS.UNLOCK and slot0.showIllustration:GetDesc() or i18n("island_guide_lock_desc"))
	setActive(slot0.unlockBtn, slot1 == IslandIllustration.STATUS.CAN_UNLOCK)
	slot0:FlushOnlyItem()
end

slot0.FlushOnlyItem = function(slot0)
	local slot2, slot3
	slot1 = slot0:GetIllustrationType() == IslandIllustration.TYPES.ITEM

	setActive(slot0.rightProgressTF, slot1)

	if slot1 then
		slot2 = slot0.showIllustration:GetHistoryCnt()
		slot3 = slot0.showIllustration:GetCurTarget()

		setText(slot0.rightProgressTF, slot3 and slot2 .. "/" .. slot3 or slot2)
	end
end

slot0.FlushPointAwardInfos = function(slot0)
	slot1 = slot0:GetIllustrationType()
	slot0.pointAwardGotIds = slot0.bookAgency:GetPointAwardGotIds(slot1)
	slot0.curLevelId = slot0.bookAgency:GetCurLevelPointAwardId(slot1)
	slot0.awardConfig = pg.island_collection_reward[slot0.curLevelId]

	setText(slot0.pointLevelTF, i18n("island_book_collection_award_title", slot0.awardConfig.level))

	slot0.curPoint, slot0.targetPoint = slot0.bookAgency:GetCurPointInfos(slot1)

	setText(slot0.pointProgressTF, slot0.curPoint .. "/" .. slot0.targetPoint)
	setSlider(slot0.pointSliderTF, 0, 1, slot0.curPoint / slot0.targetPoint)

	slot2 = slot0.bookAgency:IsGotAllPointAward(slot1)

	setActive(slot0.gotAllPointAwardTF, slot2)
	setActive(slot0.getPointAwardBtn, not slot2 and slot0.targetPoint <= slot0.curPoint)
	GetImageSpriteFromAtlasAsync(Drop.Create(slot0.awardConfig.award_display):getIcon(), "", slot0.pointAwardIcon)
end

slot0.FlushPointInfos = function(slot0)
	slot0.canGetPointIds = {}

	for slot4, slot5 in ipairs(slot0.showList) do
		if slot5:GetStatus() == IslandIllustration.STATUS.UNLOCK and slot5:IsTip() then
			table.insert(slot0.canGetPointIds, slot5.id)
		end
	end

	setActive(slot0.getPointBtn, #slot0.canGetPointIds > 0)
end

slot0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}

	if slot0.awardListBox then
		slot0.awardListBox:Destroy()

		slot0.awardListBox = nil
	end
end

return slot0
