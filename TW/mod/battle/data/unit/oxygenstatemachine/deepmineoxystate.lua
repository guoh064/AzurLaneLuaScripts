local slot0, slot2, slot1_0, slot3_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConst
slot2 = slot0.Battle.BattleAttr
slot0.Battle.DeepMineOxyState = class("DeepMineOxyState", slot0.Battle.IOxyState)
slot0.Battle.DeepMineOxyState.__name = "DeepMineOxyState"
slot3_0 = slot0.Battle.DeepMineOxyState

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.UpdateCldData = function(slot0, slot1, slot2)
	slot1:GetCldData().Surface = slot0:GetDiveState()
end

slot3_0.GetWeaponUseableList = function(slot0)
	return {
		slot1_0.OXY_STATE.DIVE
	}
end

slot3_0.UpdateCldData = function(slot0, slot1)
end

slot3_0.GetDiveState = function(slot0)
	return slot1_0.OXY_STATE.DIVE
end

slot3_0.GetBubbleFlag = function(slot0)
	return false
end

slot3_0.IsVisible = function(slot0)
	return false
end

slot3_0.GetBarVisible = function(slot0)
	return true
end

slot3_0.RunMode = function(slot0)
	return false
end
