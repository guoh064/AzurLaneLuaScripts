local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = slot0_0.Battle.BattleConfig
slot3_0 = slot0_0.Battle.BattleAttr
slot0_0.Battle.BattleBuffSmokeAimBias = class("BattleBuffSmokeAimBias", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffSmokeAimBias.__name = "BattleBuffSmokeAimBias"
slot4_0 = slot0_0.Battle.BattleBuffSmokeAimBias
slot5_0 = slot0_0.Battle.BattleAttr
slot4_0.ATTR_SMOKE = "smoke_aim_bias"

slot4_0.Ctor = function(slot0, slot1)
	slot4_0.super.Ctor(slot0, slot1)
end

slot4_0.SetArgs = function(slot0, slot1, slot2)
end

slot4_0.onAttach = function(slot0, slot1, slot2)
	local slot3
	slot5_0.SetCurrent(slot1, slot4_0.ATTR_SMOKE, 1)
	slot1_0.AttachSmoke(slot1)

	if BATTLE_ENEMY_AIMBIAS_RANGE then
		slot3 = slot0_0.Battle.BattleDataProxy.GetInstance()

		slot3:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.ADD_AIM_BIAS, {
			aimBias = slot1:GetAimBias()
		}))
	end
end

slot4_0.onUpdate = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot7, slot12, slot15
	slot4 = {
		[slot2_0.FRIENDLY_CODE] = 0,
		[slot2_0.FOE_CODE] = 0
	}
	slot5 = {
		[slot2_0.FRIENDLY_CODE] = 0,
		[slot2_0.FOE_CODE] = 0
	}

	for slot10, slot11 in pairs(slot0_0.Battle.BattleDataProxy.GetInstance():GetUnitList()) do
		slot12 = slot11:GetIFF()
		slot15 = slot3_0.GetCurrent(slot11, "aimBiasExtraACC")
		slot4[slot12] = math.max(slot4[slot12], slot3_0.GetCurrent(slot11, "attackRating"))
		slot5[slot12] = slot5[slot12] + slot15
	end

	slot7 = slot1:GetAimBias()

	slot7:SetDecayFactor(slot4[slot2_0.FRIENDLY_CODE], slot5[slot2_0.FRIENDLY_CODE])
	slot7:Update(slot3.timeStamp)
end

slot4_0.onRemove = function(slot0, slot1, slot2)
	local slot3
	if BATTLE_ENEMY_AIMBIAS_RANGE then
		slot3 = slot0_0.Battle.BattleDataProxy.GetInstance()

		slot3:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleEvent.REMOVE_AIM_BIAS, {
			aimBias = slot1:GetAimBias()
		}))
	end

	slot5_0.SetCurrent(slot1, slot4_0.ATTR_SMOKE, 0)
	slot1:ExitSmokeArea()
end
