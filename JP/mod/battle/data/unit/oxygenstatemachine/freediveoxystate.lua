local slot0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0 = ys
slot1_0 = slot0.Battle.BattleConst
slot2_0 = slot0.Battle.BattleAttr
slot0.Battle.FreeDiveOxyState = class("FreeDiveOxyState", slot0.Battle.IOxyState)
slot0.Battle.FreeDiveOxyState.__name = "FreeDiveOxyState"
slot3_0 = slot0.Battle.FreeDiveOxyState

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.GetWeaponUseableList = function(slot0)
	return {
		slot1_0.OXY_STATE.DIVE
	}
end

slot3_0.UpdateCldData = function(slot0, slot1, slot2)
	local slot4
	slot4 = slot0:GetDiveState()
	slot1:GetCldData().Surface = slot4

	if slot2:GetDiveState() ~= slot4 then
		slot2_0.UnitCldImmune(slot1)
	end
end

slot3_0.GetDiveState = function(slot0)
	return slot1_0.OXY_STATE.DIVE
end

slot3_0.GetBubbleFlag = function(slot0)
	return true
end

slot3_0.DoUpdateOxy = function(slot0, slot1)
	slot1:OxyConsume()
end

slot3_0.IsVisible = function(slot0)
	return false
end

slot3_0.GetBarVisible = function(slot0)
	return true
end

slot3_0.RunMode = function(slot0)
	return true
end
