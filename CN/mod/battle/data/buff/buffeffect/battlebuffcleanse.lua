local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot1_0 = class("BattleBuffCleanse", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffCleanse = slot1_0
slot1_0.__name = "BattleBuffCleanse"

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._buffIDList = slot0._tempData.arg_list.buff_id_list
	slot0._check_target = slot0._tempData.arg_list.check_target
	slot0._minTargetNumber = slot0._tempData.arg_list.minTargetNumber or 0
	slot0._maxTargetNumber = slot0._tempData.arg_list.maxTargetNumber or 10000
end

slot1_0.onTrigger = function(slot0, slot1, slot2, slot3)
	local slot5
	slot1_0.super.onTrigger(slot0, slot1, slot2, slot3)

	if slot0._check_target then
		slot5 = #slot0:getTargetList(slot1, slot0._check_target, slot0._tempData.arg_list, slot3)

		if slot0._minTargetNumber <= slot5 and slot5 <= slot0._maxTargetNumber then
			for slot9, slot10 in ipairs(slot0._buffIDList) do
				slot1:RemoveBuff(slot10)
			end
		end
	else
		for slot7, slot8 in ipairs(slot0._buffIDList) do
			slot1:RemoveBuff(slot8)
		end
	end
end
