local slot0_0
slot0_0 = class("FriendScene", import("..base.BaseUI"))
slot0_0.FRIEND_PAGE = 1
slot0_0.SEARCH_PAGE = 2
slot0_0.REQUEST_PAGE = 3
slot0_0.BLACKLIST_PAGE = 4

slot0_0.getUIName = function(slot0)
	return "FriendUI"
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot2_1
	slot1 = {
		"ui/friendsui_atlas"
	}
	slot2_1 = {}

	slot3 = function(slot0)
		local slot1, slot2
		if not slot0 then
			return
		end

		slot1 = AttireFrame.attireFrameRes(slot0, slot0.id == getProxy(PlayerProxy):getRawData().id, AttireConst.TYPE_ICON_FRAME, slot0.propose)

		if slot1 and slot1 ~= "" then
			table.insert(slot2_1, "IconFrame/" .. slot1)
		end

		if slot0.score and slot0.rank then
			slot2 = SeasonInfo.getEmblem(slot0.score, slot0.rank)

			table.insert(slot2_1, "emblem/" .. slot2)
			table.insert(slot2_1, "emblem/n_" .. slot2)
		end
	end

	slot4 = ipairs
	slot5 = getProxy(FriendProxy):getAllFriends() or {}

	for slot7, slot8 in slot4(slot5) do
		slot3(slot8)
	end

	slot4 = ipairs
	slot5 = getProxy(NotificationProxy):getRequests() or {}

	for slot7, slot8 in slot4(slot5) do
		slot3(slot8.player)
	end

	slot4 = pairs
	slot5 = getProxy(FriendProxy):getBlackList() or {}

	for slot7, slot8 in slot4(slot5) do
		slot3(slot8)
	end

	return ResPathSupport.UniqueLuaArr(ResPathSupport.MergeLuaArr(slot0_0.super.getResource(slot0), slot1, slot2_1))
end

slot0_0.setFriendVOs = function(slot0, slot1)
	slot0.friendVOs = slot1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.playerVO = slot1
end

slot0_0.setRequests = function(slot0, slot1)
	slot0.requestVOs = slot1
end

slot0_0.setSearchResult = function(slot0, slot1)
	slot0.searchResultVOs = slot1
end

slot0_0.removeSearchResult = function(slot0, slot1_1)
	slot0:setSearchResult(_.select(slot0.searchResultVOs, function (slot0)
		return slot0.id ~= slot1_1
	end))
end

slot0_0.setBlackList = function(slot0, slot1)
	if slot1 then
		slot0.blackVOs = {}
		slot2 = pairs
		slot3 = slot1 or {}

		for slot5, slot6 in slot2(slot3) do
			table.insert(slot0.blackVOs, slot6)
		end
	end
end

slot0_0.init = function(slot0_1)
	local slot1, slot6, slot4_1
	slot0_1.pages = slot0_1._tf:Find("pages")
	slot1 = slot0_1._tf
	slot0_1.togglesTF = slot1:Find("blur_panel/adapt/left_length/frame/tagRoot")
	slot4_1 = slot0_1.event
	slot0_1.pages = {
		FriendListPage.New(slot0_1.pages, slot0_1.event, slot0_1.contextData),
		FriendSearchPage.New(slot0_1.pages, slot0_1.event),
		FriendRequestPage.New(slot0_1.pages, slot0_1.event),
		FriendBlackListPage.New(slot0_1.pages, slot4_1)
	}
	slot0_1.toggles = {}

	for slot4_1 = 1, slot0_1.togglesTF.childCount do
		slot6 = slot0_1.togglesTF
		slot0_1.toggles[slot4_1] = slot6:GetChild(slot4_1 - 1)

		onToggle(slot0_1, slot0_1.toggles[slot4_1], function (slot0)
			if slot0 then
				slot0_1:switchPage(slot4_1)
			end
		end, SFX_PANEL)
	end

	slot0_1.chatTipContainer = slot0_1.toggles[1]:Find("count")
	slot0_1.chatTip = slot0_1.toggles[1]:Find("count/Text"):GetComponent(typeof(Text))
	slot0_1.listEmptyTF = slot0_1._tf:Find("empty")

	setActive(slot0_1.listEmptyTF, false)

	slot0_1.listEmptyTxt = slot0_1.listEmptyTF:Find("Text")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("blur_panel/adapt/top/back_btn"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SOUND_BACK)
	triggerToggle(slot0_1.toggles[slot0_1.contextData.initPage or 1], true)
	slot0_1:updateRequestTip()
end

slot0_0.wrapData = function(slot0)
	return {
		friendVOs = slot0.friendVOs,
		requestVOs = slot0.requestVOs,
		searchResults = slot0.searchResultVOs,
		blackVOs = slot0.blackVOs,
		playerVO = slot0.playerVO
	}
end

slot0_0.updateEmpty = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = {}
	slot4 = ""

	if slot1 == slot0_0.FRIEND_PAGE then
		slot3 = slot2.friendVOs
		slot4 = i18n("list_empty_tip_friendui")
	elseif slot1 == slot0_0.SEARCH_PAGE then
		slot3 = slot2.searchResults
		slot4 = i18n("list_empty_tip_friendui_search")
	elseif slot1 == slot0_0.REQUEST_PAGE then
		slot3 = slot2.requestVOs
		slot4 = i18n("list_empty_tip_friendui_request")
	elseif slot1 == slot0_0.BLACKLIST_PAGE then
		slot3 = slot2.blackVOs
		slot4 = i18n("list_empty_tip_friendui_black")
	end

	setActive(slot0.listEmptyTF, not slot3 or #slot3 <= 0)
	setText(slot0.listEmptyTxt, slot4)
end

slot0_0.switchPage = function(slot0, slot1)
	if slot0.page then
		slot0.page:ExecuteAction("Hide")
	end

	slot2 = slot0.pages[slot1]
	slot3 = slot0:wrapData()

	slot2:ExecuteAction("Show")
	slot2:ExecuteAction("UpdateData", slot3)

	slot0.page = slot2

	slot0:updateEmpty(slot1, slot3)
end

slot0_0.updatePage = function(slot0, slot1)
	slot2 = slot0.pages[slot1]

	if slot0.page and slot2 == slot0.page then
		slot3 = slot0:wrapData()

		slot0.page:ExecuteAction("UpdateData", slot3)
		slot0:updateEmpty(slot1, slot3)
	end
end

slot0_0.updateChatNotification = function(slot0, slot1)
	setActive(slot0.chatTipContainer, slot1 > 0)

	slot0.chatTip.text = slot1
end

slot0_0.updateRequestTip = function(slot0)
	setActive(slot0.toggles[3]:Find("tip"), #slot0.requestVOs > 0)
end

slot0_0.closeInfromPanel = function(slot0)
	if not slot0.pages[3] then
		return
	end

	slot0.pages[3]:closeInfromPanel()
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.pages) do
		slot5:Destroy()
	end
end

return slot0_0
