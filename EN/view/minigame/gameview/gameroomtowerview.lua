local slot0_0
slot0_0 = class("GameRoomTowerView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "GameRoomTowerUI"
end

slot0_0.GetMGData = function(slot0)
	return getProxy(MiniGameProxy):GetMiniGameData(slot0.contextData.miniGameId):clone()
end

slot0_0.GetMGHubData = function(slot0)
	return getProxy(MiniGameProxy):GetHubByGameId(slot0.contextData.miniGameId)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:Start()

	slot0_1.backBtn = findTF(slot0_1._tf, "overview/back")

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
end

slot0_0.Start = function(slot0_1)
	slot0_1.controller = TowerClimbingController.New()

	slot0_1.controller:setGameStateCallback(function ()
		slot0_1:openCoinLayer(false)
	end, function ()
		slot0_1:openCoinLayer(true)
	end)
	slot0_1.controller:setRoomTip(slot0_1:getGameRoomData().game_help)
	slot0_1.controller.view:SetUI(slot0_1._go)
	slot0_1.controller:SetCallBack(function (slot0, slot1, slot2, slot3)
		slot0_1.sendSuccessFlag = true

		slot0_1:SendSuccess(slot0)
	end, function (slot0, slot1)
	end)
	slot0_1.controller:SetUp(slot0_1:PackData())
end

slot0_0.updateHighScore = function(slot0)
	local slot2
	slot1 = getProxy(GameRoomProxy):getRoomScore(slot0:getGameRoomData().id)
	slot2 = {
		slot1,
		slot1,
		slot1
	}
	slot2 = slot2 or {}

	if slot0.controller then
		slot0.controller:updateHighScore(slot2)
	end
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
	slot0.itemNums = getProxy(MiniGameProxy):GetHubByHubId(slot0.hub_id).count or 0

	setText(findTF(slot0._tf, "overview/item/num"), slot0.itemNums)
	slot0:updateHighScore()
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.GetTowerClimbingPageAndScore = function(slot0)
	return 0, 1, {
		slot0,
		slot0,
		slot0
	}
end

slot0_0.GetAwardScores = function()
	return _.map(pg.mini_game[MiniGameDataCreator.TowerClimbingGameID].simple_config_data, function (slot0)
		return slot0[1]
	end)
end

slot0_0.PackData = function(slot0)
	local slot3, slot4, slot5, slot6
	slot3, slot4, slot5 = slot0_0.GetTowerClimbingPageAndScore(getProxy(GameRoomProxy):getRoomScore(slot0:getGameRoomData().id))

	print(slot3, "-", slot4)

	slot6 = slot0_0.GetAwardScores()

	return {
		npcName = "TowerClimbingManjuu",
		life = 3,
		shipId = 107031,
		screenWidth = slot0._tf.rect.width,
		screenHeight = slot0._tf.rect.height,
		higestscore = slot3,
		pageIndex = slot4,
		mapScores = slot5,
		awards = slot6
	}
end

slot0_0.onBackPressed = function(slot0)
	if slot0.controller and slot0.controller:onBackPressed() then
		return
	end

	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	if slot0.controller then
		slot0.controller:Dispose()
	end
end

return slot0_0
