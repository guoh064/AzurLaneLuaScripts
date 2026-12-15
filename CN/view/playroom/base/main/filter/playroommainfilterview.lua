local slot0_0
slot0_0 = class("PlayRoomMainFilterView", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2

	slot0:attach(slot2)

	slot0.contextData = slot3

	slot0:InitData()
	slot0:Init()
end

slot0_0.InitData = function(slot0_1)
	slot0_1.filterData = {
		{
			type = PlayRoomConst.ROOM_FILTER_TYPE.SORT,
			titleText = i18n("match_ui_room_filtertitle1"),
			btnList = {
				{
					text = PlayRoomConst.SORT_TEXT[PlayRoomConst.ROOM_SORT_TYPE.ROOM_PLAYER_SUM],
					clickBtn = function ()
						slot0_1.contextData.selectedRoomSortType = PlayRoomConst.ROOM_SORT_TYPE.ROOM_PLAYER_SUM

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomSortType == PlayRoomConst.ROOM_SORT_TYPE.ROOM_PLAYER_SUM
					end
				},
				{
					text = PlayRoomConst.SORT_TEXT[PlayRoomConst.ROOM_SORT_TYPE.ROOM_CREATE_TIME],
					clickBtn = function ()
						slot0_1.contextData.selectedRoomSortType = PlayRoomConst.ROOM_SORT_TYPE.ROOM_CREATE_TIME

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomSortType == PlayRoomConst.ROOM_SORT_TYPE.ROOM_CREATE_TIME
					end
				}
			}
		},
		{
			type = PlayRoomConst.ROOM_FILTER_TYPE.ROOM,
			titleText = i18n("match_ui_room_filtertitle2"),
			btnList = {
				{
					text = i18n("match_ui_room_filter4"),
					clickBtn = function ()
						slot0_1.contextData.selectedRoomType = PlayRoomConst.PLAY_ROOM_TYPE.ALL

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomType == PlayRoomConst.PLAY_ROOM_TYPE.ALL
					end
				},
				{
					text = i18n("match_ui_room_filter5"),
					clickBtn = function ()
						slot0_1.contextData.selectedRoomType = PlayRoomConst.PLAY_ROOM_TYPE.COMMON

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomType == PlayRoomConst.PLAY_ROOM_TYPE.COMMON
					end
				},
				{
					text = i18n("match_ui_room_filter6"),
					clickBtn = function ()
						slot0_1.contextData.selectedRoomType = PlayRoomConst.PLAY_ROOM_TYPE.PERSON

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomType == PlayRoomConst.PLAY_ROOM_TYPE.PERSON
					end
				}
			}
		},
		{
			type = PlayRoomConst.ROOM_FILTER_TYPE.STATE,
			titleText = i18n("match_ui_room_filtertitle3"),
			btnList = {
				{
					text = i18n("match_ui_room_filter7"),
					clickBtn = function ()
						slot0_1.contextData.selectedRoomState = PlayRoomConst.PLAY_ROOM_STATE.ALL

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomState == PlayRoomConst.PLAY_ROOM_STATE.ALL
					end
				},
				{
					text = i18n("match_ui_room_filter8"),
					clickBtn = function ()
						slot0_1.contextData.selectedRoomState = PlayRoomConst.PLAY_ROOM_STATE.WAIT

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomState == PlayRoomConst.PLAY_ROOM_STATE.WAIT
					end
				},
				{
					text = i18n("match_ui_room_filter9"),
					clickBtn = function ()
						slot0_1.contextData.selectedRoomState = PlayRoomConst.PLAY_ROOM_STATE.PLAYING

						slot0_1:emit(PlayRoomMainScene.ON_CLICK_ITEM_BTN)
					end,
					selected = function ()
						return slot0_1.contextData.selectedRoomState == PlayRoomConst.PLAY_ROOM_STATE.PLAYING
					end
				}
			}
		}
	}
end

slot0_0.Init = function(slot0_1)
	slot0_1.panelList = {}

	for slot4, slot5 in pairs(slot0_1.filterData) do
		slot0_1.panelList[slot4] = PlayRoomMainFilterPanel.New(Object.Instantiate(slot0_1.uiSortPanel, slot0_1.uiMainPanel), slot0_1)

		slot0_1.panelList[slot4]:didEnter(slot5, slot0_1.contextData)
	end

	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:Show(false)
	end)
	setActive(slot0_1._go, false)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.panelList) do
		slot5:willExit()
	end

	slot0.panelList = nil

	slot0:detach()
end

slot0_0.Show = function(slot0, slot1)
	if slot1 then
		slot0:RefreshUI()
	end

	setActive(slot0._go, slot1)
end

slot0_0.RefreshUI = function(slot0)
	for slot4, slot5 in ipairs(slot0.panelList) do
		slot5:RefreshUI()
	end
end

return slot0_0
