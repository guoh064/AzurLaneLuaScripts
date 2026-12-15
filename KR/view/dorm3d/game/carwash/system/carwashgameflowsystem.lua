local slot0_0
slot0_0 = class("CarWashGameFlowSystem", import("view.dorm3d.Game.CarWash.CarWashBaseSystem"))
slot0_0.START_GAME = "CarWashGameFlowSystem.START_GAME"
slot0_0.GAME_RESET = "CarWashGameFlowSystem.GAME_RESET"
slot0_0.REQUEST_RESTART_GAME = "CarWashGameFlowSystem.REQUEST_RESTART_GAME"
slot0_0.MODIFY_GAME_STATUS = "CarWashGameFlowSystem.MODIFY_GAME_STATUS"
slot0_0.UPDATE_GAME_STATE = "CarWashGameFlowSystem.UPDATE_GAME_STATE"
slot0_0.UPDATE_IS_SHOOTING = "CarWashGameFlowSystem.UPDATE_IS_SHOOTING"
slot0_0.UPDATE_CURRENT_GUN_TYPE = "CarWashGameFlowSystem.UPDATE_CURRENT_GUN_TYPE"
slot0_0.UPDATE_HEART_BEAT_VALUE = "CarWashGameFlowSystem.UPDATE_HEART_BEAT_VALUE"
slot0_0.UPDATE_LADY_POS = "CarWashGameFlowSystem.UPDATE_LADY_POS"
slot0_0.UPDATE_STAINS_COUNT_MAX = "CarWashGameFlowSystem.UPDATE_STAINS_COUNT_MAX"
slot0_0.UPDATE_STAINS_COUNT = "CarWashGameFlowSystem.UPDATE_STAINS_COUNT"
slot0_0.UPDATE_COUNTDOWN = "CarWashGameFlowSystem.UPDATE_COUNTDOWN"
slot0_0.SWITCH_SHOOTING = "CarWashGameFlowSystem.SWITCH_SHOOTING"
slot0_0.SWITCH_GUN_TYPE = "CarWashGameFlowSystem.SWITCH_GUN_TYPE"
slot0_0.SWITCH_LADY_POS = "CarWashGameFlowSystem.SWITCH_LADY_POS"
slot0_0.SWITCH_STATE = "CarWashGameFlowSystem.SWITCH_STATE"
slot0_0.SET_STAINS_COUNT_MAX = "CarWashGameFlowSystem.SET_STAINS_COUNT_MAX"
slot0_0.SET_STAINS_COUNT = "CarWashGameFlowSystem.SET_STAINS_COUNT"
slot0_0.DECREASE_STAINS_COUNT = "CarWashGameFlowSystem.DECREASE_STAINS_COUNT"
slot0_0.MODIFY_HEART_BEAT_VALUE = "CarWashGameFlowSystem.MODIFY_HEART_BEAT_VALUE"
slot0_0.PLAY_PHASE2_REACTION = "CarWashGameFlowSystem.PLAY_PHASE2_REACTION"
slot0_0.TRIGGER_HIDDEN_REACTION = "CarWashGameFlowSystem.TRIGGER_HIDDEN_REACTION"
slot0_0.UPDATE_PHASE2_REACTION_PROGRESS = "CarWashGameFlowSystem.UPDATE_PHASE2_REACTION_PROGRESS"

slot0_0.OnInit = function(slot0)
	slot0.contextData = slot0:GetContextData()
	slot0.phase2ClickedTips = {}
	slot0.isPhaseTransitioning = false
	slot0.remainingTime = 0
	slot0.lastCountdownSeconds = nil
	slot0.isEnding = false
	slot0.isRestarting = false
	slot0.isTimelineSequencePlaying = false
	slot0.isTransitionPlaying = false

	slot0:InitGameStatus()
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.START_GAME, function (slot0, slot1)
		slot0_1:StartGame(slot1)
	end)
	slot0_1:Bind(slot0_0.REQUEST_RESTART_GAME, function (slot0)
		slot0_1:RestartGame()
	end)
	slot0_1:Bind(slot0_0.MODIFY_GAME_STATUS, function (slot0, slot1, slot2)
		slot0_1:UpdateGameStatus(slot1, slot2)
	end)
	slot0_1:Bind(slot0_0.SWITCH_SHOOTING, function (slot0)
		slot0_1:SetShooting(not slot0_1.contextData.gameStatus.isShooting)
	end)
	slot0_1:Bind(slot0_0.SWITCH_GUN_TYPE, function (slot0, slot1)
		slot0_1:SetCurrentGunType(slot1)
	end)
	slot0_1:Bind(slot0_0.SWITCH_LADY_POS, function (slot0, slot1)
		slot0_1:SetLadyPos(pg.dorm3d_carwash_pos[slot1])
	end)
	slot0_1:Bind(slot0_0.SWITCH_STATE, function (slot0, slot1)
		slot0_1:SetGameState(slot1)
	end)
	slot0_1:Bind(slot0_0.SET_STAINS_COUNT_MAX, function (slot0, slot1)
		slot0_1:SetStainsCountMax(slot1)
	end)
	slot0_1:Bind(slot0_0.SET_STAINS_COUNT, function (slot0, slot1)
		slot0_1:SetStainsCount(slot1)
	end)
	slot0_1:Bind(slot0_0.DECREASE_STAINS_COUNT, function (slot0, slot1)
		slot0_1:DecreaseStainsCount(slot1)
	end)
	slot0_1:Bind(slot0_0.MODIFY_HEART_BEAT_VALUE, function (slot0, slot1)
		slot0_1:ModifyHeartBeatValue(slot1)
	end)
	slot0_1:Bind(slot0_0.PLAY_PHASE2_REACTION, function (slot0, slot1)
		slot0_1:PlayPhase2Reaction(slot1)
	end)
	slot0_1:Bind(slot0_0.TRIGGER_HIDDEN_REACTION, function (slot0, slot1)
		slot0_1:TriggerHiddenReaction(slot1)
	end)
	slot0_1:Bind(CarWashTimelineSystem.TIMELINE_SEQUENCE_BEGIN, function (slot0, slot1)
		slot0_1.isTimelineSequencePlaying = true
	end)
	slot0_1:Bind(CarWashTimelineSystem.TIMELINE_SEQUENCE_END, function (slot0, slot1)
		slot0_1.isTimelineSequencePlaying = false
	end)
	slot0_1:Bind(CarWashTimelineSystem.TRANSITION_BEGIN, function (slot0, slot1)
		slot0_1.isTransitionPlaying = true
	end)
	slot0_1:Bind(CarWashTimelineSystem.TRANSITION_END, function (slot0, slot1)
		slot0_1.isTransitionPlaying = false
	end)
end

slot0_0.OnDispose = function(slot0)
	slot0.contextData = nil
	slot0.phase1LadyPosCache = nil
	slot0.phase2ClickedTips = nil
	slot0.isPhaseTransitioning = nil
	slot0.remainingTime = nil
	slot0.lastCountdownSeconds = nil
	slot0.isEnding = nil
	slot0.isRestarting = nil
	slot0.isTimelineSequencePlaying = nil
	slot0.isTransitionPlaying = nil
end

slot0_0.InitGameStatus = function(slot0)
	slot0.contextData.gameConfig = pg.dorm3d_carwash[slot0.contextData.groupId]
	slot0.contextData.gameStatus = {
		stainsCount = 0,
		stainsCountMax = 0,
		isShooting = false,
		heartBeatValue = 0,
		currentState = CarWashConst.GAME_STATE.NONE
	}
end

slot0_0.StartGame = function(slot0_1, slot1_1)
	slot0_1:ResetRuntimeState()
	slot0_1:Emit(slot0_0.GAME_RESET)
	seriesAsync({
		function (slot0)
			slot0_1:SetCurrentGunType(CarWashConst.GUN_TYPE.WASHER)
			slot0_1:SetShooting(false)
			slot0_1:SetLadyPos(pg.dorm3d_carwash_pos[slot0_1.contextData.gameConfig.pos[1]])
			slot0_1:Emit(CarWashDecalSystem.GENERATE_DECALS)
			slot0()
		end,
		function (slot0)
			if PlayerPrefs.GetInt("CarWashGuideShown", 0) == 0 then
				PlayerPrefs.SetInt("CarWashGuideShown", 1)
				slot0_1:Emit(CarWashMainPage.SHOW_HELP_BOX, slot0)
			else
				slot0()
			end
		end,
		function (slot0)
			slot0_1:SetGameState(CarWashConst.GAME_STATE.PHASE_1)
			slot0()
		end
	}, function ()
		existCall(slot1_1)
	end)
end

slot0_0.ResetRuntimeState = function(slot0)
	slot0.phase1LadyPosCache = nil
	slot0.phase2ClickedTips = {}
	slot0.isPhaseTransitioning = false
	slot0.isEnding = false
	slot0.isTimelineSequencePlaying = false
	slot0.isTransitionPlaying = false
	slot0.remainingTime = CarWashConst.GAME_DURATION
	slot0.lastCountdownSeconds = nil

	slot0:EmitCountdown()
end

slot0_0.OnUpdate = function(slot0, slot1)
	slot0:UpdateCountdown(slot1)
end

slot0_0.IsCountdownRunning = function(slot0)
	if slot0.isEnding then
		return false
	end

	if slot0.isPhaseTransitioning then
		return false
	end

	if slot0.isTimelineSequencePlaying then
		return false
	end

	if slot0.isTransitionPlaying then
		return false
	end

	return slot0.contextData.gameStatus.currentState == CarWashConst.GAME_STATE.PHASE_1
end

slot0_0.UpdateCountdown = function(slot0, slot1)
	if not slot0:IsCountdownRunning() then
		return
	end

	slot0.remainingTime = math.max(slot0.remainingTime - slot1, 0)

	slot0:EmitCountdown()

	if slot0.remainingTime <= 0 then
		slot0:FinishGame()
	end
end

slot0_0.EmitCountdown = function(slot0)
	local slot1
	slot1 = math.max(math.ceil(slot0.remainingTime or 0), 0)

	if slot0.lastCountdownSeconds == slot1 then
		return
	end

	slot0.lastCountdownSeconds = slot1

	slot0:Emit(slot0_0.UPDATE_COUNTDOWN, {
		remainingSeconds = slot1
	})
end

slot0_0.GetGameStatusEventName = function(slot0, slot1)
	return switch(slot1, {
		currentState = function ()
			return slot0_0.UPDATE_GAME_STATE
		end,
		isShooting = function ()
			return slot0_0.UPDATE_IS_SHOOTING
		end,
		currentGunType = function ()
			return slot0_0.UPDATE_CURRENT_GUN_TYPE
		end,
		heartBeatValue = function ()
			return slot0_0.UPDATE_HEART_BEAT_VALUE
		end,
		ladyPos = function ()
			return slot0_0.UPDATE_LADY_POS
		end,
		stainsCountMax = function ()
			return slot0_0.UPDATE_STAINS_COUNT_MAX
		end,
		stainsCount = function ()
			return slot0_0.UPDATE_STAINS_COUNT
		end
	})
end

slot0_0.UpdateGameStatus = function(slot0, slot1, slot2)
	slot3 = slot0:GetGameStatusEventName(slot1)

	assert(slot3, "CarWash gameStatus key not found: " .. tostring(slot1))

	slot0.contextData.gameStatus[slot1] = slot2

	slot0:Emit(slot3, {
		key = slot1,
		oldValue = slot0.contextData.gameStatus[slot1],
		newValue = slot2
	})
end

slot0_0.SetGameState = function(slot0, slot1)
	slot2 = slot0.contextData.gameStatus.currentState

	if slot1 == CarWashConst.GAME_STATE.PHASE_2 and slot2 ~= CarWashConst.GAME_STATE.PHASE_2 then
		slot0.phase1LadyPosCache = slot0.contextData.gameStatus.ladyPos

		slot0:ResetPhase2Progress()
		slot0:SetLadyPos(pg.dorm3d_carwash_pos[slot0.contextData.gameConfig.pos_phase2])
	elseif slot1 == CarWashConst.GAME_STATE.PHASE_1 and slot0.phase1LadyPosCache then
		slot0:SetLadyPos(slot0.phase1LadyPosCache)

		slot0.phase1LadyPosCache = nil

		slot0:ResetPhase2Progress()
	elseif slot1 == CarWashConst.GAME_STATE.END then
		slot0:SetShooting(false)
	end

	slot0:UpdateGameStatus("currentState", slot1)
end

slot0_0.SetShooting = function(slot0, slot1)
	slot0:UpdateGameStatus("isShooting", slot1)
end

slot0_0.SetCurrentGunType = function(slot0, slot1)
	slot0:UpdateGameStatus("currentGunType", slot1)
end

slot0_0.ModifyHeartBeatValue = function(slot0, slot1)
	slot0:SetHeartBeatValue(math.max(math.min(slot0.contextData.gameStatus.heartBeatValue + slot1, 100), 0))
end

slot0_0.SetHeartBeatValue = function(slot0, slot1)
	slot0:UpdateGameStatus("heartBeatValue", slot1)
	slot0:TryEnterPhase2ByHeartBeat(slot1)
end

slot0_0.TryEnterPhase2ByHeartBeat = function(slot0, slot1)
	local slot2
	slot2 = pg.dorm3d_carwash_pos[slot0.contextData.gameConfig.pos_phase2]

	if not slot2 then
		return
	end

	if slot1 < slot2.mood_value then
		return
	end

	if slot0.contextData.gameStatus.currentState == CarWashConst.GAME_STATE.PHASE_2 then
		return
	end

	if slot0.isPhaseTransitioning then
		return
	end

	slot0:EnterPhase2WithTransition()
end

slot0_0.EnterPhase2WithTransition = function(slot0_1)
	slot0_1.isPhaseTransitioning = true

	slot0_1:Emit(CarWashTimelineSystem.PLAY_TRANSITION, {
		waitHold = true,
		type = CarWashTimelineSystem.TRANSITION.WHITE,
		onHold = function (slot0, slot1)
			slot0_1:SetGameState(CarWashConst.GAME_STATE.PHASE_2)
			slot0()
		end,
		onFinish = function (slot0)
			slot0_1.isPhaseTransitioning = false
		end
	})
end

slot0_0.SetLadyPos = function(slot0, slot1)
	slot0:UpdateGameStatus("ladyPos", slot1)
end

slot0_0.SetStainsCountMax = function(slot0, slot1)
	slot0:UpdateGameStatus("stainsCountMax", slot1)
end

slot0_0.SetStainsCount = function(slot0, slot1)
	slot0:UpdateGameStatus("stainsCount", slot1)
	warning("Remain stains count:", slot1)
end

slot0_0.DecreaseStainsCount = function(slot0, slot1)
	slot0:SetStainsCount(math.max(slot0.contextData.gameStatus.stainsCount - slot1, 0))
end

slot0_0.ResetPhase2Progress = function(slot0)
	slot0.phase2ClickedTips = {}
end

slot0_0.PlayPhase2Reaction = function(slot0_1, slot1_1)
	assert(slot1_1, "CarWash phase2 reaction request is nil")
	assert(slot1_1.animId, "CarWash phase2 reaction animId is nil")

	if slot0_1.contextData.gameStatus.currentState ~= CarWashConst.GAME_STATE.PHASE_2 then
		return
	end

	if slot0_1.phase2ClickedTips[slot1_1.animId] then
		return
	end

	slot0_1:Emit(CarWashLadySystem.PLAY_PHASE2_REACTION, {
		animId = slot1_1.animId,
		callback = function (slot0)
			if not slot0 then
				return
			end

			slot0_1.phase2ClickedTips[slot1_1.animId] = true

			slot0_1:Emit(slot0_0.UPDATE_PHASE2_REACTION_PROGRESS, {
				animId = slot1_1.animId,
				clickedTips = slot0_1.phase2ClickedTips
			})
			slot0_1:CheckAllPhase2TipsClicked()
		end
	})
end

slot0_0.CheckAllPhase2TipsClicked = function(slot0)
	slot1 = pg.dorm3d_carwash_pos[slot0.contextData.gameConfig.pos_phase2]
	slot6 = slot0.contextData.gameConfig.pos_phase2
	slot5 = tostring(slot6)

	assert(slot1, "CarWash phase2 pos config not found: " .. slot5)

	for slot5, slot6 in ipairs(slot1.fury_anim) do
		if not slot0.phase2ClickedTips[slot6] then
			return
		end
	end

	slot0:ReturnToPhase1WithTransition()
end

slot0_0.ReturnToPhase1WithTransition = function(slot0_1)
	if slot0_1.isPhaseTransitioning then
		return
	end

	slot0_1.isPhaseTransitioning = true

	slot0_1:Emit(CarWashTimelineSystem.PLAY_TRANSITION, {
		waitHold = true,
		type = CarWashTimelineSystem.TRANSITION.WHITE,
		onHold = function (slot0, slot1)
			slot0_1:SetHeartBeatValue(0)
			slot0_1:SetGameState(CarWashConst.GAME_STATE.PHASE_1)
			slot0()
		end,
		onFinish = function (slot0)
			slot0_1.isPhaseTransitioning = false
		end
	})
end

slot0_0.FinishGame = function(slot0)
	if slot0.isEnding then
		return
	end

	if slot0.contextData.gameStatus.currentState == CarWashConst.GAME_STATE.END then
		return
	end

	slot0.isEnding = true
	slot0.remainingTime = 0

	slot0:EmitCountdown()
	slot0:SetGameState(CarWashConst.GAME_STATE.END)
	slot0:PlayEndArtTimeline()
end

slot0_0.PlayEndArtTimeline = function(slot0)
	slot0:Emit(CarWashTimelineSystem.PLAY_ART_TIMELINE, slot0.contextData.gameConfig.end_timeline)
end

slot0_0.RestartGame = function(slot0_1)
	if slot0_1.contextData.gameStatus.currentState ~= CarWashConst.GAME_STATE.END then
		return
	end

	if slot0_1.isRestarting or slot0_1.isTransitionPlaying then
		return
	end

	slot0_1.isRestarting = true

	slot0_1:Emit(CarWashTimelineSystem.EXIT_ART_TIMELINE, {
		onHold = function (slot0, slot1)
			slot0_1:InitGameStatus()
			slot0_1:StartGame(slot0)
		end,
		onFinish = function (slot0)
			slot0_1.isRestarting = false
		end
	})
end

slot0_0.TriggerHiddenReaction = function(slot0_1, slot1_1)
	local slot2, slot3_1
	if not slot1_1 then
		return
	end

	slot2 = table.shallowCopy(slot1_1.hidden_reaction)
	slot3_1 = slot2.onFinish

	slot2.onFinish = function(slot0)
		existCall(slot3_1, slot0)
		slot0_1:ModifyHeartBeatValue(slot1_1.mood_value_plus)
	end

	slot0_1:Emit(CarWashTimelineSystem.PLAY_ART_TIMELINE, slot2)
end

return slot0_0
