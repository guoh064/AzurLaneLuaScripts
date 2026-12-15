local slot0_0
ys = ys or {}
slot0_0 = ys
slot0_0.Battle.BattleBuffLink = class("BattleBuffLink", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffLink.__name = "BattleBuffLink"

slot0_0.Battle.BattleBuffLink.Ctor = function(slot0, slot1)
	slot0_0.Battle.BattleBuffLink.super.Ctor(slot0, slot1)
end

slot0_0.Battle.BattleBuffLink.SetArgs = function(slot0, slot1, slot2)
	slot0._target = slot0._tempData.arg_list.target
	slot0._buff_id = slot0._tempData.arg_list.buff_id
end

slot0_0.Battle.BattleBuffLink.Trigger = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot11
	slot5 = slot0:getTargetList(slot2, slot0._target, slot0._tempData.arg_list)

	if slot5 then
		for slot9, slot10 in ipairs(slot5) do
			slot11 = slot10:GetBuff(slot0._buff_id)

			if slot11 then
				slot11:onTrigger(slot1, slot10, slot4)
			end
		end
	end
end
