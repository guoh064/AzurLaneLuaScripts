local slot3, slot0_0, slot1_0, slot2_0, slot4_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleAttr
slot2_0 = slot0_0.Battle.BattleFormulas
slot3 = slot0_0.Battle.BattleConfig
slot0_0.Battle.BattleBuffDOT = class("BattleBuffDOT", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffDOT.__name = "BattleBuffDOT"
slot4_0 = slot0_0.Battle.BattleBuffDOT
slot4_0.FX_TYPE = slot0_0.Battle.BattleBuffEffect.FX_TYPE_DOT

slot4_0.Ctor = function(slot0, slot1)
	slot4_0.super.Ctor(slot0, slot1)
end

slot4_0.GetEffectType = function(slot0)
	return slot0_0.Battle.BattleBuffEffect.FX_TYPE_DOT
end

slot4_0.SetArgs = function(slot0, slot1, slot2)
	local slot4, slot5
	slot0._number = slot0._tempData.arg_list.number or 0
	slot0._time = slot0._tempData.arg_list.time or 0
	slot0._nextEffectTime = pg.TimeMgr.GetInstance():GetCombatTime() + slot0._time
	slot0._maxHPRatio = slot0._tempData.arg_list.maxHPRatio or 0
	slot0._currentHPRatio = slot0._tempData.arg_list.currentHPRatio or 0
	slot0._minRestHPRatio = slot0._tempData.arg_list.minRestHPRatio or 0
	slot0._randExtraRange = slot0._tempData.arg_list.randExtraRange or 0
	slot0._cloakExpose = slot0._tempData.arg_list.cloakExpose or 0
	slot0._exposeGroup = slot0._tempData.arg_list._exposeGroup or slot2:GetID()
	slot0._level = slot0._level or 0
	slot0._metaDot = slot0._tempData.arg_list.metaDot
	slot4 = 0

	if not slot0._metaDot then
		slot4 = slot2_0.CaclulateDOTDuration(slot0._tempData, slot0._orb, slot1)
	end

	slot2:SetOrbDuration(slot4)

	if slot0._tempData.arg_list.WorldBossDotDamage then
		slot5 = slot0._tempData.arg_list.WorldBossDotDamage
		slot0._igniteDMG = (slot0_0.Battle.BattleDataProxy.GetInstance():GetInitData()[slot5.useGlobalAttr] or pg.bfConsts.NUM0) * (slot5.paramA or pg.bfConsts.NUM1)
	elseif slot0._orb then
		slot0._igniteAttr = slot0._tempData.arg_list.attr
		slot0._igniteCoefficient = slot0._tempData.arg_list.k
		slot0._igniteDMG = slot2_0.CalculateIgniteDamage(slot0._orb, slot0._igniteAttr, slot0._igniteCoefficient)
	elseif slot0._infection then
		slot0._igniteDMG = slot0._infection
	else
		slot0._igniteDMG = 0
	end

	if slot0._cloakExpose and slot0._cloakExpose > 0 then
		slot1:CloakExpose(slot0._cloakExpose)
	end

	slot0._infective = slot0._tempData.arg_list.infective
	slot0._proxy = slot0_0.Battle.BattleDataProxy.GetInstance()
end

slot4_0.onStack = function(slot0, slot1, slot2)
end

slot4_0.onUpdate = function(slot0, slot1, slot2, slot3)
	if slot0._nextEffectTime <= slot3.timeStamp then
		slot0:doDamage(slot1, slot2)

		if slot1:IsAlive() then
			slot0._nextEffectTime = slot0._nextEffectTime + slot0._time
		end
	end
end

slot4_0.onSink = function(slot0, slot1, slot2, slot3)
	slot0:handleInfect(slot1, slot2)
end

slot4_0.onRemove = function(slot0, slot1, slot2)
	slot0:doDamage(slot1, slot2)
end

slot4_0.doDamage = function(slot0, slot1, slot2)
	slot3 = slot1:IsAlive()

	slot0._proxy:HandleDirectDamage(slot1, slot0:CalcNumber(slot1, slot2))

	if not slot1:IsAlive() and slot3 then
		slot0:handleInfect(slot1, slot2)
	end
end

slot4_0.handleInfect = function(slot0, slot1, slot2)
	local slot4, slot9, slot10, slot11
	if not slot0._infective then
		return
	end

	slot4 = slot0._infective.arg_list
	slot9 = slot4
	slot10 = {}

	for slot9, slot10 in ipairs(slot0:getTargetList(slot1, slot0._infective.target_choise, slot9, slot10)) do
		slot11 = slot0_0.Battle.BattleBuffUnit.New(slot2:GetID(), slot2:GetLv())

		slot11:SetInfection(slot0._igniteDMG)
		slot10:AddBuff(slot11)
	end
end

slot4_0.CalcNumber = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	if slot0._metaDot then
		slot4 = slot0_0.Battle.BattleDataProxy.GetInstance():GetInitData()

		return slot2_0.CaclulateMetaDotaDamage(slot4.bossConfigId, slot4.bossLevel)
	else
		slot3 = slot2_0.CaclulateDOTDamageEnhanceRate(slot0._tempData, slot0._orb, slot1)
		slot4, slot5 = slot1:GetHP()
		slot6 = slot4 * slot0._currentHPRatio + slot5 * slot0._maxHPRatio + slot0._number + slot0._igniteDMG

		if slot0._randExtraRange > 0 then
			slot6 = slot6 + math.random(0, slot0._randExtraRange)
		end

		return math.max(0, math.floor(math.min(slot4 - slot5 * slot0._minRestHPRatio, slot6 * (1 + slot3) * slot2._stack * slot1_0.GetCurrent(slot1, "repressReduce"))))
	end
end

slot4_0.SetOrb = function(slot0, slot1, slot2, slot3)
	slot0._orb = slot2
	slot0._level = slot3

	slot1:SetOrbLevel(slot0._level)
end

slot4_0.SetInfection = function(slot0, slot1)
	slot0._infection = slot1
end

slot4_0.UpdateCloakLock = function(slot0)
	local slot2, slot3, slot14, slot15, slot16
	slot2 = 0
	slot3 = {}

	for slot7, slot8 in pairs(slot0:GetBuffList()) do
		for slot12, slot13 in ipairs(slot8._effectList) do
			if slot13:GetEffectType() == slot4_0.FX_TYPE then
				slot14 = slot13._cloakExpose
				slot15 = slot13._exposeGroup
				slot16 = slot3[slot15]
				slot16 = slot16 or 0

				if slot14 > slot16 then
					slot2 = slot2 + slot14 - slot16
					slot16 = slot14
				end

				slot3[slot15] = slot16
			end
		end
	end

	slot0:CloakOnFire(slot2)
end
