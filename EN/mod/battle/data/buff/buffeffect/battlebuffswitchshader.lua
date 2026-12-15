local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleBuffSwitchShader = class("BattleBuffSwitchShader", slot0.Battle.BattleBuffEffect)
slot0.Battle.BattleBuffSwitchShader.__name = "BattleBuffSwitchShader"
slot1_0 = slot0.Battle.BattleBuffSwitchShader

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	slot0._shader = slot0._tempData.arg_list.shader
	slot0._invisible = slot0._tempData.arg_list.invisible or 0.7
end

slot1_0.onAttach = function(slot0, slot1, slot2, slot3)
	slot1:SwitchShader(slot0._shader, nil, {
		invisible = slot0._invisible
	})
end

slot1_0.onRemove = function(slot0, slot1, slot2, slot3)
	slot1:SwitchShader("COLORED_ALPHA")
end
