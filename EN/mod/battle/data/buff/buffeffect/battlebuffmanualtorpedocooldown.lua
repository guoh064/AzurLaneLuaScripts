local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffManualTorpedoCoolDown = class("BattleBuffManualTorpedoCoolDown", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffManualTorpedoCoolDown.__name = "BattleBuffManualTorpedoCoolDown"
slot1_0 = slot0_0.Battle.BattleBuffManualTorpedoCoolDown

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._rant = slot0._tempData.arg_list.rant or 10000
end

slot1_0.onTrigger = function(slot0, slot1)
	local slot2
	slot1_0.super.onTrigger(slot0, slot1, buff, attach)

	if slot0_0.Battle.BattleFormulas.IsHappen(slot0._rant) then
		slot2 = slot1:GetTorpedoQueue():GetQueueHead()

		if slot2 then
			slot2:QuickCoolDown()
		end
	end
end
