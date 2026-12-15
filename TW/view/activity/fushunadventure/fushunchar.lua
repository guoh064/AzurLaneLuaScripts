local slot0, slot6, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0 = class("FushunChar")
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6 = 6

slot0.Ctor = function(slot0_1, slot1)
	local slot2
	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot2 = slot0_1._go
	slot0_1.animator = slot2:GetComponent(typeof(Animator))
	slot2 = slot0_1._go
	slot0_1.animatorEvent = slot2:GetComponent(typeof(DftAniEvent))
	slot0_1.contactFilter2D = UnityEngine.ContactFilter2D.New()
	slot0_1.contactFilter2D.useTriggers = true
	slot0_1.keys = {}
	slot0_1.state = slot1_0
	slot0_1.hp = 3
	slot0_1.harm = 0
	slot0_1.energy = 0
	slot0_1.exEnergyTarget = 100
	slot2 = slot0_1._go
	slot0_1.collider2D = slot2:GetComponent(typeof(UnityEngine.Collider2D))
	slot2 = slot0_1._tf
	slot2 = slot2:Find("effect")
	slot0_1.effectCollider2D = slot2:GetComponent(typeof(UnityEngine.Collider2D))
	slot2 = slot0_1.animatorEvent

	slot2:SetEndEvent(function ()
		if slot0_1.state == slot5_0 then
			return
		end

		slot0_1.state = slot1_0

		if slot0_1.OnAttackFinish then
			slot0_1.OnAttackFinish()

			slot0_1.OnAttackFinish = nil
		end

		slot0_1.harm = 0

		if slot0_1.OnAnimEnd then
			slot0_1.OnAnimEnd()
		end
	end)
end

slot0.GetAttackPosition = function(slot0)
	return Vector3(FushunAdventureGameConst.FUSHUN_ATTACK_DISTANCE + slot0._tf.localPosition.x, slot0._tf.localPosition.y, 0)
end

slot0.ClearHarm = function(slot0)
	if slot0.state == slot5_0 then
		return
	end

	slot0.harm = 0
end

slot0.GetHarm = function(slot0)
	return math.max(0, slot0.harm)
end

slot0.SetOnAnimEnd = function(slot0, slot1)
	slot0.OnAnimEnd = slot1
end

slot0.SetPosition = function(slot0, slot1)
	slot0._tf.localPosition = slot1
end

slot0.GetPosition = function(slot0)
	return slot0._tf.localPosition
end

slot0.InAttackState = function(slot0)
	return slot0.state == slot2_0
end

slot0.TriggerAction = function(slot0, slot1, slot2)
	if slot0.state == slot1_0 or slot0.state == slot2_0 then
		slot0.state = slot2_0
		slot0.harm = slot0.harm + 1
		slot0.OnAttackFinish = slot2

		slot0:StartAction(slot1)
	end
end

slot0.Miss = function(slot0)
	if slot0.state == slot5_0 then
		return
	end

	if slot0.OnAttackFinish then
		slot0.OnAttackFinish = nil
	end

	slot0.state = slot4_0

	slot0:StartAction("miss")
end

slot0.Hurt = function(slot0)
	if slot0.state == slot5_0 then
		return
	end

	if slot0.OnAttackFinish then
		slot0.OnAttackFinish = nil
	end

	slot0.state = slot3_0
	slot0.hp = slot0.hp - 1

	slot0:StartAction("damage")
end

slot0.AddEnergy = function(slot0, slot1)
	if slot0.state == slot5_0 then
		return
	end

	slot0.energy = math.min(slot0.energy + slot1, slot0.exEnergyTarget)
end

slot0.StartAction = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.keys) do
		slot0.animator:ResetTrigger(slot5)
	end

	slot0.animator:SetTrigger(slot1)

	slot0.keys[slot1] = true
end

slot0.GetHp = function(slot0)
	return slot0.hp
end

slot0.IsDeath = function(slot0)
	return slot0.hp <= 0
end

slot0.Die = function(slot0)
	slot0:StartAction("down")
end

slot0.GetEnergy = function(slot0)
	return slot0.energy
end

slot0.GetEnergyTarget = function(slot0)
	return slot0.exEnergyTarget
end

slot0.ReduceEnergy = function(slot0, slot1)
	slot0.energy = slot0.energy - slot1
end

slot0.ShouldInvincible = function(slot0)
	return slot0.state ~= slot5_0 and slot0.exEnergyTarget <= slot0.energy
end

slot0.ShouldVincible = function(slot0)
	if slot0.state == slot5_0 and slot0.energy <= 0 then
		return true
	end

	return false
end

slot0.InvincibleState = function(slot0)
	return slot0.state == slot5_0
end

slot0.Invincible = function(slot0)
	slot0.harm = 1
	slot0.state = slot5_0
end

slot0.IsMissState = function(slot0)
	return slot0.state == slot4_0
end

slot0.IsDamageState = function(slot0)
	return slot0.state == slot3_0
end

slot0.Vincible = function(slot0)
	slot0:StartAction("EX_FINISH")

	slot0.harm = 0
	slot0.state = slot1_0
end

slot0.Destory = function(slot0)
	slot0.animatorEvent:SetEndEvent(nil)
	Destroy(slot0._go)

	slot0._go = nil
	slot0.animator = nil
end

return slot0
