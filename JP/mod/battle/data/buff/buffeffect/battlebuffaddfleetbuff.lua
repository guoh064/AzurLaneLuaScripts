local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = class("BattleBuffAddFleetBuff", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffAddFleetBuff = slot2_0
slot2_0.__name = "BattleBuffAddFleetBuff"

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)
end

slot2_0.SetArgs = function(slot0, slot1, slot2)
	slot0._level = slot2:GetLv()
	slot0._fleetBuffID = slot0._tempData.arg_list.fleet_buff_id
end

slot2_0.onAttach = function(slot0, slot1, slot2)
	if slot1:GetUnitType() ~= slot1_0.UnitType.PLAYER_UNIT then
		return
	end

	slot1:GetFleetVO():AttachFleetBuff(slot0_0.Battle.BattleFleetBuffUnit.New(slot0._fleetBuffID))
end

slot2_0.onRemove = function(slot0, slot1, slot2)
	if slot1:GetUnitType() ~= slot1_0.UnitType.PLAYER_UNIT then
		return
	end

	slot1:GetFleetVO():RemoveFleetBuff(slot0._fleetBuffID)
end
