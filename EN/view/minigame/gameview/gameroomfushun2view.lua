local slot0_0
slot0_0 = class("GameRoomFushun2View", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "GameRoomFushun2UI"
end

slot0_0.getBGM = function(slot0)
	return FushunAdventureGameConst.BGM_NAME
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.game = FushunAdventureGame.New(slot0_1._go, slot0_1:GetMGHubData(), slot0_1:GetMGData())

	slot0_1.game:SetGameStateCallback(function ()
		slot0_1:openCoinLayer(false)
	end, function ()
		slot0_1:openCoinLayer(true)
	end)
	slot0_1.game:SetOnShowResult(function (slot0)
		local slot1
		slot1 = slot0_1:GetMGHubData()

		slot0_1:SendSuccess(slot0)
	end)
	slot0_1.game:SetOnLevelUpdate(function ()
		slot0_1:CheckAaward()
	end)
	slot0_1.game:setRoomTip(slot0_1:getGameRoomData().game_help)
	slot0_1.game:setRoomId(slot0_1:getGameRoomData().id)
	onButton(slot0_1, findTF(slot0_1._go, "back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	slot0_1:CheckAaward()
end

slot0_0.CheckAaward = function(slot0)
end

slot0_0.willExit = function(slot0)
	if slot0.game then
		slot0.game:Dispose()

		slot0.game = nil
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0)
	if slot0.game then
		slot0.game:RefreshLevels()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.game and slot0.game:IsStarting() then
		slot0.game:ShowPauseMsgbox()
	end
end

return slot0_0
