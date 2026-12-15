local slot0_0
slot0_0 = class("MetaTacticsInfo")

slot0_0.Ctor = function(slot0, slot1)
	if slot1 then
		slot0.shipID = slot1.ship_id
		slot0.curDayExp = slot1.exp
		slot0.curSkillID = slot1.skill_id
		slot0.skillExpInfoTable = {}

		for slot5, slot6 in ipairs(slot1.skill_exp) do
			slot0.skillExpInfoTable[slot6.skill_id] = slot6.exp
		end
	else
		slot0.shipID = nil
		slot0.curDayExp = 0
		slot0.curSkillID = nil
		slot0.skillExpInfoTable = {}
	end
end

slot0_0.updateExp = function(slot0, slot1)
	slot0.curDayExp = slot1.day_exp
	slot0.skillExpInfoTable[slot1.skill_id] = slot1.skill_exp
end

slot0_0.setNewExp = function(slot0, slot1, slot2)
	slot0.skillExpInfoTable[slot1] = slot2

	slot0:printInfo()
end

slot0_0.switchSkill = function(slot0, slot1)
	slot0.curSkillID = slot1
end

slot0_0.unlockSkill = function(slot0, slot1, slot2)
	slot0.skillExpInfoTable[slot1] = 0

	if slot2 then
		slot0.curSkillID = slot1
	end
end

slot0_0.getSkillExp = function(slot0, slot1)
	return slot0.skillExpInfoTable[slot1] or 0
end

slot0_0.isExpMaxPerDay = function(slot0)
	return pg.gameset.meta_skill_exp_max.key_value <= slot0.curDayExp
end

slot0_0.isAnyLearning = function(slot0)
	return slot0.curSkillID and slot0.curSkillID > 0
end

slot0_0.States = {
	LearnAble = 1,
	LearnFinished = 3,
	Learning = 2,
	None = 0
}

slot0_0.getTacticsStateForShow = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:isAnyLearning()
	slot2 = getProxy(BayProxy):getShipById(slot0.shipID)
	slot3 = slot2 and slot2:isAllMetaSkillLevelMax() or false

	if not slot1 and not slot3 then
		return slot0_0.States.LearnAble
	elseif slot1 then
		if getProxy(BayProxy):getShipById(slot0.shipID):isSkillLevelMax(slot0.curSkillID) then
			if not slot3 and not MetaCharacterConst.isMetaTacticsRedTag(getProxy(BayProxy):getShipById(slot0.shipID):getGroupId()) then
				return slot0_0.States.LearnAble
			end

			return slot0_0.States.LearnFinished
		else
			return slot0_0.States.Learning
		end
	else
		return slot0_0.States.None
	end
end

slot0_0.printInfo = function(slot0)
end

return slot0_0
