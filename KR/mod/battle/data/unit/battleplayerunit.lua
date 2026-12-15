local slot2, slot0_0, slot1_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2 = slot0_0.Battle.BattleFormulas
slot3_0 = slot0_0.Battle.BattleAttr
slot4_0 = slot0_0.Battle.BattleConst
slot5_0 = slot4_0.EquipmentType
slot6_0 = slot0_0.Battle.BattleConfig
slot0_0.Battle.BattlePlayerUnit = class("BattlePlayerUnit", slot0_0.Battle.BattleUnit)
slot0_0.Battle.BattlePlayerUnit.__name = "BattlePlayerUnit"
slot7_0 = slot0_0.Battle.BattlePlayerUnit

slot7_0.Ctor = function(slot0, slot1, slot2)
	slot7_0.super.Ctor(slot0, slot1, slot2)

	slot0._type = slot4_0.UnitType.PLAYER_UNIT
end

slot7_0.Retreat = function(slot0)
	slot7_0.super.Retreat(slot0)
	slot0:SetDeathReason(slot4_0.UnitDeathReason.LEAVE)
	slot0:DeacActionClear()
	slot0._battleProxy:ShutdownPlayerUnit(slot0:GetUniqueID())
	slot0._battleProxy:KillUnit(slot0:GetUniqueID())
end

slot7_0.DeadActionEvent = function(slot0)
	slot0:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.WILL_DIE, {}))
	slot0:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.SHUT_DOWN_PLAYER, {}))
	slot0._unitState:ChangeState(slot0_0.Battle.UnitState.STATE_DEAD)
end

slot7_0.IsSpectre = function(slot0)
	local slot1, slot2
	slot1 = nil
	slot2 = slot0_0.Battle.BattleBuffSetBattleUnitType.ATTR_KEY
	slot1 = (slot0:GetAttr()[slot2] == nil or slot0:GetAttrByName(slot2)) and slot6_0.PLAYER_DEFAULT

	return slot1 <= slot6_0.SPECTRE_UNIT_TYPE, slot1
end

slot7_0.InitCurrentHP = function(slot0, slot1)
	slot0:SetCurrentHP(math.ceil(slot0:GetMaxHP() * slot1))
	slot0:TriggerBuff(slot4_0.BuffEffectType.ON_HP_RATIO_UPDATE, {})
end

slot7_0.SetSkinId = function(slot0, slot1)
	slot0._skinId = slot1
end

slot7_0.GetSkinID = function(slot0)
	return slot0._skinId
end

slot7_0.GetDefaultSkinID = function(slot0)
	return slot0._tmpData.skin_id
end

slot7_0.ActionKeyOffsetUseable = function(slot0)
	return slot0._skinData.spine_action_offset
end

slot7_0.GetShipName = function(slot0)
	return slot0._shipName or slot0._tmpData.name
end

slot7_0.SetShipName = function(slot0, slot1)
	slot0._shipName = slot1
end

slot7_0.SetTemplate = function(slot0, slot1, slot2, slot3)
	slot7_0.super.SetTemplate(slot0, slot1)

	slot0._tmpData = slot1_0.GetPlayerShipTmpDataFromID(slot0._tmpID)

	slot0:configWeaponQueueParallel()
	slot0:overrideWeaponInfo()
	slot0:overrideSkin(slot0._skinId, true)
	slot0:InitCldComponent()

	slot2.armorType = slot0._tmpData.armor_type
	slot2.scale = slot0._tmpData.scale

	slot0:setAttrFromOutBattle(slot2, slot3)
	slot3_0.InitDOTAttr(slot0._attr, slot0._tmpData)

	slot0._personality = slot1_0.GetShipPersonality(2)

	for slot7, slot8 in ipairs(slot0._tmpData.tag_list) do
		slot0:AddLabelTag(slot8)
	end

	slot0:setStandardLabelTag()
end

slot7_0.overrideSkin = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1._skinData = slot1_0.GetPlayerShipSkinDataFromID(slot1)
	slot3 = {
		"prefab",
		"fx_container",
		"bound_bone",
		"smoke",
		"painting_hx"
	}

	if slot2 then
		slot3[#slot3 + 1] = "painting"
	end

	_.each(slot3, function (slot0)
		slot0_1._tmpData[slot0] = slot0_1._skinData[slot0]
	end)
end

slot7_0.overrideWeaponInfo = function(slot0, slot1, slot2)
	if slot0._overrideBaseInfo then
		slot0._tmpData.base_list = slot0._overrideBaseInfo
	end

	if slot0._overridePreloadInfo then
		slot0._tmpData.preload_count = slot0._overridePreloadInfo
	end
end

slot7_0.SetWeaponInfo = function(slot0, slot1, slot2)
	slot0._overrideBaseInfo = slot1
	slot0._overridePreloadInfo = slot2
end

slot7_0.SetRarity = function(slot0, slot1)
	slot0._rarity = slot1
end

slot7_0.SetIntimacy = function(slot0, slot1)
	slot0._intimacy = slot1
end

slot7_0.setWeapon = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot8, slot9, slot10, slot13, slot14, slot21, slot3_1
	slot2 = slot0_1._tmpData.default_equip_list
	slot3_1 = slot0_1._tmpData.base_list
	slot4 = slot0_1._proficiencyList
	slot5 = slot0_1._tmpData.preload_count

	for slot9_1, slot10_1 in ipairs(slot1) do
		if slot10_1 and slot10_1.skin and slot10_1.skin ~= 0 and Equipment.IsOrbitSkin(slot10_1.skin) then
			slot0_1._orbitSkinIDList = slot0_1._orbitSkinIDList or {}

			table.insert(slot0_1._orbitSkinIDList, slot10_1.skin)
		end

		if slot9_1 <= Ship.WEAPON_COUNT then
			local slot11_1, slot12_1
			slot11_1 = slot4[slot9_1]
			slot12_1 = slot5[slot9_1]

			slot13 = function(slot0, slot1, slot2)
				local slot3, slot8, slot9
				slot3 = slot3_1[slot9_1]

				for slot7 = 1, slot3 do
					slot8 = slot0_1:AddWeapon(slot0, slot1, slot2, slot11_1, slot9_1)
					slot9 = slot8:GetTemplateData().type

					if slot7 <= slot12_1 and (slot9 == slot5_0.POINT_HIT_AND_LOCK or slot9 == slot5_0.MANUAL_MISSILE or slot9 == slot5_0.MANUAL_METEOR or slot9 == slot5_0.MANUAL_TORPEDO or slot9 == slot5_0.DISPOSABLE_TORPEDO) then
						slot8:SetModifyInitialCD()
					end

					if slot10_1.equipment then
						slot8:SetSrcEquipmentID(slot10_1.equipment.id)
					end
				end
			end

			if slot10_1.equipment and #slot10_1.equipment.weapon_id > 0 then
				for slot18, slot19 in ipairs(slot10_1.equipment.weapon_id) do
					slot21 = slot6_0.EQUIPMENT_ACTIVE_LIMITED_BY_TYPE[slot1_0.GetWeaponPropertyDataFromID(slot19).type]

					if (not slot21 or table.contains(slot21, slot0_1._tmpData.type)) and slot19 and slot19 ~= -1 then
						slot13(slot19, slot10_1.equipment.label, slot10_1.skin)
					end
				end
			else
				slot14 = slot2[slot9_1]

				slot13(slot14, slot1_0.GetWeaponDataFromID(slot14).label)
			end
		end
	end

	slot6 = #slot2

	for slot11, slot12 in ipairs(slot0_1._tmpData.fix_equip_list) do
		if slot12 and slot12 ~= -1 then
			slot0_1:AddWeapon(slot12, nil, nil, slot4[slot11 + slot6] or 1, slot11 + slot6):SetFixedFlag()
		end
	end

	if slot0_1:CanDoAntiSub() then
		slot8 = {}

		for slot12 = Ship.WEAPON_COUNT + 1, #slot1 do
			slot13 = slot1[slot12]

			if slot13 and slot13.equipment and #slot13.equipment.weapon_id > 0 then
				slot8[#slot8 + 1] = slot13.equipment.weapon_id[1]
			end
		end

		for slot12, slot13 in ipairs(slot0_1._tmpData.depth_charge_list) do
			slot8[#slot8 + 1] = slot13
		end

		slot9 = 20
		slot10 = 1

		for slot14, slot15 in ipairs(slot8) do
			slot0_1:AddAutoWeapon(slot1_0.CreateWeaponUnit(slot15, slot0_1, slot10, slot9))
		end
	end
end

slot7_0.SetPriorityWeaponSkin = function(slot0, slot1)
	if not slot0._priorityWeaponSkinID then
		slot0._priorityWeaponSkinID = slot1
	end
end

slot7_0.GetPriorityWeaponSkin = function(slot0)
	return slot0._priorityWeaponSkinID
end

slot7_0.AddWeapon = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	local slot7, slot8
	slot7 = slot1_0.CreateWeaponUnit(slot1, slot0, slot4, slot5)
	slot0._totalWeapon[#slot0._totalWeapon + 1] = slot7

	if slot2 then
		slot7:SetEquipmentLabel(slot2)
	end

	slot8 = slot7:GetTemplateData().type

	if slot8 == slot5_0.POINT_HIT_AND_LOCK or slot8 == slot5_0.MANUAL_METEOR or slot8 == slot5_0.MANUAL_MISSILE or slot8 == slot5_0.POINT_AIR_STRIKE then
		slot0._chargeList[#slot0._chargeList + 1] = slot7

		slot0._weaponQueue:AppendChargeWeapon(slot7)
	elseif slot8 == slot5_0.MANUAL_TORPEDO or slot8 == slot5_0.DISPOSABLE_TORPEDO or slot8 == slot5_0.MANUAL_AAMISSILE then
		slot0._manualTorpedoList[#slot0._manualTorpedoList + 1] = slot7

		slot0._weaponQueue:AppendManualTorpedo(slot7)
	elseif slot8 == slot5_0.STRIKE_AIRCRAFT then
		-- Nothing
	elseif slot8 == slot5_0.FLEET_ANTI_AIR then
		slot0:AddFleetAntiAirWeapon(slot7)
	elseif slot8 == slot5_0.FLEET_RANGE_ANTI_AIR then
		slot0:AddFleetRangeAntiAirWeapon(slot7)
	else
		slot0:AddAutoWeapon(slot7)
	end

	if slot8 == slot5_0.STRIKE_AIRCRAFT then
		slot0._hiveList[#slot0._hiveList + 1] = slot7
	end

	if slot8 == slot5_0.ANTI_AIR then
		slot0._AAList[#slot0._AAList + 1] = slot7
	end

	if slot3 and slot3 ~= 0 then
		slot7:SetSkinData(slot3)
		slot0:SetPriorityWeaponSkin(slot3)
	end

	return slot7
end

slot7_0.RemoveWeapon = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1_0.GetWeaponPropertyDataFromID(slot1).type
	slot3 = nil

	if slot2 == slot5_0.STRIKE_AIRCRAFT then
		for slot7, slot8 in ipairs(slot0._hiveList) do
			if slot8:GetWeaponId() == slot1 then
				slot3 = slot8

				table.remove(slot0._hiveList, slot7)

				break
			end
		end
	elseif slot2 ~= slot5_0.POINT_HIT_AND_LOCK and slot2 ~= slot5_0.MANUAL_METEOR then
		if slot2 == slot5_0.MANUAL_MISSILE then
			-- Nothing
		elseif slot2 == slot5_0.MANUAL_TORPEDO then
			for slot7, slot8 in ipairs(slot0._manualTorpedoList) do
				if slot8:GetWeaponId() == slot1 then
					slot3 = slot8

					table.remove(slot0._manualTorpedoList, slot7)
					slot0._weaponQueue:RemoveManualTorpedo(slot8)

					break
				end
			end
		elseif slot2 == slot5_0.FLEET_ANTI_AIR then
			for slot7, slot8 in ipairs(slot0._fleetAAList) do
				if slot8:GetWeaponId() == slot1 then
					slot0:RemoveFleetAntiAirWeapon(slot8)

					break
				end
			end
		else
			for slot7, slot8 in ipairs(slot0._autoWeaponList) do
				if slot8:GetWeaponId() == slot1 then
					slot3 = slot8

					slot3:Clear()
					slot0:RemoveAutoWeapon(slot3)

					break
				end
			end
		end
	end

	if slot3 then
		for slot7, slot8 in ipairs(slot0._totalWeapon) do
			if slot8 == slot3 then
				table.remove(slot0._totalWeapon, slot7)

				break
			end
		end
	end

	return slot3
end

slot7_0.RemoveWeaponByLabel = function(slot0, slot1)
	local slot2, slot3, slot8, slot14
	slot2 = nil

	for slot6, slot7 in ipairs(slot0._totalWeapon) do
		slot8 = true

		for slot12, slot13 in ipairs(slot1) do
			slot14 = slot7:GetEquipmentLabel()
			slot8 = slot8 and table.contains(slot14, slot13)
		end

		if slot8 then
			slot2 = slot7

			table.remove(slot0._totalWeapon, slot6)
		end
	end

	if not slot2 then
		return
	end

	slot3 = slot2:GetType()

	if slot3 == slot5_0.STRIKE_AIRCRAFT then
		for slot7, slot8 in ipairs(slot0._hiveList) do
			if slot2 == slot8 then
				table.remove(slot0._hiveList, slot7)

				break
			end
		end
	elseif slot3 ~= slot5_0.POINT_HIT_AND_LOCK and slot3 ~= slot5_0.MANUAL_METEOR then
		if slot3 == slot5_0.MANUAL_MISSILE then
			-- Nothing
		elseif slot3 == slot5_0.MANUAL_TORPEDO then
			for slot7, slot8 in ipairs(slot0._manualTorpedoList) do
				if slot2 == slot8 then
					table.remove(slot0._manualTorpedoList, slot7)
					slot0._weaponQueue:RemoveManualTorpedo(slot8)

					break
				end
			end
		elseif slot3 == slot5_0.FLEET_ANTI_AIR then
			for slot7, slot8 in ipairs(slot0._fleetAAList) do
				if slot2 == slot8 then
					slot0:RemoveFleetAntiAirWeapon(slot8)

					break
				end
			end
		elseif slot3 == slot5_0.INTERCEPT_AIRCRAFT then
			for slot7, slot8 in ipairs(slot0._autoWeaponList) do
				if slot2 == slot8 then
					slot0:RemoveAutoWeapon(slot2)

					break
				end
			end
		else
			for slot7, slot8 in ipairs(slot0._autoWeaponList) do
				if slot2 == slot8 then
					slot0:RemoveAutoWeapon(slot2)

					break
				end
			end
		end
	end

	return slot2
end

slot7_0.AddFleetAntiAirWeapon = function(slot0, slot1)
	slot0._fleetAAList[#slot0._fleetAAList + 1] = slot1

	if slot0._fleet and slot0._fleet:GetFleetAntiAirWeapon() then
		slot0._fleet:GetFleetAntiAirWeapon():FlushCrewUnit(slot0)
	end
end

slot7_0.RemoveFleetAntiAirWeapon = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._fleetAAList) do
		if slot6 == slot1 then
			table.remove(slot0._fleetAAList, slot5)

			return
		end
	end

	slot0._fleet:GetFleetAntiAirWeapon():FlushCrewUnit(slot0)
end

slot7_0.AddFleetRangeAntiAirWeapon = function(slot0, slot1)
	slot0._fleetRangeAAList[#slot0._fleetRangeAAList + 1] = slot1
end

slot7_0.RemoveFleetRangeAntiAirWeapon = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._fleetRangeAAList) do
		if slot6 == slot1 then
			table.remove(slot0._fleetRangeAAList, slot5)

			return
		end
	end
end

slot7_0.ShiftWeapon = function(slot0, slot1)
end

slot7_0.GetManualWeaponParallel = function(slot0)
	return slot0._tmpData.parallel_max
end

slot7_0.CeaseAllWeapon = function(slot0, slot1)
	if slot1 then
		for slot5, slot6 in ipairs(slot0._totalWeapon) do
			slot6:Cease()
		end

		for slot6, slot7 in pairs(slot0._buffList) do
			slot7:Interrupt()
		end
	end

	slot7_0.super.CeaseAllWeapon(slot0, slot1)
end

slot7_0.LeaderSetting = function(slot0)
	local slot2
	slot2 = slot1_0.GetWords(slot0:GetSkinID(), "hp_warning", slot0:GetIntimacy())

	if slot2 and slot2 ~= "" then
		slot0._warningValue = slot6_0.WARNING_HP_RATE * slot0:GetMaxHP()
	end
end

slot7_0.UpdateHP = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot7, slot8
	slot5 = slot7_0.super.UpdateHP(slot0, slot1, slot2, slot3, slot4)

	if slot0._warningValue and slot0._currentHP < slot0._warningValue and not isHeal then
		slot0._warningValue = nil
		slot7 = "hp_warning"
		slot8 = slot1_0.GetWords(slot0:GetSkinID(), slot7, slot0:GetIntimacy())

		slot0:DispatchVoice(slot7)
		slot0:DispatchChat(slot8, 2.5, slot7)
	end

	if slot0._mainUnitWarningValue and slot0._currentHP < slot0._mainUnitWarningValue and slot0._currentHP > 0 and not isHeal then
		slot0._mainUnitWarningValue = nil

		pg.TipsMgr.GetInstance():ShowTips(i18n("battle_main_emergent", slot0:GetShipName()))
	end

	return slot5
end

slot7_0.SetMainFleetUnit = function(slot0)
	slot7_0.super.SetMainFleetUnit(slot0)

	if slot0._IFF == slot6_0.FRIENDLY_CODE then
		slot0._mainUnitWarningValue = slot6_0.WARNING_HP_RATE_MAIN * slot0:GetMaxHP()
	end
end

slot7_0.UpdatePrecastMoveLimit = function(slot0)
end

slot7_0.setStandardLabelTag = function(slot0)
	local slot1, slot2
	slot7_0.super.setStandardLabelTag(slot0)

	slot1 = slot0:GetManualWeaponParallel()
	slot2 = #slot1

	while slot2 > 0 do
		if slot1[slot2] > 1 then
			print(slot4_0.PARALLEL_LABEL_TAG[slot2])
			slot0:AddLabelTag(slot4_0.PARALLEL_LABEL_TAG[slot2])
		end

		slot2 = slot2 - 1
	end
end

slot7_0.ConfigBubbleFX = function(slot0)
	slot0._bubbleFX = slot6_0.PLAYER_SUB_BUBBLE_FX

	slot0._oxyState:SetBubbleTemplate(slot6_0.PLAYER_SUB_BUBBLE_INIT, slot6_0.PLAYER_SUB_BUBBLE_INTERVAL)
end

slot7_0.OxyConsume = function(slot0)
	slot7_0.super.OxyConsume(slot0)

	if slot0._currentOxy <= 0 then
		slot0._fleet:ChangeSubmarineState(slot0_0.Battle.OxyState.STATE_FREE_FLOAT, true)
	end
end

slot7_0.SetFormationIndex = function(slot0, slot1)
	slot0._formationIndex = slot1
end

slot7_0.setAttrFromOutBattle = function(slot0, slot1, slot2)
	slot3_0.SetPlayerAttrFromOutBattle(slot0, slot1, slot2)
end

slot7_0.SetFleetVO = function(slot0, slot1)
	slot0._fleet = slot1
	slot0._subRaidLine, slot0._subRetreatLine = slot0._fleet:GetSubmarineBaseLine()
end

slot7_0.GetTemplate = function(slot0)
	return slot0._tmpData
end

slot7_0.GetGroupID = function(slot0)
	return slot1_0.GetPlayerShipModelFromID(slot0:GetTemplateID()).group_type
end

slot7_0.GetRarity = function(slot0)
	return slot0._rarity or slot0._tmpData.rarity
end

slot7_0.GetIntimacy = function(slot0)
	return slot0._intimacy or 0
end

slot7_0.GetAutoPilotPreference = function(slot0)
	return slot0._personality
end

slot7_0.GetFleetVO = function(slot0)
	return slot0._fleet
end

slot7_0.InitCldComponent = function(slot0)
	slot7_0.super.InitCldComponent(slot0)
	slot0._cldComponent:SetCldData({
		type = slot4_0.CldType.SHIP,
		IFF = slot0:GetIFF(),
		UID = slot0:GetUniqueID(),
		Mass = slot4_0.CldMass.L2
	})
end

slot7_0.AddPointAirStrike = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot0:AddWeapon(slot1, {}, nil, 1, -1)

	slot0:GetFleetVO():GetChargeWeaponVO():AppendWeapon(slot4)

	if slot3 then
		slot4:OverHeat()
		slot4:EnterCoolDown()
	end

	slot0:GetFleetVO():GetChargeWeaponVO():DispatchCountChange()
	slot0:DispatchEvent(slot0_0.Event.New(slot0_0.Battle.BattleUnitEvent.CREATE_POINT_AIR_STRIKE, {
		weapon = slot4
	}))

	return slot4
end
