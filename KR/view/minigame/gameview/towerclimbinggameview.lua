local slot0_0
slot0_0 = class("TowerClimbingGameView", import("..BaseMiniGameView"))

slot0_0.getUIName = function(slot0)
	return "TowerClimbingUI"
end

slot0_0.GetMGData = function(slot0)
	return getProxy(MiniGameProxy):GetMiniGameData(slot0.contextData.miniGameId):clone()
end

slot0_0.GetMGHubData = function(slot0)
	return getProxy(MiniGameProxy):GetHubByGameId(slot0.contextData.miniGameId)
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("overview/back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("overview/collection"), function ()
		slot0_1:emit(TowerClimbingMediator.ON_COLLECTION)
	end, SFX_PANEL)

	if LOCK_TOWERCLIMBING_AWARD then
		setActive(slot0_1._tf:Find("overview/collection"), false)
	end
end

slot0_0.UpdateTip = function(slot0)
	local slot5, slot2_1
	slot2_1 = TowerClimbingCollectionLayer.New()

	slot2_1:SetData(slot0:GetMGData())

	slot5 = slot0._tf

	setActive(slot5:Find("overview/collection/tip"), _.any({
		1,
		2,
		3
	}, function (slot0)
		return slot2_1:GetAwardState(slot0) == 1
	end))
end

slot0_0.Start = function(slot0_1)
	slot0_1.controller = TowerClimbingController.New()

	slot0_1.controller.view:SetUI(slot0_1._go)
	slot0_1.controller:SetCallBack(function (slot0, slot1, slot2)
		slot0_1:emit(TowerClimbingMediator.ON_FINISH, slot0, slot2, slot1)
	end, function (slot0, slot1)
		print("record map score:", slot0, slot1)
		slot0_1:emit(TowerClimbingMediator.ON_RECORD_MAP_SCORE, slot0, slot1)
	end)
	slot0_1.controller:SetUp(slot0_1:PackData())
	slot0_1:UpdateTip()
end

slot0_0.OnSendMiniGameOPDone = function(slot0, slot1)
	if slot1.hubid == 9 and slot1.cmd == MiniGameOPCommand.CMD_SPECIAL_GAME and slot1.argList[1] == MiniGameDataCreator.TowerClimbingGameID and slot1.argList[2] == 1 then
		slot0:Start()
	elseif slot1.hubid == 9 and slot1.cmd == MiniGameOPCommand.CMD_COMPLETE or slot1.hubid == 9 and slot1.cmd == MiniGameOPCommand.CMD_SPECIAL_GAME and (slot1.argList[2] == 3 or slot1.argList[2] == 4) then
		slot0.controller:NetUpdateData(slot0:PackData())
		slot0:UpdateTip()
	end
end

slot0_0.GetTowerClimbingPageAndScore = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot11, slot12
	slot1 = slot0[1]
	slot1 = slot1 or {}
	slot2 = 3

	for slot6 = #slot1 + 1, slot2 do
		table.insert(slot1, {
			value = 0,
			value2 = 0,
			key = slot6
		})
	end

	table.sort(slot1, function (slot0, slot1)
		return slot0.key < slot1.key
	end)

	slot3 = slot0_0.GetAwardScores()
	slot4 = 0
	slot5 = 1

	for slot9, slot10 in ipairs(slot1) do
		slot11 = slot3[slot10.key]
		slot12 = slot11[#slot11]

		if slot10.value2 < slot12 or slot9 == #slot1 and slot12 <= slot10.value2 then
			slot4 = slot10.value2
			slot5 = slot10.key

			break
		end
	end

	slot6 = {}
	slot7 = slot0[2]
	slot7 = slot7 or {}
	slot8 = 3

	for slot12 = #slot7 + 1, slot8 do
		table.insert(slot7, {
			value = 0,
			key = slot12
		})
	end

	table.sort(slot7, function (slot0, slot1)
		return slot0.key < slot1.key
	end)

	for slot12, slot13 in ipairs(slot7) do
		slot6[slot13.key] = slot13.value
	end

	return slot4, slot5, slot6
end

slot0_0.GetAwardScores = function()
	return _.map(pg.mini_game[MiniGameDataCreator.TowerClimbingGameID].simple_config_data, function (slot0)
		return slot0[1]
	end)
end

slot0_0.PackData = function(slot0)
	local slot4, slot5, slot6, slot7
	slot4, slot5, slot6 = slot0_0.GetTowerClimbingPageAndScore(slot0:GetMGData():GetRuntimeData("kvpElements"))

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
	if slot0.controller:onBackPressed() then
		return
	end

	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	slot0.controller:Dispose()
end

return slot0_0
