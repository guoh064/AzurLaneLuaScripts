local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffCastSkill = class("BattleBuffCastSkill", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffCastSkill.__name = "BattleBuffCastSkill"
slot1_0 = slot0_0.Battle.BattleBuffCastSkill
slot1_0.FX_TYPE = slot0_0.Battle.BattleBuffEffect.FX_TYPE_CASTER

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)

	slot0._castCount = 0
	slot0._fireSkillDMGSum = 0
end

slot1_0.GetEffectType = function(slot0)
	return slot1_0.FX_TYPE
end

slot1_0.GetGroupData = function(slot0)
	return slot0._group
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	local slot3, slot4
	slot0._level = slot2:GetLv()
	slot3 = slot0._tempData.arg_list
	slot0._skill_id = slot3.skill_id
	slot0._target = slot3.target or "TargetSelf"
	slot0._check_target = slot3.check_target
	slot0._check_weapon = slot3.check_weapon
	slot0._check_spweapon = slot3.check_spweapon
	slot0._check_target_gap = slot3.check_target_gap
	slot0._time = slot3.time or 0
	slot4 = pg.TimeMgr.GetInstance():GetCombatTime()

	if slot3.initialCD then
		slot0._nextEffectTime = slot4
	else
		slot0._nextEffectTime = slot4 + slot0._time
	end

	slot0._minTargetNumber = slot3.minTargetNumber or 0
	slot0._maxTargetNumber = slot3.maxTargetNumber or 10000
	slot0._minWeaponNumber = slot3.minWeaponNumber or 0
	slot0._maxWeaponNumber = slot3.maxWeaponNumber or 10000
	slot0._rant = slot3.rant or 10000
	slot0._streak = slot3.streakRange
	slot0._dungeonTypeList = slot3.dungeonTypeList
	slot0._effectAttachData = slot3.effectAttachData
	slot0._repeatCount = slot3.repeat_count or 1
	slot0._attrConsumeRepeat = slot3.fleetAttrConsume
	slot0._group = slot3.group
	slot0._srcBuff = slot2
end

slot1_0.onBulletCreate = function(slot0_1, slot1, slot2, slot3)
	if not slot0_1:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot3._bullet:SetBuffFun(slot0_1._tempData.arg_list.bulletTrigger, function (slot0, slot1)
		if slot0 and slot0:IsAlive() then
			slot0_1:castSkill(slot0, slot1)
		end
	end)
end

slot1_0.onTrigger = function(slot0, slot1, slot2, slot3)
	return slot0:castSkill(slot1, slot3, slot2)
end

slot1_0.castSkill = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot11, slot12, slot23
	slot4 = pg.TimeMgr.GetInstance():GetCombatTime()

	if slot0:IsInCD(slot4) then
		return "overheat"
	end

	if not slot0_0.Battle.BattleFormulas.IsHappen(slot0._rant) then
		return "chance"
	end

	if slot0._check_target then
		slot5 = slot0:getTargetList(slot1, slot0._check_target, slot0._tempData.arg_list)

		if not slot5 then
			return "check target none"
		end

		slot6 = #slot5

		if slot6 < slot0._minTargetNumber then
			return "check target min"
		end

		if slot0._maxTargetNumber < slot6 then
			return "check target max"
		end
	end

	if slot0._check_target_gap then
		slot7 = math.abs(#slot0:getTargetList(slot1, slot0._check_target_gap[1].target, slot0._check_target_gap[1].arg) - #slot0:getTargetList(slot1, slot0._check_target_gap[2].target, slot0._check_target_gap[2].arg))

		if slot7 < slot0._minTargetNumber then
			return "check target gap min"
		end

		if slot0._maxTargetNumber < slot7 then
			return "check target gap max"
		end
	end

	if slot0._check_weapon then
		slot6 = #slot1_0.GetEquipmentList(slot1, slot0._tempData.arg_list)

		if slot6 < slot0._minWeaponNumber then
			return "check weapon min"
		end

		if slot0._maxWeaponNumber < slot6 then
			return "check weapon max"
		end
	end

	if slot0._check_spweapon and not slot1_0.FilterSpWeapon(slot1, slot0._tempData.arg_list) then
		return "check spweapon"
	end

	if slot0._hpUpperBound or slot0._hpLowerBound then
		slot5 = nil

		if not slot0:hpIntervalRequire((slot2 and slot2.unit or slot1:GetHPRate()) and slot2.unit:GetHPRate()) then
			return "check hp"
		end
	end

	if slot0._attrInterval and not slot0:attrIntervalRequire(slot0_0.Battle.BattleAttr.GetBase(slot1, slot0._attrInterval)) then
		return "check interval"
	end

	if slot0._streak and not slot1_0.GetWinningStreak(slot0._streak) then
		return "check winning streak"
	end

	if slot0._dungeonTypeList and not slot1_0.GetDungeonType(slot0._dungeonTypeList) then
		return "check dungeon"
	end

	if slot0._effectAttachData and not slot0:BuffAttachDataCondition(slot3) then
		return "check attach data"
	end

	if slot0._fleetAttrRequire and slot2 and not slot0:fleetAttrRequire(slot1, slot2.attr) then
		return "check fleet attr"
	end

	if slot0._fleetAttrRequire then
		if slot2 then
			if not slot0:fleetAttrRequire(slot1, slot2.attr) then
				return
			end
		elseif not slot0:fleetAttrRequire(slot1) then
			return "check fleet attr"
		end
	end

	if slot0._fleetAttrDeltaRequire and slot2 and not slot0:fleetAttrDelatRequire(slot2.delta) then
		return "check fleet attr delta"
	end

	if not slot0:stackRequire(slot3) then
		return "check buff stack"
	end

	slot5 = slot0:getTargetList(slot1, slot0._target, slot0._tempData.arg_list)

	slot1_0.super.onTrigger(slot0, slot1)

	for slot9, slot10 in ipairs(slot5) do
		slot11 = true

		if slot0._group then
			for slot16, slot17 in pairs(slot10:GetBuffList()) do
				for slot21, slot22 in ipairs(slot17._effectList) do
					if slot22:GetEffectType() == slot1_0.FX_TYPE and slot22:GetGroupData() then
						slot23 = slot22:GetGroupData()

						if slot23.id == slot0._group.id and slot0._group.level < slot23.level then
							slot11 = false

							break
						end
					end
				end
			end
		end

		if slot11 then
			slot12 = nil
			slot12 = (not slot0._attrConsumeRepeat or slot0:fleetAttrRepeatConsume(slot0._attrConsumeRepeat)) and slot0:repeatCountParse(slot0._repeatCount)

			if slot12 == -1 then
				slot12 = srcBuff:GetStack()
			end

			for slot16 = 1, slot12 do
				slot0:spell(slot10, slot2)
			end
		end
	end

	slot0:enterCoolDown(slot4)
end

slot1_0.IsInCD = function(slot0, slot1)
	return slot1 < slot0._nextEffectTime
end

slot1_0.spell = function(slot0, slot1, slot2)
	slot0._skill = slot0._skill or slot0_0.Battle.BattleSkillUnit.GenerateSpell(slot0._skill_id, slot0._level, slot1, attData)

	if slot2 and slot2.target then
		slot0._skill:SetTarget({
			slot2.target
		})
	end

	slot0._skill:Cast(slot1, slot0._commander)

	slot0._castCount = slot0._castCount + 1
end

slot1_0.enterCoolDown = function(slot0, slot1)
	if slot0._time and slot0._time > 0 then
		slot0._nextEffectTime = slot1 + slot0._time
	end
end

slot1_0.Interrupt = function(slot0)
	slot1_0.super.Interrupt(slot0)

	if slot0._skill then
		slot0._skill:Interrupt()
	end
end

slot1_0.Clear = function(slot0)
	slot1_0.super.Clear(slot0)

	if slot0._skill then
		slot0._skill:Clear()

		slot0._skill = nil
	end
end

slot1_0.BuffAttachDataCondition = function(slot0, slot1)
	local slot2, slot14
	slot2 = true

	for slot7, slot8 in ipairs(slot1:GetEffectList()) do
		for slot12, slot13 in ipairs(slot0._effectAttachData) do
			slot14 = slot0_0.Battle.BattleFormulas.parseCompareBuffAttachData(slot13, slot8)
			slot2 = slot2 and slot14
		end
	end

	return slot2
end

slot1_0.GetWinningStreak = function(slot0)
	local slot1
	slot1 = slot0_0.Battle.BattleDataProxy.GetInstance():GetWinningStreak()

	return slot0[1] <= slot1 and slot1 < slot0[2]
end

slot1_0.GetDungeonType = function(slot0)
	return table.contains(slot0, pg.expedition_data_template[slot0_0.Battle.BattleDataProxy.GetInstance():GetInitData().StageTmpId].type)
end

slot1_0.GetEquipmentList = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7, slot8
	slot3 = {}

	for slot7, slot8 in ipairs(slot0:GetEquipment()) do
		slot3[slot7] = slot8
	end

	slot4 = #slot3

	while slot4 > 0 do
		slot5 = slot3[slot4].equipment
		slot6 = true

		if not slot5 then
			slot6 = false
		else
			slot7 = slot0_0.Battle.BattleDataFunction.GetEquipDataTemplate(slot5.id)

			if slot1.weapon_group and not table.contains(slot1.weapon_group, slot7.group) then
				slot6 = false
			end

			if slot1.index and not table.contains(slot1.index, slot4) then
				slot6 = false
			end

			if slot1.type and not table.contains(slot1.type, slot7.type) then
				slot6 = false
			end

			if slot1.label then
				slot8 = slot0_0.Battle.BattleDataFunction.GetWeaponDataFromID(slot5.id).label

				for slot12, slot13 in ipairs(slot1.label) do
					if not table.contains(slot8, slot13) then
						slot6 = false

						break
					end
				end
			end
		end

		if not slot6 then
			table.remove(slot3, slot4)
		end

		slot4 = slot4 - 1
	end

	return slot3
end

slot1_0.FilterSpWeapon = function(slot0, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = slot0:GetSpWeapon()
	slot3_1 = true

	(function ()
		local slot0
		if not slot2_1 then
			slot3_1 = false

			return
		end

		slot0 = slot0_0.Battle.BattleDataFunction.GetSpWeaponDataFromID(slot2_1:GetConfigID())

		if slot1_1.type and not table.contains(slot1_1.type, slot0.type) then
			slot3_1 = false
		end

		if slot1_1.label then
			for slot4, slot5 in ipairs(slot1_1.label) do
				if not table.contains(slot0.label, slot5) then
					slot3_1 = false

					return
				end
			end
		end
	end)()

	return slot3_1 and slot2_1 or nil
end

slot1_0.GetCastCount = function(slot0)
	return slot0._castCount
end

slot1_0.GetSkillFireDamageSum = function(slot0)
	slot0._fireSkillDMGSum = math.max(slot0._skill and slot0._skill:GetDamageSum() or 0, slot0._fireSkillDMGSum)

	return slot0._fireSkillDMGSum
end
