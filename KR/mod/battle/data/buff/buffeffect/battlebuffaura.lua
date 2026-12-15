local slot3, slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = class("BattleBuffAura", slot0_0.Battle.BattleBuffEffect)
slot0_0.Battle.BattleBuffAura = slot1_0
slot1_0.__name = "BattleBuffAura"
slot2_0 = slot0_0.Battle.BattleConst
slot3 = slot0_0.Battle.BattleConfig

slot1_0.Ctor = function(slot0, slot1)
	slot1_0.super.Ctor(slot0, slot1)
end

slot1_0.SetArgs = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot8
	slot0._buffLevel = slot2:GetLv()
	slot3 = slot0._tempData.arg_list
	slot0._auraRange = slot3.cld_data.box.range
	slot0._buffID = slot3.buff_id
	slot0._friendly = slot3.friendly_fire or false
	slot4, slot5, slot6 = slot0:getAreaCldFunc(slot1)
	slot0._aura = slot0_0.Battle.BattleDataProxy.GetInstance():SpawnLastingColumnArea(slot2_0.AOEField.SURFACE, slot1:GetIFF(), slot1:GetPosition(), slot0._auraRange, 0, slot4, slot5, slot0._friendly, nil, slot6, false)
	slot0._angle = slot3.cld_data.angle

	if slot0._angle then
		slot0._aura:SetSectorAngle(slot0._angle, slot1:GetDirection())
	end

	slot8 = slot0_0.Battle.BattleAOEMobilizedComponent.New(slot0._aura)

	slot8:SetReferenceUnit(slot1)
	slot8:ConfigData(slot8.FOLLOW)
end

slot1_0.getAreaCldFunc = function(slot0_1, slot1_1)
	return function (slot0)
		local slot1
		slot1 = slot0_1:getTargetList(slot1_1, {
			"TargetEntityUnit"
		})

		for slot5, slot6 in ipairs(slot0) do
			if slot6.Active then
				for slot10, slot11 in ipairs(slot1) do
					if slot11:GetUniqueID() == slot6.UID then
						slot11:AddBuff(slot0_0.Battle.BattleBuffUnit.New(slot0_1._buffID, slot0_1._buffLevel, slot0_1._caster), true)

						break
					end
				end
			end
		end
	end, function (slot0)
		if slot0.Active then
			for slot5, slot6 in ipairs(slot0_1:getTargetList(slot1_1, {
				"TargetEntityUnit"
			})) do
				if slot6:GetUniqueID() == slot0.UID then
					slot6:RemoveBuff(slot0_1._buffID, true)

					break
				end
			end
		end
	end, function (slot0)
		if slot0.Active then
			for slot5, slot6 in ipairs(slot0_1:getTargetList(slot1_1, {
				"TargetEntityUnit"
			})) do
				if slot6:GetUniqueID() == slot0.UID then
					slot6:RemoveBuff(slot0_1._buffID, true)

					break
				end
			end
		end
	end
end

slot1_0.Clear = function(slot0)
	slot0._aura:SetActiveFlag(false)

	slot0._aura = nil

	slot1_0.super.Clear(slot0)
end
