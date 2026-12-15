local slot1, slot0_0
slot0_0 = class("GameRoomPileGameView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "GameRoomPileGameUI"
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("overview/back")
end

slot1 = 7

slot0_0.didEnter = function(slot0_1)
	local slot1, slot2
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)

	slot0_1.controller = PileGameController.New()
	slot1 = slot0_1.controller.view

	slot1:SetUI(slot0_1._go)

	slot2 = slot0_1.controller

	slot2:SetUp(slot0_1:PackData(), function (slot0, slot1)
		local slot2
		slot2 = slot0_1:GetMGHubData()

		slot0_1:SendSuccess(slot0)
	end)

	slot2 = slot0_1.controller

	slot2:setGameStartCallback(function (slot0)
		slot0_1:openCoinLayer(slot0)
	end)
end

slot0_0.PackData = function(slot0)
	slot1 = getProxy(GameRoomProxy):getRoomScore(slot0:getGameRoomData().id)

	if slot0:getGameRoomData() then
		slot0.gameHelpTip = slot0:getGameRoomData().game_help
	end

	return {
		highestScore = slot1,
		screen = Vector2(slot0._tf.rect.width, slot0._tf.rect.height),
		tip = slot0.gameHelpTip
	}
end

slot0_0.OnGetAwardDone = function(slot0, slot1)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.controller:onBackPressed() then
		return
	end

	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	slot0.controller:Dispose()
end

return slot0_0
