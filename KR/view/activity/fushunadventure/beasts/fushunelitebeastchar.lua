local slot0_0
slot0_0 = class("FushunEliteBeastChar", import(".FushunBeastChar"))

slot0_0.Hurt = function(slot0_1, slot1)
	if slot0_1:IsDeath() or slot0_1:IsEscape() then
		return
	end

	slot0_1.animatorEvent:SetEndEvent(nil)
	slot0_1.animatorEvent:SetEndEvent(function ()
		slot0_1:Unfreeze()
	end)
	slot0_1:Freeze()
	slot0_1:UpdateHp(slot0_1.hp - slot1)
	slot0_1.animator:SetTrigger("damage")
end

slot0_0.UpdateHp = function(slot0, slot1)
	slot0_0.super.UpdateHp(slot0, slot1)
	slot0.animator:SetInteger("hp", slot0.hp)
end

return slot0_0
