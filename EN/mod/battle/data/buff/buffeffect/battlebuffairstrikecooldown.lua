local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffAirStrikeCoolDown = class("BattleBuffAirStrikeCoolDown", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffAirStrikeCoolDown.__name = "BattleBuffAirStrikeCoolDown"
slot1_0 = slot0_0.Battle.BattleBuffAirStrikeCoolDown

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
		slot2 = slot1:GetAirAssistQueue():GetQueueHead()

		if slot2 then
			slot2:QuickCoolDown()
		end
	end
end
