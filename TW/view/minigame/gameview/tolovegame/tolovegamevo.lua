local slot0_0
slot0_0 = class("ToLoveGameVo")
slot0_0.game_id = nil
slot0_0.hub_id = nil
slot0_0.total_times = nil
slot0_0.drop = nil
slot0_0.story = nil
slot0_0.frameRate = Application.targetFrameRate or 60
slot0_0.gameTime = 0
slot0_0.gameStepTime = 0
slot0_0.doTime = 0
slot0_0.gameArrowTime = 0
slot0_0.gameMoveTime = 0
slot0_0.gameBombTime = 0
slot0_0.gameBombBlastTime = 0
slot0_0.deltaTime = 0
slot0_0.score = 0
slot0_0.startSettlement = false
slot0_0.showArrowFlag = true
slot0_0.playerMoveFlag = false
slot0_0.waitingFlag = false
slot0_0.currentPlayerPosition = {
	3,
	3
}
slot0_0.previousPlayerPosition = {
	3,
	3
}
slot0_0.safeCellPosition = {
	3,
	3
}
slot0_0.arrowList = {}
slot0_0.safeList = {}
slot0_0.nowArrowIndex = 1
slot0_0.nowBombIndex = 999
slot0_0.hasDone = false
slot0_0.canMove = false
slot0_0.bombBlast = false
slot0_0.highestScore = 0
slot0_0.combo = 0
slot0_0.buffIndex = 0
slot0_0.shieldCount = 0
slot0_0.shieldGetCombo = 0
slot0_0.arrowVideoCount = 2
slot0_0.moveCount = 2

slot0_0.Init = function(slot0, slot1)
	slot0_0.game_id = slot0
	slot0_0.hub_id = slot1
	slot0_0.total_times = pg.mini_game_hub[slot0_0.hub_id].reward_need
	slot0_0.drop = pg.mini_game[slot0_0.game_id].simple_config_data.drop_ids
	slot0_0.story = pg.mini_game[slot0_0.game_id].simple_config_data.story
end

slot0_0.GetMiniGameData = function()
	return getProxy(MiniGameProxy):GetMiniGameData(slot0_0.game_id)
end

slot0_0.GetMiniGameHubData = function()
	return getProxy(MiniGameProxy):GetHubByHubId(slot0_0.hub_id)
end

slot0_0.Prepare = function()
	slot0_0.buffIndex = PlayerPrefs.GetInt("ToLoveGameBuff", 0)
	slot0_0.gameTime = ToLoveGameConst.gameTime

	if slot0_0.buffIndex == 3 or slot0_0.buffIndex == 6 or slot0_0.buffIndex == 7 then
		slot0_0.gameTime = ToLoveGameConst.gameTime + ToLoveGameConst.addTime
	end

	slot0_0.gameStepTime = 0
	slot0_0.doTime = slot0_0.GetDoTime()
	slot0_0.gameArrowTime = 0
	slot0_0.gameMoveTime = 0
	slot0_0.gameBombTime = 0
	slot0_0.gameBombBlastTime = 0
	slot0_0.score = 0
	slot0_0.startSettlement = false
	slot0_0.showArrowFlag = false
	slot0_0.playerMoveFlag = true
	slot0_0.waitingFlag = false

	slot0_0.ChangeMotion()

	slot0_0.currentPlayerPosition = {
		3,
		3
	}
	slot0_0.previousPlayerPosition = {
		3,
		3
	}
	slot0_0.safeCellPosition = {
		3,
		3
	}
	slot0_0.hasDone = false
	slot0_0.canMove = false
	slot0_0.nowArrowIndex = 1
	slot0_0.nowBombIndex = 999
	slot0_0.bombBlast = false
	slot0_0.combo = 0
	slot0_0.shieldCount = 0

	if slot0_0.buffIndex == 1 or slot0_0.buffIndex == 4 or slot0_0.buffIndex == 7 then
		slot0_0.shieldCount = 1
	end

	slot0_0.shieldGetCombo = 0
	slot0_0.arrowVideoCount = 2
	slot0_0.moveCount = 2
end

slot0_0.ChangeMotion = function()
	local slot0
	if slot0_0.showArrowFlag then
		slot0_0.gameMoveTime = slot0_0.doTime
		slot0_0.gameBombTime = 0
		slot0_0.nowBombIndex = 1
		slot0_0.safeList = slot0_0.arrowList
		slot0_0.showArrowFlag = false
		slot0_0.playerMoveFlag = true
		slot0_0.waitingFlag = false
		slot0_0.hasDone = false
	elseif slot0_0.playerMoveFlag then
		slot0_0.showArrowFlag = false
		slot0_0.playerMoveFlag = false
		slot0_0.waitingFlag = true
	elseif slot0_0.waitingFlag then
		slot0 = slot0_0.GetArrowNum()

		slot0_0.SetRandomArrawList(slot0)

		slot0_0.doTime = slot0_0.GetDoTime()
		slot0_0.gameArrowTime = slot0_0.doTime
		slot0_0.nowArrowIndex = 1
		slot0_0.arrowVideoCount = slot0
		slot0_0.moveCount = slot0
		slot0_0.showArrowFlag = true
		slot0_0.playerMoveFlag = false
		slot0_0.waitingFlag = false
		slot0_0.hasDone = false
	end
end

slot0_0.GetArrowNum = function()
	local slot0
	slot0 = 2

	for slot4, slot5 in ipairs(ToLoveGameConst.remainingTimeToArrowNumber) do
		if ToLoveGameConst.remainingTimeToArrowTime[slot4] <= slot0_0.gameTime then
			return slot5
		end
	end
end

slot0_0.GetDoTime = function()
	return ToLoveGameConst.motionTime / slot0_0.GetArrowNum()
end

slot0_0.SetRandomArrawList = function(slot0)
	local slot5
	slot0_0.arrowList = {}

	for slot4 = 1, slot0 do
		slot5 = 4 * math.random()

		if slot5 < 1 then
			table.insert(slot0_0.arrowList, ToLoveGameConst.arrowUp)
		elseif slot5 < 2 then
			table.insert(slot0_0.arrowList, ToLoveGameConst.arrowDown)
		elseif slot5 < 3 then
			table.insert(slot0_0.arrowList, ToLoveGameConst.arrowLeft)
		else
			table.insert(slot0_0.arrowList, ToLoveGameConst.arrowRight)
		end
	end
end

slot0_0.GetSafeCellPosition = function(slot0)
	local slot1
	slot1 = Clone(slot0_0.previousPlayerPosition)

	if slot0 == ToLoveGameConst.arrowUp then
		slot1[1] = slot0_0.previousPlayerPosition[1] - 1

		if slot1[1] == 0 then
			slot1[1] = 5
		end
	elseif slot0 == ToLoveGameConst.arrowDown then
		slot1[1] = slot0_0.previousPlayerPosition[1] + 1

		if slot1[1] == 6 then
			slot1[1] = 1
		end
	elseif slot0 == ToLoveGameConst.arrowLeft then
		slot1[2] = slot0_0.previousPlayerPosition[2] - 1

		if slot1[2] == 0 then
			slot1[2] = 5
		end
	elseif slot0 == ToLoveGameConst.arrowRight then
		slot1[2] = slot0_0.previousPlayerPosition[2] + 1

		if slot1[2] == 6 then
			slot1[2] = 1
		end
	end

	return slot1
end

slot0_0.GetBuffList = function(slot0)
	local slot1, slot3, slot12, slot13
	slot1 = Clone(ToLoveGameConst.buffList)
	slot1[1][1] = i18n("tolovegame_buff_name_1")
	slot1[2][1] = i18n("tolovegame_buff_name_2")
	slot1[3][1] = i18n("tolovegame_buff_name_3")
	slot1[4][1] = i18n("tolovegame_buff_name_4")
	slot1[5][1] = i18n("tolovegame_buff_name_5")
	slot1[6][1] = i18n("tolovegame_buff_name_6")
	slot1[7][1] = i18n("tolovegame_buff_name_7")

	table.insert(slot1[1], i18n("tolovegame_buff_desc_1"))
	table.insert(slot1[2], i18n("tolovegame_buff_desc_2"))
	table.insert(slot1[3], i18n("tolovegame_buff_desc_3"))
	table.insert(slot1[4], i18n("tolovegame_buff_desc_4"))
	table.insert(slot1[5], i18n("tolovegame_buff_desc_5"))
	table.insert(slot1[6], i18n("tolovegame_buff_desc_6"))
	table.insert(slot1[7], i18n("tolovegame_buff_desc_7"))

	slot3 = pg.activity_template[slot0:getConfig("act_id")].time

	if type(slot3) == "table" then
		slot4 = pg.TimeMgr.GetInstance():GetServerTime()
		slot5 = pg.TimeMgr.GetInstance():parseTimeFromConfig(slot3[2])
		slot6 = 3600
		slot7 = 86400

		for slot11 = 1, #slot1 do
			slot12 = math.floor((slot5 + (slot11 - 1) * slot7 - slot4) / slot7)
			slot13 = math.floor((slot5 + (slot11 - 1) * slot7 - slot4) % slot7 / slot6)

			if slot5 + (slot11 - 1) * slot7 - slot4 > 0 then
				if slot12 > 0 then
					table.insert(slot1[slot11], i18n("tolovegame_lock_1", slot12, slot13))
				else
					table.insert(slot1[slot11], i18n("tolovegame_lock_2", slot13))
				end
			else
				table.insert(slot1[slot11], "")
			end
		end
	else
		for slot7 = 1, #slot1 do
			table.insert(slot1[slot7], "")
		end
	end

	return slot1
end

slot0_0.GetScoreMultiplyRate = function()
	local slot0
	slot0 = 1

	for slot4, slot5 in ipairs(ToLoveGameConst.scoreMultiplyRate) do
		if ToLoveGameConst.scoreMultiplyTimes[slot4] <= slot0_0.gameTime then
			return slot5
		end
	end
end

slot0_0.ShouldShowTip = function()
	local slot0, slot1, slot2, slot3, slot6
	slot0 = getProxy(MiniGameProxy):GetHubByGameId(69)
	slot1 = slot0.count > 0
	slot2 = false
	slot3 = 0

	for slot8, slot9 in ipairs(slot0_0.GetBuffList(slot0)) do
		if slot9[3] == "" then
			slot3 = slot3 + 1
		end
	end

	if slot3 ~= PlayerPrefs.GetInt("toLoveGameBuffCount", 0) then
		slot2 = true
	end

	slot6 = false

	for slot12, slot13 in pairs(getProxy(ActivityProxy):getActivityById(ActivityConst.TOLOVE_MINIGAME_TASK_ID):getConfig("config_client").task_ids) do
		if getProxy(TaskProxy):getTaskVO(slot13):getTaskStatus() == 1 then
			slot6 = true

			break
		end
	end

	if slot1 or slot2 or slot6 then
		return true
	end

	return false
end

return slot0_0
