local slot0_0, slot1_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleCardPuzzleFleetBuffAddBuff", slot0_0.Battle.BattleFleetBuffEffect)
slot0_0.Battle.BattleCardPuzzleFleetBuffAddBuff = slot1_0
slot1_0.__name = "BattleCardPuzzleFleetBuffAddBuff"

slot1_0.Ctor = function(slot0, slot1)
	slot0._tempData = Clone(slot1)

	slot0:SetActive()
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot1_0.super.SetArgs(slot0, slot1, slot2)

	slot0._buffID = slot0._tempData.arg_list.buff_id
	slot0._targetFilter = slot0._tempData.arg_list.target
	slot0._targetParam = slot0._tempData.arg_list.target_param
	slot0._caster = slot0_0.Battle.BattleTargetChoise.TargetFleetIndex(nil, {
		fleetPos = slot0._tempData.arg_list.caster or TeamType.TeamPos.LEADER
	})[1]
end

slot1_0.onTrigger = function(slot0)
	local slot1, slot2
	slot1 = {}
	slot2 = slot0._targetParam

	for slot6, slot7 in ipairs(slot0._targetFilter) do
		slot1 = slot0_0.Battle.BattleTargetChoise[slot7](slot0._caster, slot2, slot1)
	end

	for slot6, slot7 in ipairs(slot1) do
		slot7:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0._buffID))
	end
end
