local slot0_0
slot0_0 = class("ChallengeProxy", import(".NetProxy"))
slot0_0.MODE_CASUAL = 0
slot0_0.MODE_INFINITE = 1

slot0_0.register = function(slot0_1)
	slot0_1._curMode = slot0_0.MODE_CASUAL
	slot0_1._challengeInfo = nil
	slot0_1._userChallengeList = {}

	slot0_1:on(24010, function (slot0)
		slot0_1:updateCombatScore(slot0.score)
	end)
end

slot0_0.userSeaonExpire = function(slot0, slot1)
	if slot0._challengeInfo:getSeasonID() ~= slot0._userChallengeList[slot1]:getSeasonID() then
		return true
	else
		return false
	end
end

slot0_0.updateCombatScore = function(slot0, slot1)
	slot0:getUserChallengeInfo(slot0._curMode):updateCombatScore(slot1)
end

slot0_0.updateSeasonChallenge = function(slot0, slot1)
	if not slot0._challengeInfo then
		slot0._challengeInfo = ChallengeInfo.New(slot1)
	else
		slot0._challengeInfo:UpdateChallengeInfo(slot1)
	end
end

slot0_0.updateCurrentChallenge = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.mode
	slot3 = slot0._userChallengeList[slot2]

	if slot3 == nil then
		slot0._userChallengeList[slot2] = UserChallengeInfo.New(slot1)
	else
		slot3:UpdateChallengeInfo(slot1)
	end
end

slot0_0.GetCurrentChallenge = function(slot0, slot1)
	return slot0._userChallengeList
end

slot0_0.getCurMode = function(slot0)
	return slot0._curMode
end

slot0_0.setCurMode = function(slot0, slot1)
	if slot1 == slot0_0.MODE_CASUAL then
		slot0._curMode = slot0_0.MODE_CASUAL
	elseif slot1 == slot0_0.MODE_INFINITE then
		slot0._curMode = slot0_0.MODE_INFINITE
	else
		assert(false, "challenge mode undefined")
	end
end

slot0_0.getChallengeInfo = function(slot0)
	return slot0._challengeInfo
end

slot0_0.getUserChallengeInfoList = function(slot0)
	return slot0._userChallengeList
end

slot0_0.getUserChallengeInfo = function(slot0, slot1)
	return slot0._userChallengeList[slot1]
end

slot0_0.WriteBackOnExitBattleResult = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0:getUserChallengeInfo(slot2)

	if slot1 < ys.Battle.BattleConst.BattleScore.S then
		slot0:sendNotification(GAME.CHALLENGE2_RESET, {
			mode = slot2
		})
	else
		slot4 = slot3:IsFinish()

		slot3:updateLevelForward()

		if slot3:getMode() == ChallengeProxy.MODE_INFINITE and slot4 then
			slot3:setInfiniteDungeonIDListByLevel()
		end
	end

	slot4 = slot0:getChallengeInfo()

	if not slot0:userSeaonExpire(slot3:getMode()) then
		slot4:checkRecord(slot3)
	end
end

return slot0_0
