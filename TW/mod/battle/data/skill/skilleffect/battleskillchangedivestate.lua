local slot0, slot1_0
ys = ys or {}
slot0 = ys
slot0.Battle.BattleSkillChangeDiveState = class("BattleSkillChangeDiveState", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillChangeDiveState.__name = "BattleSkillChangeDiveState"
slot1_0 = slot0.Battle.BattleSkillChangeDiveState

slot1_0.Ctor = function(slot0, slot1, slot2)
	slot1_0.super.Ctor(slot0, slot1, slot2)

	slot0._state = slot0._tempData.arg_list.state
	slot0._expose = slot0._tempData.arg_list.expose
end

slot1_0.DoDataEffect = function(slot0, slot1, slot2)
	local slot3
	if slot2:IsAlive() then
		slot3 = slot2:GetOxyState()
		slot3 = slot3 or slot2:InitOxygen()

		slot2:ChangeOxygenState(slot0._state)
		slot3:SetForceExpose(slot0._expose)
	end
end
