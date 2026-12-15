slot0 = class("PlayRoomCheatBarEntranceScene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "IslandCheatBarEntranceUI"
end

slot0.init = function(slot0_1)
	setText(slot0_1.uiPointTipsText, i18n("match_ui_point"))
	setText(slot0_1.uiRoomText, i18n("match_ui_room_list"))
	setText(slot0_1.uiMatchText, i18n("match_ui_point_match"))
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SPX_PANEL)
	onButton(slot0_1, slot0_1.uiRoomBtn, function ()
		if getProxy(PlayRoomProxy):GetMatchFlag() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("match_ui_matching2"))

			return
		end

		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = PlayRoomMainScene,
			mediator = PlayRoomMainMediator,
			data = {
				gameType = slot0_1:GetGameType()
			}
		}))
	end, SPX_PANEL)
	onButton(slot0_1, slot0_1.uiMatchBtn, function ()
		local slot0, slot1
		slot0 = getProxy(PlayRoomProxy)

		if slot0:GetMatchFlag() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("match_ui_matching2"))

			return
		end

		slot1 = slot0:GetMatchCD()

		if pg.TimeMgr.GetInstance():GetServerTime() < slot1 then
			PlayRoomTools.ShowPunishementBox(slot1)

			return
		end

		slot0_1:emit(PlayRoomEntranceMediator.ON_CLICK_MATCH, {
			type = PlayRoomConst.PLAY_ROOM_TYPE.MATCH,
			gameType = slot0_1:GetGameType()
		})
	end, SPX_PANEL)
	onButton(slot0_1, slot0_1.uiRankBtn, function ()
		slot0_1:emit(BaseUI.ON_ADD_SUBLAYER, Context.New({
			viewComponent = PlayRoomRankScene,
			mediator = PlayRoomRankMediator,
			data = {
				gameType = slot0_1:GetGameType()
			}
		}))
	end, SPX_PANEL)
	onButton(slot0_1, slot0_1.uiHelpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_bar.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSwitchBtn, function ()
		slot0_1:emit(PlayRoomEntranceMediator.ON_CLICK_CHANGE_CHARACTER)
	end, SPX_PANEL)
end

slot0.didEnter = function(slot0)
	local slot2
	setText(slot0.uiPointText, PlayRoomTools.GetPtScrore(slot0:GetGameType()))
	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. PlayRoomTools.GetPtScoreIcon(slot0:GetGameType()), "", slot0.uiPointImage, true)

	if slot0.contextData.params and slot0.contextData.params.skipInit then
		slot0.contextData.params.skipInit = false
	else
		slot0:emit(PlayRoomEntranceMediator.REFRESH_ROOM_INFO)
	end

	slot2 = getProxy(PlayerProxy):getRawData().id

	if PlayerPrefs.GetInt("barHelp" .. slot2, 0) == 0 then
		PlayerPrefs.SetInt("barHelp" .. slot2, 1)
		triggerButton(slot0.uiHelpBtn)
	end

	setActive(slot0.uiSwitchBtn, not getProxy(PlayRoomProxy):GetMatchFlag())
end

slot0.willExit = function(slot0)
end

slot0.GetGameType = function(slot0)
	return PlayRoomConst.GAME_TYPE.CHEATER_TAVERN
end

slot0.OnStartMatch = function(slot0)
	setActive(slot0.uiSwitchBtn, false)
end

slot0.OnStopMatch = function(slot0)
	setActive(slot0.uiSwitchBtn, true)
end

slot0.closeView = function(slot0)
	slot0.contextData.onClose()
end

slot0.onBackPressed = function(slot0)
	slot0:closeView()
end

return slot0
