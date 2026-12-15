slot0 = class("LimitChallengeMediator", import("..base.ContextMediator"))

slot0.register = function(slot0)
	slot0:bindEvent()
	slot0:tryGetAward()
end

slot0.listNotificationInterests = function(slot0)
	return {
		LimitChallengeConst.REQ_CHALLENGE_INFO_DONE,
		LimitChallengeConst.GET_CHALLENGE_AWARD_DONE,
		LimitChallengeConst.UPDATE_PASS_TIME
	}
end

slot0.handleNotification = function(slot0, slot1)
	local slot2
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == LimitChallengeConst.REQ_CHALLENGE_INFO_DONE then
		slot0.viewComponent:onReqInfo()
	elseif slot2 == LimitChallengeConst.GET_CHALLENGE_AWARD_DONE then
		slot0.viewComponent:emit(BaseUI.ON_ACHIEVE, slot3.awards)
		slot0.viewComponent:updateToggleList()
		slot0.viewComponent:trigeHigestUnlockLevel()
	elseif slot2 == LimitChallengeConst.UPDATE_PASS_TIME then
		slot0.viewComponent:updatePassTime()
	end
end

slot0.bindEvent = function(slot0_1)
	slot0_1:bind(LimitChallengeConst.OPEN_PRE_COMBAT_LAYER, function (slot0, slot1)
		slot0_1:addSubLayers(Context.New({
			mediator = LimitChallengePreCombatMediator,
			viewComponent = LimitChallengePreCombatLayer,
			data = {
				stageId = slot1.stageID,
				system = SYSTEM_LIMIT_CHALLENGE
			}
		}))
	end)
end

slot0.tryGetAward = function(slot0)
	local slot1
	slot1 = getProxy(LimitChallengeProxy):getMissAwardChallengeIDLIst()

	if #slot1 > 0 then
		slot0:sendNotification(LimitChallengeConst.GET_CHALLENGE_AWARD, {
			challengeIDList = slot1
		})
	end
end

return slot0
