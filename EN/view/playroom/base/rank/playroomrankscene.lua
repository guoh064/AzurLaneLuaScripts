local slot0_0
slot0_0 = class("PlayRoomRankScene", import("view.base.BaseUI"))
slot0_0.PAGE = {
	ALL = 0,
	FRIEND = 1,
	GUILD = 2
}

slot0_0.getUIName = function(slot0)
	return "IslandPlayRoomRankUI"
end

slot0_0.init = function(slot0_1)
	local slot6
	slot6 = slot0_1._tf

	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot6:Find("bg")
		}
	})
	onButton(slot0_1, slot0_1.uiBgBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	setText(slot0_1.uiFriendText1, i18n("island_friend"))
	setText(slot0_1.uiFriendText2, i18n("island_friend"))
	setText(slot0_1.uiGuildText1, i18n("island_guild"))
	setText(slot0_1.uiGuildText2, i18n("island_guild"))
	setText(slot0_1.uiAllText1, i18n("channel_name_1"))
	setText(slot0_1.uiAllText2, i18n("channel_name_1"))
	triggerToggle(slot0_1.uiFriendToggle, true)
	onToggle(slot0_1, slot0_1.uiFriendToggle, function (slot0)
		if slot0 then
			slot0_1.selectedPage = slot0_0.PAGE.FRIEND

			slot0_1:RefreshUI()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.uiGuildToggle, function (slot0)
		if slot0 then
			slot0_1.selectedPage = slot0_0.PAGE.GUILD

			slot0_1:RefreshUI()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.uiAllToggle, function (slot0)
		if slot0 then
			slot0_1.selectedPage = slot0_0.PAGE.ALL

			slot0_1:RefreshUI()
		end
	end, SFX_PANEL)

	slot0_1.uiScrollView = LuaList.New(slot0_1, handler(slot0_1, slot0_1.IndexItem), slot0_1.uiList, PlayRoomRankItem)
	slot0_1.rankItemView = PlayRoomRankItem.New(slot0_1.uiItem, slot0_1)
end

slot0_0.didEnter = function(slot0)
	slot0.selectedPage = slot0_0.PAGE.FRIEND
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0.uiScrollView:Dispose()

	slot0.uiScrollView = nil

	slot0.rankItemView:willExit()

	slot0.rankItemView = nil
end

slot0_0.RefreshUI = function(slot0)
	slot0.displayData = slot0:GetDisplayData()

	slot0.uiScrollView:StartScroll(#slot0.displayData)
	slot0.rankItemView:didEnter(getProxy(PlayRoomProxy):GetSelfRankData(slot0.contextData.gameType))
end

slot0_0.IndexItem = function(slot0, slot1, slot2)
	slot2:didEnter(slot0.displayData[slot1])
end

slot0_0.GetDisplayData = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = {}
	slot2 = {}
	slot3 = getProxy(PlayRoomProxy):GetRankData(slot0.contextData.gameType)

	if slot0.selectedPage == slot0_0.PAGE.FRIEND then
		slot2 = getProxy(FriendProxy):getAllFriends()
	elseif slot0.selectedPage == slot0_0.PAGE.GUILD then
		slot4 = getProxy(GuildProxy):getRawData()
		slot2 = slot4 and slot4:getSortMemberWithoutSelf() or {}
	else
		return slot3
	end

	slot4 = {}

	for slot8, slot9 in ipairs(slot2) do
		table.insert(slot4, slot9.id)
	end

	for slot8, slot9 in ipairs(slot3) do
		if table.keyof(slot4, slot9.playerData.id) then
			table.insert(slot1, slot9)
		end
	end

	return slot1
end

return slot0_0
