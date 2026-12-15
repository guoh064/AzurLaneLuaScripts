slot0 = class("PlayRoomMainItem", import("view.base.BasePanel"))

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject
	slot0._tf = slot1
	slot0._parentClass = slot2

	bindComponent(slot0, slot0._go)
	slot0:attach(slot2)
	slot0:Init()
end

slot0.Init = function(slot0)
	setText(slot0.uiPersonText, i18n("match_ui_room_type4"))
	setText(slot0.uiFullText, i18n("match_ui_room_type3"))
	setText(slot0.uiPlayingText, i18n("match_ui_room_type1"))
	setText(slot0.uiJoinText, i18n("match_ui_room_type2"))
end

slot0.didEnter = function(slot0_1, slot1_1)
	local slot2
	setText(slot0_1.uiNameText, i18n("match_ui_room_name", slot1_1.name))
	setActive(slot0_1.uiViewerCntText, not PlayRoomConst.HIDE_VIEWER)
	setText(slot0_1.uiViewerCntText, i18n("play_room_viewer_tip", slot1_1.viewerCnt, PlayRoomTools.GetMaxViewerCnt(slot1_1.gameType)))
	setText(slot0_1.uiPlayerCntText, string.format("%s/%s", slot1_1.teamCnt, PlayRoomTools.GetMaxTeamCnt(slot1_1.gameType)))

	slot2 = slot1_1.roomState

	if slot2 == PlayRoomConst.PLAY_ROOM_STATE.WAIT then
		setActive(slot0_1.uiJoinBtn, true)
		setActive(slot0_1.uiPersonPanel, false)
		setActive(slot0_1.uiFullPanel, false)
		setActive(slot0_1.uiPlayingPanel, false)
		onButton(slot0_1, slot0_1.uiJoinBtn, function ()
			slot0_1:emit(PlayRoomMainMediator.JOIN_ROOM, {
				id = slot1_1.id,
				gameType = slot0_1.contextData.gameType
			})
		end, SFX_PANEL)
	end

	if slot1_1.roomType == PlayRoomConst.PLAY_ROOM_TYPE.PERSON then
		setActive(slot0_1.uiJoinBtn, false)
		setActive(slot0_1.uiPersonPanel, true)
		setActive(slot0_1.uiFullPanel, false)
		setActive(slot0_1.uiPlayingPanel, false)
	elseif slot2 == PlayRoomConst.PLAY_ROOM_STATE.FULL then
		setActive(slot0_1.uiJoinBtn, false)
		setActive(slot0_1.uiPersonPanel, false)
		setActive(slot0_1.uiFullPanel, true)
		setActive(slot0_1.uiPlayingPanel, false)
	elseif slot2 == PlayRoomConst.PLAY_ROOM_STATE.PLAYING then
		setActive(slot0_1.uiJoinBtn, false)
		setActive(slot0_1.uiPersonPanel, false)
		setActive(slot0_1.uiFullPanel, false)
		setActive(slot0_1.uiPlayingPanel, true)
	end
end

slot0.willExit = function(slot0)
	slot0:detach()
end

return slot0
