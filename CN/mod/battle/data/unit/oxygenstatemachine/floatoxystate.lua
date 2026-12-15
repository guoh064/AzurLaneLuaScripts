local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2_0 = slot0_0.Battle.BattleAttr
slot0_0.Battle.FloatOxyState = class("FloatOxyState", slot0_0.Battle.IOxyState)
slot0_0.Battle.FloatOxyState.__name = "FloatOxyState"
slot3_0 = slot0_0.Battle.FloatOxyState

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.GetWeaponUseableList = function(slot0)
	return {
		slot1_0.OXY_STATE.DIVE,
		slot1_0.OXY_STATE.FLOAT
	}
end

slot3_0.UpdateCldData = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0:GetDiveState()
	slot1:GetCldData().Surface = slot4

	if slot2:GetDiveState() ~= slot4 then
		slot2_0.UnitCldEnable(slot1)
	end
end

slot3_0.GetDiveState = function(slot0)
	return slot1_0.OXY_STATE.FLOAT
end

slot3_0.GetBubbleFlag = function(slot0)
	return false
end

slot3_0.DoUpdateOxy = function(slot0, slot1)
	slot1:OxyRecover(slot0_0.Battle.OxyState.STATE_FLOAT)
end

slot3_0.IsVisible = function(slot0)
	return true
end

slot3_0.GetBarVisible = function(slot0)
	return false
end

slot3_0.RunMode = function(slot0)
	return false
end

slot3_0.UpdateDive = function(slot0)
	return true
end
