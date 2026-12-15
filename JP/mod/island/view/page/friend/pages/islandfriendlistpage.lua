local slot0_0
slot0_0 = class("IslandFriendListPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandFriendListUI"
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.morePanel = slot0_1._tf:Find("scrollrect/content/more_panel")
	slot0_1.whiteBtn = slot0_1.morePanel:Find("white")
	slot0_1.blackBtn = slot0_1.morePanel:Find("black")
	slot0_1.delBtn = slot0_1.morePanel:Find("del")
	slot0_1.cards = {}
	slot0_1._scrollrect = slot0_1._tf:Find("scrollrect"):GetComponent("LScrollRect")

	slot0_1._scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1._scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	setText(slot0_1.morePanel:Find("white/Text"), i18n("island_whiteList"))
	setText(slot0_1.morePanel:Find("black/Text"), i18n("island_blackList"))

	if slot0_1.delBtn then
		setText(slot0_1.morePanel:Find("del/Text"), i18n("island_btn_label_del"))
	end
end

slot0_0.CreateCard = function(slot0, slot1)
	return IslandFriendCard.New(slot1)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = slot0_1:CreateCard(slot1)

	onButton(slot0_1, slot2_1.visitBtn, function ()
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandVisit(playerId))
		slot0_1:emit(IslandMediator.ENTER_ISLAND, slot2_1.player.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.moreBtn, function ()
		if slot0_1.isOpenMore then
			slot0_1:CloseMorePanel()
		else
			slot0_1:OpenMorePanel(slot2_1.player, slot2_1.moreBtn.parent.parent:InverseTransformPoint(slot2_1.moreBtn.position))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.cardBtn, function ()
		slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandOtherCardPage", {
			slot2_1.player.id
		})
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OpenMorePanel = function(slot0, slot1, slot2)
	slot0.isOpenMore = true

	setActive(slot0.morePanel, true)
	slot0.morePanel:SetAsLastSibling()

	slot0.morePanel.localPosition = slot2 - Vector3(110, 0, 0)
	slot0.whiteBtn = slot0.morePanel:Find("white")
	slot0.blackBtn = slot0.morePanel:Find("black")
	slot0.delBtn = slot0.morePanel:Find("del")

	slot0:InitMoreBtns(slot1)
end

slot0_0.InitMoreBtns = function(slot0_1, slot1_1)
	onButton(slot0_1, slot0_1.whiteBtn, function ()
		slot0_1:emit(IslandMediator.ADD_WHITE_LIST, slot1_1.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.blackBtn, function ()
		slot0_1:emit(IslandMediator.ADD_BLACK_LIST, slot1_1.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.delBtn, function ()
		local slot0
		slot0 = pg.NewStyleMsgboxMgr.GetInstance()

		slot0:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
			contentText = i18n("remove_friend_tip"),
			onConfirm = function ()
				slot0_1:emit(IslandMediator.REMOVE_FRIEND, slot1_1.id)
			end
		})
	end, SFX_PANEL)
end

slot0_0.CloseMorePanel = function(slot0)
	slot0.isOpenMore = false

	setActive(slot0.morePanel, false)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:InitList()
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)

	if slot0.isOpenMore then
		slot0:CloseMorePanel()
	end
end

slot0_0.Flush = function(slot0)
	slot0:InitList()
end

slot0_0.GetData = function(slot0, slot1_1)
	local slot3, slot2_1
	slot2_1 = getProxy(FriendProxy):getAllFriends()

	if #slot2_1 <= 0 then
		return slot1_1({})
	end

	slot3 = {}

	for slot7, slot8 in pairs(slot2_1) do
		table.insert(slot3, slot8.id)
	end

	slot0:emit(IslandMediator.GET_GIFT_TAG, slot3, function ()
		slot1_1(slot2_1)
	end)
end

slot0_0.InitList = function(slot0_1)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:LoadingOn()
	slot0_1:GetData(function (slot0)
		pg.UIMgr.GetInstance():LoadingOff()

		slot0_1.displays = slot0

		slot0_1._scrollrect:SetTotalCount(#slot0_1.displays)
	end)
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0._scrollrect)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = nil
end

return slot0_0
