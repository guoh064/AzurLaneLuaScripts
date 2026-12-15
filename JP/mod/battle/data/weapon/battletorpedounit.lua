local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleTorpedoUnit = class("BattleTorpedoUnit", slot0_0.Battle.BattleWeaponUnit)
slot0_0.Battle.BattleTorpedoUnit.__name = "BattleTorpedoUnit"
slot1_0 = slot0_0.Battle.BattleTorpedoUnit

slot1_0.Ctor = function(slot0)
	slot0_0.Battle.BattleTorpedoUnit.super.Ctor(slot0)
end

slot1_0.TriggerBuffOnFire = function(slot0)
	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_TORPEDO_FIRE, {
		equipIndex = slot0._equipmentIndex
	})
end

slot1_0.EnterCoolDown = function(slot0)
	if slot0._isSupportWeapon then
		slot0._currentState = slot0.STATE_DISABLE
	else
		slot1_0.super.EnterCoolDown(slot0)
	end
end

slot1_0.TriggerBuffWhenSpawn = function(slot0, slot1)
	local slot2
	slot2 = {
		_bullet = slot1,
		equipIndex = slot0._equipmentIndex,
		bulletTag = slot1:GetExtraTag()
	}

	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_BULLET_CREATE, slot2)
	slot0._host:TriggerBuff(slot0_0.Battle.BattleConst.BuffEffectType.ON_TORPEDO_BULLET_CREATE, slot2)
end
