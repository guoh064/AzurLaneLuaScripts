local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleConst
slot0_0.Battle.BattleFleetBuffBlindAura = class("BattleFleetBuffBlindAura", slot0_0.Battle.BattleFleetBuffEffect)
slot0_0.Battle.BattleFleetBuffBlindAura.__name = "BattleFleetBuffBlindAura"
slot2_0 = slot0_0.Battle.BattleFleetBuffBlindAura

slot2_0.Ctor = function(slot0, slot1)
	slot2_0.super.Ctor(slot0, slot1)
end

slot2_0.SetArgs = function(slot0_1, slot1_1, slot2)
	local slot3_1
	slot3_1 = slot0_1._tempData.arg_list.target
	slot0_1._aura = slot0_0.Battle.BattleDataProxy.GetInstance():SpawnLastingCubeArea(slot1_0.AOEField.SURFACE, slot1_1:GetIFF(), Vector3(-55, 0, 55), 180, 70, 0, function (slot0)
		local slot1
		slot1 = slot0_1:getTargetList(slot1_1, slot3_1, slot0_1._tempData.arg_list)

		for slot5, slot6 in ipairs(slot0) do
			if slot6.Active then
				for slot10, slot11 in ipairs(slot1) do
					if slot11:GetUniqueID() == slot6.UID then
						slot11:SetBlindInvisible(true)

						break
					end
				end
			end
		end
	end, function (slot0)
		local slot5
		if slot0.Active then
			slot5 = slot0_1._tempData.arg_list

			for slot5, slot6 in ipairs(slot0_1:getTargetList(slot1_1, slot3_1, slot5)) do
				if slot6:GetUniqueID() == slot0.UID then
					slot6:SetBlindInvisible(false)

					break
				end
			end
		end
	end, false)
end

slot2_0.Clear = function(slot0)
	slot0._aura:SetActiveFlag(false)

	slot0._aura = nil

	slot2_0.super.Clear(slot0)
end
