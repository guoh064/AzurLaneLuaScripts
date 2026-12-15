local slot0_0
slot0_0 = class("LaunchBallGameVo")
slot0_0.game_id = nil
slot0_0.hub_id = nil
slot0_0.total_times = nil
slot0_0.drop = nil
slot0_0.game_bgm = "cw-story"
slot0_0.game_time = 60000
slot0_0.rule_tip = "launchball_minigame_help"
slot0_0.frameRate = Application.targetFrameRate or 60
slot0_0.ui_atlas = "ui/minigameui/launchballgameui_atlas"
slot0_0.game_ui = "LaunchBallGameUI"
slot0_0.game_room_ui = "GameRoomLaunchUI"
slot0_0.SFX_COUNT_DOWN = "event:/ui/ddldaoshu2"
slot0_0.launchball_minigame_select = "launchball_minigame_select"
slot0_0.launchball_minigame_un_select = "launchball_minigame_un_select"
slot0_0.SFX_PRESS_SKILL = "ui-maoudamashii"
slot0_0.SFX_FIRE = "ui-mini_throw"
slot0_0.SFX_ENEMY_REMOVE = "ui-mini_pigu"
slot0_0.enemyToEndRate = nil
slot0_0.gameTime = 0
slot0_0.gameStepTime = 0
slot0_0.deltaTime = 0

slot0_0.Init = function(slot0, slot1)
	slot0_0.game_id = slot0
	slot0_0.hub_id = slot1
	slot0_0.total_times = pg.mini_game_hub[slot0_0.hub_id]
	slot0_0.drop = pg.mini_game[slot0_0.game_id].simple_config_data.drop_ids
	slot0_0.total_times = pg.mini_game_hub[slot0_0.hub_id].reward_need
end

slot0_0.initRoundData = function(slot0, slot1)
	for slot6, slot7 in pairs(LaunchBallGameConst.game_round) do
		if slot7.type == slot0 and slot7.type_index == slot1 then
			slot0_0.gameRoundData = slot7

			if slot7.player_id then
				slot0_0.SetPlayer(slot7.player_id)
			end
		end
	end
end

slot0_0.SetPlayer = function(slot0)
	slot0_0.selectPlayer = slot0
end

slot0_0.GetGameTimes = function()
	return slot0_0.GetMiniGameHubData().count
end

slot0_0.GetGameUseTimes = function()
	return slot0_0.GetMiniGameHubData().usedtime or 0
end

slot0_0.GetGameRound = function()
	local slot0, slot1
	slot0 = slot0_0.GetGameUseTimes()
	slot1 = slot0_0.GetGameTimes()

	if slot1 and slot1 > 0 then
		return slot0 + 1
	else
		return slot0
	end
end

slot0_0.GetMiniGameData = function()
	return getProxy(MiniGameProxy):GetMiniGameData(slot0_0.game_id)
end

slot0_0.GetMiniGameHubData = function()
	return getProxy(MiniGameProxy):GetHubByHubId(slot0_0.hub_id)
end

slot0_0.scoreNum = 0
slot0_0.joyStickData = nil
slot0_0.amulet = nil
slot0_0.gameRoundData = nil
slot0_0.selectPlayer = nil
slot0_0.pressSkill = nil
slot0_0.buffs = nil
slot0_0.base_score = 10
slot0_0.series_score = 10
slot0_0.enemyColors = {}
slot0_0.enemyStopTime = nil

slot0_0.Prepare = function()
	slot0_0.gameTime = slot0_0.game_time
	slot0_0.gameStepTime = 0
	slot0_0.scoreNum = 0
	slot0_0.enemyStopTime = nil
	slot0_0.gameResultData = {
		mix_count = 0,
		series_count = 0,
		use_pass_skill = 0,
		pass_skill_count = 0,
		double_pass_skill_time = 0,
		many_count = 0,
		round = 0,
		player = 0,
		double_skill_time = 0,
		skill_count = 0,
		use_skill = 0,
		split_count = 0,
		over_count = 0
	}
end

slot0_0.result_split_count = "split_count"
slot0_0.result_round = "round"
slot0_0.result_player = "player"
slot0_0.result_series_count = "series_count"
slot0_0.result_over_count = "over_count"
slot0_0.result_many_count = "many_count"
slot0_0.result_mix_count = "mix_count"
slot0_0.result_use_skill = "use_skill"
slot0_0.result_use_pass_skill = "use_pass_skill"
slot0_0.result_skill_count = "skill_count"
slot0_0.result_pass_skill_count = "pass_skill_count"
slot0_0.reuslt_double_skill_time = "double_skill_time"
slot0_0.reuslt_double_pass_skill_time = "double_pass_skill_time"

slot0_0.UpdateGameResultData = function(slot0, slot1)
	print(slot0 .. "  update count  = " .. slot1)

	if slot0 == slot0_0.reuslt_double_skill_time then
		slot1 = math.floor(slot1)

		if slot0_0.gameResultData[slot0] ~= 0 then
			if slot1 < slot0_0.gameResultData[slot0] then
				slot0_0.gameResultData[slot0] = slot1
			end
		else
			slot0_0.gameResultData[slot0] = slot1
		end
	elseif slot0 == slot0_0.result_skill_count then
		if slot0_0.gameResultData[slot0] and slot0_0.gameResultData[slot0] < slot1 then
			slot0_0.gameResultData[slot0] = slot1
		end
	else
		slot0_0.gameResultData[slot0] = slot1
	end
end

slot0_0.AddGameResultData = function(slot0, slot1)
	slot0_0.gameResultData[slot0] = slot0_0.gameResultData[slot0] + slot1
end

slot0_0.GetBuff = function(slot0)
	if slot0_0.buffs and #slot0_0.buffs > 0 then
		for slot4, slot5 in ipairs(slot0_0.buffs) do
			if slot5.data.type == slot0 then
				return slot5
			end
		end
	end

	return nil
end

slot0_0.GetScore = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = 0
	slot4 = slot0 * slot0_0.base_score

	if slot3 and slot3 > 0 then
		slot4 = slot4 + slot3 * slot0_0.base_score
	end

	if slot2 then
		slot4 = slot4 + slot0_0.base_score
	end

	if slot0 > 3 then
		slot4 = slot4 + (slot0 - 3) * 10
	end

	if slot1 > 1 then
		slot4 = slot4 + (slot1 - 1) * slot0_0.series_score
	end

	return slot4
end

slot0_0.Sign = function(slot0, slot1, slot2)
	return (slot0.x - slot2.x) * (slot1.y - slot2.y) - (slot1.x - slot2.x) * (slot0.y - slot2.y)
end

slot0_0.PointInRect = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot10
	slot5, slot6, slot7, slot8, slot9, slot10 = nil
	slot5 = slot0_0.Sign(slot0, slot1, slot2)
	slot6 = slot0_0.Sign(slot0, slot2, slot3)
	slot7 = slot0_0.Sign(slot0, slot3, slot4)
	slot8 = slot0_0.Sign(slot0, slot4, slot1)

	return not (slot5 < 0 or slot6 < 0 or slot7 < 0 or slot8 < 0) or not (slot5 > 0 or slot6 > 0 or slot7 > 0 or slot8 > 0)
end

return slot0_0
