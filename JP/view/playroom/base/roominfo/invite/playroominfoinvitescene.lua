local slot0_0
slot0_0 = class("PlayRoomInfoInviteScene", import("view.base.BaseUI"))
slot0_0.PAGE = {
	GUILD = 2,
	FRIEND = 1
}

slot0_0.getUIName = function(slot0)
	return "IslandPlayRoomInfoInviteUI"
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
	setText(slot0_1.uiFriendText, i18n("island_friend"))
	setText(slot0_1.uiGuildText, i18n("island_guild"))
	onToggle(slot0_1, slot0_1.uiFriendToggle, function (slot0)
		if slot0 then
			slot0_1.selectedPage = slot0_0.PAGE.FRIEND

			slot0_1:RefreshUI()
		end

		slot0_1.uiFriendText.color = slot0 and Color.NewHex("FEFEFE") or Color.NewHex("6B6E75")
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.uiGuildToggle, function (slot0)
		if slot0 then
			slot0_1.selectedPage = slot0_0.PAGE.GUILD

			slot0_1:RefreshUI()
		end

		slot0_1.uiGuildText.color = slot0 and Color.NewHex("FEFEFE") or Color.NewHex("6B6E75")
	end, SFX_PANEL)

	slot0_1.uiFriendText.color = Color.NewHex("FEFEFE")
	slot0_1.uiGuildText.color = Color.NewHex("6B6E75")
	slot0_1.uiScrollView = LuaList.New(slot0_1, handler(slot0_1, slot0_1.IndexItem), slot0_1.uiList, PlayRoomInfoInviteItem)
end

slot0_0.didEnter = function(slot0)
	slot0.selectedPage = slot0_0.PAGE.FRIEND

	triggerToggle(slot0.uiFriendToggle, true)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0.uiScrollView:Dispose()

	slot0.uiScrollView = nil
end

slot0_0.RefreshUI = function(slot0)
	slot0.displayData = slot0:GetDisplayData()

	slot0.uiScrollView:StartScroll(#slot0.displayData)
	setActive(slot0.uiEmptyGo, #slot0.displayData <= 0)
end

slot0_0.IndexItem = function(slot0, slot1, slot2)
	slot2:didEnter(slot0.displayData[slot1])
end

slot0_0.RefreshItem = function(slot0)
	slot0.uiScrollView:Refresh()
end

slot0_0.GetDisplayData = function(slot0)
	local slot1, slot2
	slot1 = {}

	if slot0.selectedPage == slot0_0.PAGE.FRIEND then
		slot1 = getProxy(FriendProxy):getAllFriends()
	elseif slot0.selectedPage == slot0_0.PAGE.GUILD then
		slot2 = getProxy(GuildProxy):getRawData()
		slot1 = slot2 and slot2:getSortMemberWithoutSelf() or {}
	end

	table.sort(slot1, function (slot0, slot1)
		local slot2
		slot2 = slot0:isOnline()

		if slot2 ~= slot1:isOnline() then
			return slot2 == true
		end

		return slot1.preOnLineTime <= slot0.preOnLineTime
	end)

	return slot1
end

return slot0_0
