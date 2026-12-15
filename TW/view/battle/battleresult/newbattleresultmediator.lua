local slot0_0
slot0_0 = class("NewBattleResultMediator", import("view.base.ContextMediator"))
slot0_0.GET_NEW_SHIP = "NewBattleResultMediator:GET_NEW_SHIP"
slot0_0.OPEN_FIALED_HELP = "NewBattleResultMediator:OPEN_FIALED_HELP"
slot0_0.ON_ENTER_BATTLE_RESULT = "NewBattleResultMediator:ON_ENTER_BATTLE_RESULT"
slot0_0.ON_COMPLETE_BATTLE_RESULT = "NewBattleResultMediator:ON_COMPLETE_BATTLE_RESULT"
slot0_0.SET_SKIP_FLAG = "NewBattleResultMediator:SET_SKIP_FLAG"
slot0_0.REENTER_STAGE = "NewBattleResultMediator:REENTER_STAGE"
slot0_0.CHALLENGE_SHARE = "NewBattleResultMediator:ON_CHALLENGE_SHARE"
slot0_0.CHALLENGE_DEFEAT_SCENE = "NewBattleResultMediator:CHALLENGE_DEFEAT_SCENE"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.GET_NEW_SHIP, function (slot0, slot1, slot2, slot3)
		slot0_1:addSubLayers(Context.New({
			mediator = NewShipMediator,
			viewComponent = NewShipLayer,
			data = {
				ship = slot1,
				autoExitTime = slot3
			},
			onRemoved = slot2
		}))
	end)
	slot0_1:bind(slot0_0.OPEN_FIALED_HELP, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = BattleFailTipMediator,
			viewComponent = BattleFailTipLayer,
			data = {
				mainShips = slot0_1.contextData.newMainShips,
				battleSystem = slot0_1.contextData.system
			},
			onRemoved = slot1
		}))
	end)
	slot0_1:bind(slot0_0.REENTER_STAGE, function (slot0)
		slot0_1:sendNotification(GAME.BEGIN_STAGE, {
			stageId = slot0_1.contextData.stageId,
			mainFleetId = slot0_1.contextData.mainFleetId,
			system = slot0_1.contextData.system,
			actId = slot0_1.contextData.actId,
			rivalId = slot0_1.contextData.rivalId,
			continuousBattleTimes = slot0_1.contextData.continuousBattleTimes,
			totalBattleTimes = slot0_1.contextData.totalBattleTimes
		})
	end)
	slot0_1:bind(slot0_0.CHALLENGE_SHARE, function (slot0)
		slot0_1:addSubLayers(Context.New({
			mediator = ChallengeShareMediator,
			viewComponent = ChallengeShareLayer,
			data = {
				mode = slot0_1.contextData.mode
			}
		}))
	end)
	slot0_1:bind(slot0_0.CHALLENGE_DEFEAT_SCENE, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = ChallengePassedMediator,
			viewComponent = ChallengePassedLayer,
			data = {
				mode = slot0_1.contextData.mode
			},
			onRemoved = slot1.callback
		}))
	end)
	slot0_1:sendNotification(slot0_0.ON_ENTER_BATTLE_RESULT)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.BEGIN_STAGE_DONE,
		GAME.CONTINUE_STAGE_DONE,
		NewBattleResultMediator.SET_SKIP_FLAG,
		ContinuousOperationMediator.CONTINUE_OPERATION,
		GAME.ACT_BOSS_EXCHANGE_TICKET_DONE,
		BossSingleContinuousOperationMediator.CONTINUE_OPERATION
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == GAME.BEGIN_STAGE_DONE then
		slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.COMBATLOAD, slot3)
	elseif slot2 == GAME.CONTINUE_STAGE_DONE then
		slot0:sendNotification(GAME.CHANGE_SCENE, SCENE.BOSSRUSH_PASSED_COMBATLOAD, slot3)
	elseif slot2 == ContinuousOperationMediator.CONTINUE_OPERATION then
		slot0.contextData.continuousBattleTimes = slot0.contextData.continuousBattleTimes - 1
	elseif slot2 == NewBattleResultMediator.SET_SKIP_FLAG then
		slot0.contextData.autoSkipFlag = slot3
	elseif slot2 == GAME.ACT_BOSS_EXCHANGE_TICKET_DONE then
		slot0.viewComponent:emit(slot0_0.REENTER_STAGE)
	elseif slot2 == BossSingleContinuousOperationMediator.CONTINUE_OPERATION then
		slot0.contextData.continuousBattleTimes = slot0.contextData.continuousBattleTimes - 1
	end
end

return slot0_0
