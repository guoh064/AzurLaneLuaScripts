local slot0, slot1, slot2, slot3_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleEvent
slot2 = slot0.Battle.BattleConfig
slot3_0 = class("BattleSkillOverrideAutoPilot", slot0.Battle.BattleSkillEffect)
slot0.Battle.BattleSkillOverrideAutoPilot = slot3_0
slot3_0.__name = "BattleSkillOverrideAutoPilot"

slot3_0.Ctor = function(slot0, slot1, slot2)
	slot3_0.super.Ctor(slot0, slot1, slot2)

	slot0._AIID = slot0._tempData.arg_list.ai_id
end

slot3_0.DoDataEffect = function(slot0, slot1)
	local slot2
	slot2 = slot1:GetFleetVO()

	if not slot2 then
		return
	end

	slot2:OverrideJoyStickAutoBot(slot0._AIID)
end

slot3_0.DataEffectWithoutTarget = function(slot0, slot1)
	slot0:DoDataEffect(slot1)
end
