local slot1, slot2, slot0_0, slot3_0, slot4_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConst
slot2 = slot0_0.Battle.BattleFormulas
slot3_0 = slot0_0.Battle.BattleConst.AircraftUnitType
slot4_0 = slot0_0.Battle.BattleConst.CharacterUnitType
slot0_0.Battle.BattleShrapnelBulletFactory = singletonClass("BattleShrapnelBulletFactory", slot0_0.Battle.BattleBulletFactory)
slot0_0.Battle.BattleShrapnelBulletFactory.__name = "BattleShrapnelBulletFactory"
slot5_0 = slot0_0.Battle.BattleShrapnelBulletFactory
slot5_0.INHERIT_NONE = 0
slot5_0.INHERIT_ANGLE = 1
slot5_0.INHERIT_SPEED_NORMALIZE = 2
slot5_0.INHERIT_VELOCITY_TEMPLATE = 1
slot5_0.INHERIT_VELOCITY_CURRENT = 2
slot5_0.FRAGILE_DAMAGE_NOT_SPLIT = 1
slot5_0.FRAGILE_NOT_DAMAGE_NOT_SPLIT = 2

slot5_0.Ctor = function(slot0)
	slot5_0.super.Ctor(slot0)
end

slot5_0.MakeBullet = function(slot0)
	return slot0_0.Battle.BattleShrapnelBullet.New()
end

slot5_0.CreateBullet = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	slot2:SetOutRangeCallback(slot0.OutRangeFunc)

	slot6 = slot0:MakeBullet()

	slot6:SetFactory(slot0)
	slot6:SetBulletData(slot2)
	slot0:MakeModel(slot6, slot3, slot4, slot5)

	if slot4 and slot4 ~= "" then
		slot0:PlayFireFX(slot1, slot2, slot3, slot4, slot5, nil)
	end

	if not slot2:GetTemplate().extra_param.rangeAA then
		slot5_0.bulletSplit(slot6)
	end

	return slot6
end

slot5_0.onBulletHitFunc = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot13, slot14
	slot3 = slot5_0.GetDataProxy()
	slot4 = slot0:GetBulletData()
	slot5 = slot4:GetCurrentState()
	slot6 = slot4:GetTemplate()
	slot7 = slot6.extra_param.shrapnel
	slot8 = slot6.extra_param.fragile
	slot9 = slot6.extra_param.hitSplitOnly

	if not slot1 and slot9 then
		slot3:RemoveBulletUnit(slot4:GetUniqueID())

		return
	end

	if slot8 and slot1 then
		if slot8 == slot5_0.FRAGILE_DAMAGE_NOT_SPLIT then
			slot0_0.Battle.BattleCannonBulletFactory.onBulletHitFunc(slot0, slot1, slot2)
		elseif slot8 == slot5_0.FRAGILE_NOT_DAMAGE_NOT_SPLIT then
			slot3:RemoveBulletUnit(slot4:GetUniqueID())
		end

		return
	end

	if slot5 ~= slot4.STATE_SPLIT then
		if slot5 == slot4.STATE_SPIN then
			-- Nothing
		elseif slot5 == slot4.STATE_FINAL_SPLIT then
			return
		elseif slot4:GetPierceCount() > 0 then
			slot0_0.Battle.BattleCannonBulletFactory.onBulletHitFunc(slot0, slot1, slot2)

			return
		end
	end

	if slot1 ~= nil and slot2 ~= nil then
		slot10 = nil

		if table.contains(slot3_0, slot2) then
			slot10 = slot5_0.GetSceneMediator():GetAircraft(slot1)
		elseif table.contains(slot4_0, slot2) then
			slot10 = slot5_0.GetSceneMediator():GetCharacter(slot1)
		end

		slot12 = slot10:AddFX(slot0:GetFXID())

		if slot10:GetUnitData():GetIFF() == slot3:GetFoeCode() then
			slot13 = slot12.transform
			slot14 = slot13.localRotation
			slot13.localRotation = Vector3(slot14.x, 180, slot14.z)
		end
	end

	slot0_0.Battle.PlayBattleSFX(slot4:GetHitSFX())

	if slot6.extra_param.rangeAA then
		slot5_0.areaSplit(slot0)
	else
		slot5_0.bulletSplit(slot0, true)
	end
end

slot5_0.areaSplit = function(slot0)
	local slot1, slot2
	slot1 = slot5_0.GetDataProxy()
	slot2 = slot0:GetBulletData()

	slot2:GetWeapon():DoAreaSplit(slot2)
	slot1:RemoveBulletUnit(slot2:GetUniqueID())
end

slot5_0.bulletSplit = function(slot0_1, slot1)
	local slot4, slot5, slot9, slot14, slot2_1, slot3_1, slot6_1, slot7_1, slot8_1
	slot2_1 = slot0_1:GetBulletData()
	slot3_1 = slot5_0.GetDataProxy()
	slot4 = slot2_1:GetTemplate()
	slot5 = slot4.extra_param.shrapnel
	slot6_1 = slot2_1:GetSrcHost()
	slot7_1 = slot2_1:GetWeapon()

	if slot4.extra_param.FXID ~= nil then
		local slot13_1
		slot8_1, slot9 = slot5_0.GetFXPool():GetFX(slot4.extra_param.FXID)
		slot13_1 = slot9:Add(slot0_1:GetPosition())

		pg.EffectMgr.GetInstance():PlayBattleEffect(slot8_1, slot13_1, true)
	end

	slot8_1 = nil
	slot8_1 = slot2_1:GetSpeed().x > 0 and 0 or 180

	for slot12, slot13_1 in ipairs(slot5) do
		if slot1 ~= slot13_1.initialSplit then
			local slot15_1, slot17_1, slot18_1, slot19_1, slot20_1, slot22_1
			slot14 = slot13_1.barrage_ID
			slot15_1 = slot13_1.bullet_ID
			slot17_1 = slot13_1.inheritAngle
			slot18_1 = slot13_1.inheritSpeed
			slot19_1 = slot13_1.reaim
			slot20_1 = slot13_1.rotateOffset
			slot22_1 = nil
			slot22_1 = slot0_0.Battle[slot13_1.emitterType or slot0_0.Battle.BattleWeaponUnit.EMITTER_SHOTGUN].New(function (slot0, slot1, slot2, slot3)
				local slot4, slot5, slot6, slot7, slot8, slot9
				slot4 = slot3_1:CreateBulletUnit(slot15_1, slot6_1, slot7_1, Vector3.zero)

				slot4:OverrideCorrectedDMG(slot13_1.damage)
				slot4:SetOffsetPriority(slot3)

				if slot20_1 then
					slot5 = math.sqrt(slot0 * slot0 + slot1 * slot1)
					slot7 = math.rad(slot2_1:GetYAngle())
					slot8 = math.atan2(slot1, slot0) + slot7
					slot9 = math.abs(math.cos(slot7))
					slot0 = slot5 * math.cos(slot8) * (0.5 + 0.5 * slot9)
					slot1 = slot5 * math.sin(slot8) * (2 - slot9)
				end

				slot4:SetShiftInfo(slot0, slot1)

				slot5 = slot8_1

				if slot17_1 == slot5_0.INHERIT_ANGLE then
					slot5 = slot2_1:GetYAngle()
				elseif slot17_1 == slot5_0.INHERIT_SPEED_NORMALIZE then
					slot5 = slot2_1:GetCurrentYAngle()
				end

				if slot19_1 then
					slot6 = nil
					slot7 = slot2_1:GetWeapon():GetHost()

					if type(slot19_1) == "table" and slot7 then
						slot8 = slot13_1.reaimParam
						slot9 = nil

						for slot13, slot14 in ipairs(slot19_1) do
							slot9 = slot0_0.Battle.BattleTargetChoise[slot14](slot7, slot8, slot9)
						end

						slot6 = slot9[1]
					else
						slot6 = slot0_0.Battle.BattleTargetChoise.TargetHarmNearest(slot2_1)[1]
					end

					if slot6 == nil then
						slot4:SetRotateInfo(nil, slot5, slot2)
					else
						slot4:SetRotateInfo(slot6:GetBeenAimedPosition(), slot5, slot2)
					end
				else
					slot4:SetRotateInfo(nil, slot5, slot2)
				end

				if slot18_1 == slot5_0.INHERIT_VELOCITY_TEMPLATE then
					slot4:ResetVelocity(slot2_1:GetVelocity())
				elseif slot18_1 == slot5_0.INHERIT_VELOCITY_CURRENT then
					slot4:InheritSpeed(slot2_1:GetSpeed())
				end

				slot5_0.GetFactoryList()[slot4:GetTemplate().type]:CreateBullet(slot0_1:GetTf(), slot4, slot0_1:GetPosition())
			end, function ()
				slot22_1:Destroy()
				slot2_1:SplitFinishCount()

				if slot2_1:IsAllSplitFinish() then
					slot3_1:RemoveBulletUnit(slot2_1:GetUniqueID())
				end
			end, slot14)

			slot2_1:CacheChildEimtter(slot22_1)
			slot22_1:Ready()
			slot22_1:Fire(nil, slot7_1:GetDirection(), slot0_0.Battle.BattleDataFunction.GetBarrageTmpDataFromID(slot14).angle)
		end
	end

	if slot1 then
		slot2_1:ChangeShrapnelState(slot0_0.Battle.BattleShrapnelBulletUnit.STATE_FINAL_SPLIT)
	end
end

slot5_0.onBulletMissFunc = function(slot0)
end

slot5_0.MakeModel = function(slot0, slot1_1, slot2, slot3, slot4)
	local slot5
	slot5 = slot1_1:GetBulletData()

	if not slot0:GetBulletPool():InstBullet(slot1_1:GetModleID(), function (slot0)
		slot1_1:AddModel(slot0)
	end) then
		slot1_1:AddTempModel(slot0:GetTempGOPool():GetObject())
	end

	slot1_1:SetSpawn(slot2)
	slot1_1:SetFXFunc(slot0.onBulletHitFunc, slot0.onBulletMissFunc)
	slot0:GetSceneMediator():AddBullet(slot1_1)
end

slot5_0.OutRangeFunc = function(slot0)
	if slot0:IsOutRange() then
		slot0:ChangeShrapnelState(slot0_0.Battle.BattleShrapnelBulletUnit.STATE_SPIN)
	else
		slot0:ChangeShrapnelState(slot0_0.Battle.BattleShrapnelBulletUnit.STATE_SPLIT)
	end
end
