local slot2, slot0_0, slot1_0, slot3_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleConfig
slot3_0 = class("BattleEnvironmentBehaviourPlayFX", slot0_0.Battle.BattleEnvironmentBehaviour)
slot0_0.Battle.BattleEnvironmentBehaviourPlayFX = slot3_0
slot3_0.__name = "BattleEnvironmentBehaviourPlayFX"

slot3_0.Ctor = function(slot0)
	slot3_0.super.Ctor(slot0)
end

slot3_0.SetTemplate = function(slot0, slot1)
	slot3_0.super.SetTemplate(slot0, slot1)

	slot0._FXID = slot0._tmpData.FX_ID
	slot0._offset = slot0._tmpData.offset and Vector3(unpack(slot0._tmpData.offset)) or Vector3.zero
end

slot3_0.doBehaviour = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = 1

	if slot0._tmpData.scaleRate then
		slot2 = slot0._unit:GetAOEData()
		slot3 = slot2:GetAreaType()
		slot4 = nil

		if slot3 == slot1_0.AreaType.CUBE then
			slot4 = slot2:GetWidth()
		elseif slot3 == slot1_0.AreaType.COLUMN then
			slot4 = slot2:GetRange()
		end

		slot1 = slot0._tmpData.scaleRate * slot4
	elseif slot0._tmpData.scale then
		slot1 = slot0._tmpData.scale
	end

	slot0_0.Battle.BattleDataProxy.GetInstance():SpawnEffect(slot0._FXID, slot0._unit:GetAOEData():GetPosition() + slot0._offset, slot1)
	slot3_0.super.doBehaviour(slot0)
end
