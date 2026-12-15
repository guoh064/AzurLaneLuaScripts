local slot3, slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleFormulas
slot2_0 = slot0_0.Battle.BattleUnitEvent
slot0_0.Battle.BattleSkillEffect = class("BattleSkillEffect")
slot0_0.Battle.BattleSkillEffect.__name = "BattleSkillEffect"
slot3 = slot0_0.Battle.BattleSkillEffect

slot3.Ctor = function(slot0, slot1, slot2)
	slot0._tempData = slot1
	slot0._type = slot0._tempData.type
	slot0._targetChoise = slot0._tempData.target_choise or "TargetNull"
	slot0._casterAniEffect = slot0._tempData.casterAniEffect
	slot0._targetAniEffect = slot0._tempData.targetAniEffect
	slot0._delay = slot0._tempData.arg_list.delay or 0
	slot0._lastEffectTarget = {}
	slot0._timerList = {}
	slot0._timerIndex = 0
	slot0._level = slot2
end

slot3.SetCommander = function(slot0, slot1)
	slot0._commander = slot1
end

slot3.Effect = function(slot0, slot1, slot2, slot3)
	if slot2 and #slot2 > 0 then
		for slot7, slot8 in ipairs(slot2) do
			slot0:AniEffect(slot1, slot8)
			slot0:DataEffect(slot1, slot8, slot3)
		end
	else
		slot0:DataEffectWithoutTarget(slot1, slot3)
	end
end

slot3.IsFinaleEffect = function(slot0)
	return false
end

slot3.SetFinaleCallback = function(slot0, slot1)
	slot0._finaleCallback = slot1
end

slot3.AniEffect = function(slot0, slot1, slot2)
	local slot6, slot3_1, slot4_1
	slot3_1 = slot2:GetPosition()
	slot4_1 = slot1:GetPosition()

	if slot0._casterAniEffect and slot0._casterAniEffect ~= "" then
		local slot5_1
		slot5_1 = slot0._casterAniEffect
		slot6 = nil

		if slot5_1.posFun then
			slot6 = function(slot0)
				return slot5_1.posFun(slot4_1, slot3_1, slot0)
			end
		end

		slot1:DispatchEvent(slot0_0.Event.New(slot2_0.ADD_EFFECT, {
			effect = slot5_1.effect,
			offset = slot5_1.offset,
			posFun = slot6
		}))
	end

	if slot0._targetAniEffect and slot0._targetAniEffect ~= "" then
		local slot5_1_1
		slot5_1_1 = slot0._targetAniEffect
		slot6 = nil

		if slot5_1_1.posFun then
			slot6 = function(slot0)
				return slot5_1_1.posFun(slot4_1, slot3_1, slot0)
			end
		end

		slot2:DispatchEvent(slot0_0.Event.New(slot2_0.ADD_EFFECT, {
			effect = slot5_1_1.effect,
			offset = slot5_1_1.offset,
			posFun = slot6
		}))
	end
end

slot3.DataEffect = function(slot0_1, slot1_1, slot2_1, slot3_1)
	if slot0_1._delay > 0 then
		local slot4_1, slot5_1
		slot4_1 = nil
		slot5_1 = slot0_1._timerIndex + 1
		slot0_1._timerIndex = slot5_1
		slot4_1 = pg.TimeMgr.GetInstance():AddBattleTimer("BattleSkill", -1, slot0_1._delay, function ()
			if slot1_1 and slot1_1:IsAlive() then
				slot0_1:DoDataEffect(slot1_1, slot2_1, slot3_1)
			end

			pg.TimeMgr.GetInstance():RemoveBattleTimer(slot4_1)

			slot0_1._timerList[slot5_1] = nil
		end, true)
		slot0_1._timerList[slot5_1] = slot4_1

		return
	end

	slot0_1:DoDataEffect(slot1_1, slot2_1, slot3_1)
end

slot3.DoDataEffect = function(slot0, slot1, slot2, slot3)
end

slot3.DataEffectWithoutTarget = function(slot0_1, slot1_1, slot2_1)
	if slot0_1._delay > 0 then
		local slot3_1, slot4_1
		slot3_1 = nil
		slot4_1 = slot0_1._timerIndex + 1
		slot0_1._timerIndex = slot4_1
		slot3_1 = pg.TimeMgr.GetInstance():AddBattleTimer("BattleSkill", -1, slot0_1._delay, function ()
			if slot1_1 and slot1_1:IsAlive() then
				slot0_1:DoDataEffectWithoutTarget(slot1_1, slot2_1)
			end

			pg.TimeMgr.GetInstance():RemoveBattleTimer(slot3_1)

			slot0_1._timerList[slot4_1] = nil
		end, true)
		slot0_1._timerList[slot4_1] = slot3_1

		return
	end

	slot0_1:DoDataEffectWithoutTarget(slot1_1, slot2_1)
end

slot3.DoDataEffectWithoutTarget = function(slot0, slot1, slot2)
end

slot3.GetTarget = function(slot0, slot1, slot2)
	local slot3
	if type(slot0._targetChoise) == "string" then
		if slot0._targetChoise == "TargetSameToLastEffect" then
			return slot2._lastEffectTarget
		else
			return slot0_0.Battle.BattleTargetChoise[slot0._targetChoise](slot1, slot0._tempData.arg_list)
		end
	elseif type(slot0._targetChoise) == "table" then
		slot3 = nil

		for slot7, slot8 in ipairs(slot0._targetChoise) do
			slot3 = slot0_0.Battle.BattleTargetChoise[slot8](slot1, slot0._tempData.arg_list, slot3)
		end

		return slot3
	end
end

slot3.Interrupt = function(slot0)
end

slot3.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._timerList) do
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot5)

		slot0._timerList[slot4] = nil
	end

	slot0._commander = nil
end

slot3.calcCorrdinate = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = nil

	if slot0.absoulteCorrdinate then
		slot3 = Vector3(slot0.absoulteCorrdinate.x, 0, slot0.absoulteCorrdinate.z)
	elseif slot0.absoulteRandom then
		slot3 = slot1_0.RandomPos(slot0.absoulteRandom)
	elseif slot0.casterRelativeCorrdinate then
		slot4 = slot1:GetIFF()
		slot5 = slot1:GetPosition()
		slot3 = Vector3(slot4 * slot0.casterRelativeCorrdinate.hrz + slot5.x, 0, slot4 * slot0.casterRelativeCorrdinate.vrt + slot5.z)
	elseif slot0.casterRelativeRandom then
		slot4 = slot1:GetIFF()
		slot5 = slot1:GetPosition()
		slot3 = slot1_0.RandomPos({
			X1 = slot4 * slot0.casterRelativeRandom.front + slot5.x,
			X2 = slot4 * slot0.casterRelativeRandom.rear + slot5.x,
			Z1 = slot0.casterRelativeRandom.upper + slot5.z,
			Z2 = slot0.casterRelativeRandom.lower + slot5.z
		})
	elseif slot0.targetRelativeCorrdinate then
		if slot2 then
			slot4 = slot2:GetIFF()
			slot5 = slot2:GetPosition()
			slot3 = Vector3(slot4 * slot0.targetRelativeCorrdinate.hrz + slot5.x, 0, slot4 * slot0.targetRelativeCorrdinate.vrt + slot5.z)
		end
	elseif slot0.targetRelativeRandom and slot2 then
		slot4 = slot2:GetIFF()
		slot5 = slot2:GetPosition()
		slot3 = slot1_0.RandomPos({
			X1 = slot4 * slot0.targetRelativeRandom.front + slot5.x,
			X2 = slot4 * slot0.targetRelativeRandom.rear + slot5.x,
			Z1 = slot0.targetRelativeRandom.upper + slot5.z,
			Z2 = slot0.targetRelativeRandom.lower + slot5.z
		})
	end

	return slot3
end

slot3.GetDamageSum = function(slot0)
	return 0
end
