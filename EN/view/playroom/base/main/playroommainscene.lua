local slot0_0
slot0_0 = class("PlayRoomMainScene", import("view.base.BaseUI"))
slot0_0.ON_CLICK_ITEM_BTN = "PlayRoomMainScene:ON_CLICK_ITEM_BTN"

slot0_0.getUIName = function(slot0)
	return "IslandPlayRoomMainUI"
end

slot0_0.init = function(slot0_1)
	local slot2, slot6
	slot6 = slot0_1._tf

	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot6:Find("bg"),
			slot0_1.uiCreatePanel
		}
	})
	setText(slot0_1.uiTitleText, i18n("play_room_season"))
	setText(slot0_1.uiTitleEnText, i18n("play_room_season_en"))
	setText(slot0_1.uiCreateRoomText, i18n("match_ui_room_create"))
	setText(slot0_1.uiSearchText, i18n("match_ui_room_search"))

	slot0_1.uiLScrollView = LuaList.New(slot0_1, handler(slot0_1, slot0_1.IndexItem), slot0_1.uiScrollViewTf, PlayRoomMainItem)

	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCreateRoomBtn, function ()
		setActive(slot0_1.uiCreatePanel, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiQuickRoomBtn, function ()
		slot0_1:emit(PlayRoomMainMediator.JOIN_ROOM, {
			id = 0
		})
	end, SFX_PANEL)

	slot2 = slot0_1.uiQuickRoomBtn

	setText(slot2:Find("Text"), i18n("island_bar_quick_game"))
	onButton(slot0_1, slot0_1.uiRefreshRoomBtn, function ()
		slot0_1:emit(PlayRoomMainMediator.REFRESH_ROOM_LIST)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSearchBtn, function ()
		if slot0_1.uiInputField.text == "" then
			return
		end

		slot0_1.searchList = PlayRoomTools.SearchRoomList(slot0_1.uiInputField.text)

		slot0_1:RefreshRoomList()
	end, SFX_PANEL)
	onInputChanged(slot0_1, slot0_1.uiInputField, function ()
		if slot0_1.uiInputField.text == "" and slot0_1.searchList then
			slot0_1.searchList = nil

			slot0_1:RefreshRoomList()
		end
	end)
	onButton(slot0_1, slot0_1.uiSortBtn, function ()
		slot0_1.selectedAscend = not slot0_1.selectedAscend

		slot0_1:RefreshUI()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiFilterBtn, function ()
		slot0_1.filterPanelView:Show(true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCommonBtn, function ()
		slot0_1:emit(PlayRoomMainMediator.CREATE_ROOM, {
			type = PlayRoomConst.PLAY_ROOM_TYPE.COMMON,
			gameType = slot0_1:GetGameType()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiPersonBtn, function ()
		slot0_1:emit(PlayRoomMainMediator.CREATE_ROOM, {
			type = PlayRoomConst.PLAY_ROOM_TYPE.PERSON,
			gameType = slot0_1:GetGameType()
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiCloseCreateBtn, function ()
		setActive(slot0_1.uiCreatePanel, false)
	end)
end

slot0_0.didEnter = function(slot0)
	slot0:RefreshInputField()

	slot0.contextData.selectedRoomSortType = PlayRoomConst.ROOM_SORT_TYPE.ROOM_PLAYER_SUM
	slot0.contextData.selectedRoomType = PlayRoomConst.PLAY_ROOM_TYPE.ALL
	slot0.contextData.selectedRoomState = PlayRoomConst.PLAY_ROOM_STATE.ALL
	slot0.selectedAscend = true
	slot0.filterPanelView = PlayRoomMainFilterView.New(slot0.uiFilterPanel, slot0, slot0.contextData)
	slot0.eventList = {
		slot0:bind(slot0_0.ON_CLICK_ITEM_BTN, handler(slot0, slot0.OnRefreshSortBtn))
	}

	slot0:emit(PlayRoomMainMediator.REFRESH_ROOM_LIST)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	for slot4, slot5 in ipairs(slot0.eventList) do
		slot0:disconnect(slot5)
	end

	slot0.filterPanelView:willExit()

	slot0.filterPanelView = nil

	slot0.uiLScrollView:Dispose()

	slot0.uiLScrollView = nil
end

slot0_0.GetGameType = function(slot0)
	return slot0.contextData.gameType
end

slot0_0.FilterRoomList = function(slot0, slot1)
	return PlayRoomTools.SortRoomList(PlayRoomTools.FilterRoomState(PlayRoomTools.FilterRoomType(slot1, slot0.contextData.selectedRoomType), slot0.contextData.selectedRoomState), slot0.contextData.selectedRoomSortType, slot0.selectedAscend)
end

slot0_0.RefreshUI = function(slot0)
	slot0:RefreshSortText()
	slot0:RefreshSortAscend()
	slot0:RefreshRoomList()

	slot0.uiSortArrTf.localScale = slot0.selectedAscend and Vector2(1, -1, 1) or Vector2(1, 1, 1)
end

slot0_0.RefreshRoomList = function(slot0)
	slot1 = nil
	slot1 = slot0:FilterRoomList((not slot0.searchList or slot0.searchList) and getProxy(PlayRoomProxy):GetPlayRoomList())
	slot0.sortList = slot1

	slot0.uiLScrollView:StartScroll(#slot1)
	setActive(slot0.uiEmptyGo, #slot1 <= 0)
end

slot0_0.RefreshInputField = function(slot0)
	slot0.uiInputField.text = ""
end

slot0_0.IndexItem = function(slot0, slot1, slot2)
	slot2:didEnter(slot0.sortList[slot1])
end

slot0_0.ShowFilterPanel = function(slot0, slot1)
	slot0.filterPanelView:Show(slot1)
end

slot0_0.OnRefreshSortBtn = function(slot0)
	slot0.filterPanelView:RefreshUI()
	slot0:RefreshUI()
end

slot0_0.RefreshSortText = function(slot0)
	setText(slot0.uiSortText, PlayRoomConst.SORT_TEXT[slot0.contextData.selectedRoomSortType])
end

slot0_0.RefreshSortAscend = function(slot0)
end

slot0_0.OnCreateRoomOver = function(slot0)
	setActive(slot0.uiCreatePanel, false)
	slot0:RefreshUI()
end

slot0_0.OnQuickRoomFail = function(slot0_1)
	local slot1
	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		content = i18n("island_bar_quick_tip"),
		onYes = function ()
			triggerButton(slot0_1.uiCreateRoomBtn)
		end
	})
end

return slot0_0
