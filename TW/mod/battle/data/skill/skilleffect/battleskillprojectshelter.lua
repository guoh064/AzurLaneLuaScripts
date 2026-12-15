local slot0_0, slot1_0, slot2_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleEvent
slot2_0 = slot0_0.Battle.BattleConfig
slot3_0 = class("BattleSkillProjectShelter", slot0_0.Battle.BattleSkillEffect)
slot0_0.Battle.BattleSkillProjectShelter = slot3_0
slot3_0.__name = "BattleSkillProjectShelter"

slot3_0.Ctor = function(slot0, slot1, slot2)
	slot3_0.super.Ctor(slot0, slot1, slot2)

	slot0._duration = slot0._tempData.arg_list.duration
	slot0._offset = slot0._tempData.arg_list.offset
	slot0._fxID = slot0._tempData.arg_list.effect
	slot0._box = slot0._tempData.arg_list.box
	slot0._count = slot0._tempData.arg_list.count
end

slot3_0.DoDataEffect = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot3 = slot2:SpawnShelter(slot0._box, slot0._duration)
	slot4 = slot1:GetIFF()

	if slot4 == slot2_0.FOE_CODE then
		slot0._offset[1] = slot0._offset[1] * -1
	end

	slot3:SetIFF(slot4)
	slot3:SetArgs(slot0._count, slot0._duration, slot0._box, slot1:GetPosition() + BuildVector3(slot0._offset), slot0._fxID)
	slot3:SetStartTimeStamp(pg.TimeMgr.GetInstance():GetCombatTime())
	slot2:DispatchEvent(slot0_0.Event.New(slot1_0.ADD_SHELTER, {
		shelter = slot3
	}))
end

slot3_0.DataEffectWithoutTarget = function(slot0, slot1)
	slot0:DoDataEffect(slot1)
end
