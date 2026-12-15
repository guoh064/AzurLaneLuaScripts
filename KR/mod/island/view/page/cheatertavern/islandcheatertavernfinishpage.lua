local slot0_0
slot0_0 = class("IslandCheaterTavernFinishPage", import("...base.IslandBasePage"))

slot0_0.getUIName = function(slot0)
	return "IslandCheaterTavernFinishUI"
end

slot0_0.NeedCache = function(slot0)
	return false
end

slot0_0.OnLoaded = function(slot0_1)
	onButton(slot0_1, slot0_1.uiquitBtn, function ()
		slot0_1:Hide()
		slot0_1:emit(CheaterTavernEvent.FINSH_PAGE_QUIT)
	end)
	onButton(slot0_1, slot0_1.conninueBtn, function ()
		slot0_1:Hide()
	end)
	setText(slot0_1.quitText, i18n("bar_ui_end1"))
	setText(slot0_1.continueText, i18n("bar_ui_end2"))
	setText(slot0_1.uiPtNameText, i18n("bar_ui_game3"))
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_CHEATER_REAL_END_NOTIFY, slot0.OnGameEndNotify)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_CHEATER_REAL_END_NOTIFY, slot0.OnGameEndNotify)
end

slot0_0.OnInit = function(slot0)
	slot0.animation = slot0.uirightAdapt:GetComponent(typeof(Animation))
end

slot0_0.OnGameEndNotify = function(slot0, slot1)
	if slot1.win_user == slot0:GetIsland():GetCheaterTavernAgency():GetMainPlayer().id then
		return
	end

	slot0:RefreshUI(IslandCheaterTavernConst.SettlementType.ByFinal)
end

slot0_0.RefreshUI = function(slot0, slot1)
	local slot2, slot3, slot4
	IslandCheaterTavernRecordTools.RecordResult(slot1 == IslandCheaterTavernConst.SettlementType.ByScore and IslandCheaterTavernRecordTools.LOST or IslandCheaterTavernRecordTools.WIN)

	slot0.cheaterTavernAgency = slot0:GetIsland():GetCheaterTavernAgency()
	slot2 = slot0.cheaterTavernAgency:GetMainPlayer()
	slot3 = slot2:GetRank()
	slot4 = slot2:GetAddScore()

	setActive(slot0.uiSus, slot3 == 1)
	setActive(slot0.uiFail, slot3 ~= 1)
	setText(slot0.uiWinNameText, slot2:GetName())
	setActive(slot0.conninueBtn, slot3 ~= 1)
	GetImageSpriteFromAtlasAsync("Island/IslandCheaterTavernIcon/" .. PlayRoomTools.GetPtScoreIcon(PlayRoomTools.GetGameTypeID()), "", slot0.uiPtIcon)
	setText(slot0.uiPtText, PlayRoomTools.GetPtScrore(PlayRoomTools.GetGameTypeID()))
	setActive(slot0.uiScore, getProxy(PlayRoomProxy):GetRoomData().roomType == PlayRoomConst.PLAY_ROOM_TYPE.MATCH)
	setText(slot0.uiPtAddText, (slot4 >= 0 and "+" or "") .. slot4)

	if slot3 == 1 then
		slot0.animation:Play("Anim_IslandCheaterTavernFinishUI_win")
	else
		slot0.animation:Play("Anim_IslandCheaterTavernFinishUI_los")
	end

	if slot1 == IslandCheaterTavernConst.SettlementType.ByFinal then
		setActive(slot0.conninueBtn, false)
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:RefreshUI(slot1)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
end

slot0_0.OnHide = function(slot0)
end

return slot0_0
