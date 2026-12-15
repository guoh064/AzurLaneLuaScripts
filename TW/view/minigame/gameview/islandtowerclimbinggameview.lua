local slot0_0
slot0_0 = class("IslandTowerClimbingGameView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "IslandTowerClimbingUI"
end

slot0_0.GetMGData = function(slot0)
	return getProxy(MiniGameProxy):GetMiniGameData(slot0.contextData.miniGameId):clone()
end

slot0_0.GetMGHubData = function(slot0)
	return getProxy(MiniGameProxy):GetHubByGameId(slot0.contextData.miniGameId)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	if not Physics2D.autoSimulation then
		Physics2D.autoSimulation = true
		slot0_1.isChangeAutoSimulation = true
	end

	slot0_1:Start()

	slot0_1.backBtn = findTF(slot0_1._tf, "overview/back")

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)
	onButton(slot0_1, findTF(slot0_1._tf, "overview/item"), function ()
		slot0_1:emit(BaseMiniGameMediator.OPEN_SUB_LAYER, {
			mediator = IslandGameLimitMediator,
			viewComponent = IslandGameLimitLayer,
			data = {
				type = IslandGameLimitLayer.limit_type_jiujiu
			}
		})
	end, SFX_CANCEL)

	slot1 = ActivityConst.ISLAND_GAME_ID
	slot0_1.itemConfig = Item.getConfigData(pg.activity_template[slot1].config_client.item_id)

	LoadImageSpriteAsync(slot0_1.itemConfig.icon, "", findTF(slot0_1._tf, "overview/item/img"), true)

	slot0_1.hub_id = pg.activity_template[slot1].config_id
	slot0_1.itemNums = getProxy(MiniGameProxy):GetHubByHubId(slot0_1.hub_id).count or 0

	setText(findTF(slot0_1._tf, "overview/item/num"), slot0_1.itemNums)
end

slot0_0.Start = function(slot0_1)
	slot0_1.controller = TowerClimbingController.New()

	slot0_1.controller.view:SetUI(slot0_1._go)
	slot0_1.controller:SetCallBack(function (slot0, slot1, slot2, slot3)
		local slot4
		slot4 = slot0_1:GetMGData():GetRuntimeData("elements")
		slot4 = slot4 or {}

		for slot8 = 1, slot3 do
			if slot8 > #slot4 then
				table.insert(slot4, 0)
			end
		end

		if slot4[slot3] <= slot0 then
			slot4[slot3] = slot0

			slot0_1:StoreDataToServer(slot4)
			slot0_1:updateHighScore()
		end

		if slot0_1:getGameTimes() and slot0_1:getGameTimes() > 0 then
			slot0_1.sendSuccessFlag = true

			slot0_1:SendSuccess(0)
		end
	end, function (slot0, slot1)
	end)
	slot0_1.controller:SetUp(slot0_1:PackData())
end

slot0_0.updateHighScore = function(slot0)
	slot1 = slot0:GetMGData():GetRuntimeData("elements") or {}

	if slot0.controller then
		-- Nothing
	end

	slot0.controller:updateHighScore(slot1)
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
		0,
		0,
		0
	}
end

slot0_0.GetAwardScores = function()
	return _.map(pg.mini_game[MiniGameDataCreator.TowerClimbingGameID].simple_config_data, function (slot0)
		return slot0[1]
	end)
end

slot0_0.PackData = function(slot0)
	local slot4, slot5, slot6, slot7
	slot4, slot5, slot6 = slot0_0.GetTowerClimbingPageAndScore(slot0:GetMGData():GetRuntimeData("elements"))

	print(slot4, "-", slot5)

	slot7 = slot0_0.GetAwardScores()

	return {
		npcName = "TowerClimbingManjuu",
		life = 3,
		shipId = 107031,
		screenWidth = slot0._tf.rect.width,
		screenHeight = slot0._tf.rect.height,
		higestscore = slot4,
		pageIndex = slot5,
		mapScores = slot6,
		awards = slot7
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

	if slot0.isChangeAutoSimulation then
		Physics2D.autoSimulation = false
		slot0.isChangeAutoSimulation = nil
	end
end

return slot0_0
