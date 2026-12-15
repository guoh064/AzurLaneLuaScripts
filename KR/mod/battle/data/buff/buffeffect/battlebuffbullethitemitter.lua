local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffBulletHitEmitter = class("BattleBuffBulletHitEmitter", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffBulletHitEmitter.__name = "BattleBuffBulletHitEmitter"

slot0_0.Battle.BattleBuffBulletHitEmitter.Ctor = function(slot0, slot1)
	slot0_0.Battle.BattleBuffBulletHitEmitter.super.Ctor(slot0, slot1)
end

slot0_0.Battle.BattleBuffBulletHitEmitter.SetArgs = function(slot0, slot1, slot2)
	slot0._number = slot0._tempData.arg_list.number
	slot0._rate = slot0._tempData.arg_list.rate or 10000
	slot0._hitEmitterArgs = slot0._tempData.arg_list
end

slot0_0.Battle.BattleBuffBulletHitEmitter.onBulletCreate = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot3._bullet

	if slot0_0.Battle.BattleFormulas.IsHappen(slot0._rate) then
		assert(false, "子弹弹射功能已经屏蔽")
	end
end
