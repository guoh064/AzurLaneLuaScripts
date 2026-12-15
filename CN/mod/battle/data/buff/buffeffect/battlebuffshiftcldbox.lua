local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffShiftCLDBox = class("BattleBuffShiftCLDBox", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffShiftCLDBox.__name = "BattleBuffShiftCLDBox"
slot1_0 = slot0.Battle.BattleBuffShiftCLDBox

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._cldBox = slot0._tempData.arg_list.cld_box
	slot0._cldOffset = slot0._tempData.arg_list.cld_offset or {
		0,
		0,
		0
	}
end

slot1_0.GetEffectType = function(slot0)
	return slot1_0.FX_TYPE
end

slot1_0.onAttach = function(slot0, slot1, slot2)
	slot1:ShiftCldComponent(slot0._cldBox, slot0._cldOffset)
end

slot1_0.onRemove = function(slot0, slot1, slot2)
	slot1:ResetCldComponent()
end
