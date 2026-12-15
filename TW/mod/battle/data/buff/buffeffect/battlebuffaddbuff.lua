local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = slot0_0.Battle.BattleFormulas
slot3_0 = class("BattleBuffAddBuff", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffAddBuff = slot3_0
slot3_0.__name = "BattleBuffAddBuff"

slot3_0.Ctor = function(slot0, slot1)
	slot0_0.Battle.BattleBuffAddBuff.super.Ctor(slot0, slot1)
end

slot3_0.SetArgs = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._tempData.arg_list
	slot0._buff_id = slot3.buff_id
	slot0._level = slot3.buff_level or slot2:GetLv()
	slot0._target = slot3.target or "TargetSelf"
	slot0._time = slot3.time or 0
	slot0._rant = slot3.rant or 10000
	slot0._nextEffectTime = pg.TimeMgr.GetInstance():GetCombatTime() + slot0._time
	slot0._check_target = slot3.check_target
	slot0._minTargetNumber = slot3.minTargetNumber or 0
	slot0._maxTargetNumber = slot3.maxTargetNumber or 10000
	slot0._isBuffStackByCheckTarget = slot3.isBuffStackByCheckTarget
	slot0._countType = slot3.countType
	slot0._weaponType = slot0._tempData.arg_list.weaponType
	slot0._repeatCount = slot3.repeat_count or 1
	slot0._attrConsumeRepeat = slot3.fleetAttrConsume
end

slot3_0.onUpdate = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot3.timeStamp

	if slot0._nextEffectTime <= slot4 then
		slot0:AddBuff(slot1, slot3, slot2)

		slot0._nextEffectTime = slot4 + slot0._time
	end
end

slot3_0.onBulletHit = function(slot0, slot1, slot2, slot3)
	local slot4
	if not slot0:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot4 = slot3.target

	if (not slot0._weaponType or slot3.weaponType == slot0._weaponType) and slot4:IsAlive() then
		slot0:attachBuff(slot0._buff_id, slot0._level, slot4, slot2)
	end
end

slot3_0.onBulletCreate = function(slot0_1, slot1, slot2_1, slot3)
	local slot5_1, slot6_1
	if not slot0_1:equipIndexRequire(slot3.equipIndex) then
		return
	end

	slot5_1 = slot0_1._buff_id
	slot6_1 = slot0_1._level

	slot3._bullet:SetBuffFun(slot0_1._tempData.arg_list.bulletTrigger, function (slot0, slot1)
		slot0_1:attachBuff(slot5_1, slot6_1, slot0, slot2_1)
	end)
end

slot3_0.onTrigger = function(slot0, slot1, slot2, slot3)
	slot3_0.super.onTrigger(slot0, slot1, slot2, slot3)
	slot0:AddBuff(slot1, slot3, slot2)
end

slot3_0.AddBuff = function(slot0, slot1, slot2, slot3)
	local slot5
	if not slot0:commanderRequire(slot1, slot0._tempData.arg_list) then
		return
	end

	if not slot0:ammoRequire(slot1) then
		return
	end

	if slot0._check_target then
		slot5 = #slot0:getTargetList(slot1, slot0._check_target, slot0._tempData.arg_list, slot2)

		if slot0._minTargetNumber <= slot5 and slot5 <= slot0._maxTargetNumber then
			slot10 = slot0._tempData.arg_list
			slot11 = slot2

			for slot10, slot11 in ipairs(slot0:getTargetList(slot1, slot0._target, slot10, slot11)) do
				if slot0._isBuffStackByCheckTarget then
					slot11:SetBuffStack(slot0._buff_id, slot0._level, slot5)
				else
					slot0:attachBuff(slot0._buff_id, slot0._level, slot11, slot3)
				end
			end
		end
	else
		slot8 = slot0._tempData.arg_list
		slot9 = slot2

		for slot8, slot9 in ipairs(slot0:getTargetList(slot1, slot0._target, slot8, slot9)) do
			slot0:attachBuff(slot0._buff_id, slot0._level, slot9, slot3)
		end
	end
end

slot3_0.attachBuff = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot7, slot8
	slot6 = slot1_0.GetBuffTemplate(slot1).effect_list
	slot7 = nil

	if #slot6 == 1 and slot6[1].type == "BattleBuffDOT" then
		if slot2_0.CaclulateDOTPlace(slot0._rant, slot6[1], slot0._caster, slot3) then
			slot7 = slot0_0.Battle.BattleBuffUnit.New(slot1, nil, slot0._caster)

			slot7:SetOrb(slot0._caster, 1)
		end
	elseif slot2_0.IsHappen(slot0._rant) then
		slot7 = slot0_0.Battle.BattleBuffUnit.New(slot1, slot2, slot0._caster)
	end

	if slot7 then
		slot7:SetCommander(slot0._commander)

		slot8 = nil
		slot8 = (not slot0._attrConsumeRepeat or slot0:fleetAttrRepeatConsume(slot0._attrConsumeRepeat)) and slot0:repeatCountParse(slot0._repeatCount)

		if slot8 == -1 then
			slot8 = slot4:GetStack()
		end

		for slot12 = 1, slot8 do
			slot3:AddBuff(slot7)
		end
	end
end

slot3_0.Dispose = function(slot0)
	slot0_0.Battle.BattleBuffAddBuff.super:Dispose()
	pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._timer)

	slot0._timer = nil
end
