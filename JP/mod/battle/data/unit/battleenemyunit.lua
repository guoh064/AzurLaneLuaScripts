local slot3, slot6, slot0_0, slot1_0, slot2_0, slot4_0, slot5_0, slot7_0, slot8_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleDataFunction
slot2_0 = slot0_0.Battle.BattleConst
slot3 = slot0_0.Battle.BattleFormulas
slot4_0 = slot0_0.Battle.BattleAttr
slot5_0 = slot0_0.Battle.BattleConfig
slot6 = slot0_0.Battle.BattleUnitEvent
slot7_0 = slot0_0.Battle.UnitState
slot8_0 = class("BattleEnemyUnit", slot0_0.Battle.BattleUnit)
slot0_0.Battle.BattleEnemyUnit = slot8_0
slot8_0.__name = "BattleEnemyUnit"

slot8_0.Ctor = function(slot0, slot1, slot2)
	slot8_0.super.Ctor(slot0, slot1, slot2)

	slot0._type = slot2_0.UnitType.ENEMY_UNIT
	slot0._level = slot0._battleProxy:GetDungeonLevel()
end

slot8_0.Dispose = function(slot0)
	if slot0._aimBias then
		slot0._aimBias:Dispose()
	end

	slot8_0.super.Dispose(slot0)
end

slot8_0.SetBound = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	slot8_0.super.SetBound(slot0, slot1, slot2, slot3, slot4, slot5, slot6)

	slot0._weaponRightBound = slot4
	slot0._weaponLowerBound = slot2
end

slot8_0.UpdateAction = function(slot0)
	if slot0._oxyState and slot0._oxyState:GetCurrentDiveState() == slot2_0.OXY_STATE.DIVE then
		if slot0:GetSpeed().x > 0 then
			slot0._unitState:ChangeState(slot7_0.STATE_DIVELEFT)
		else
			slot0._unitState:ChangeState(slot7_0.STATE_DIVE)
		end
	elseif slot0:GetSpeed().x > 0 then
		slot0._unitState:ChangeState(slot7_0.STATE_MOVELEFT)
	else
		slot0._unitState:ChangeState(slot7_0.STATE_MOVE)
	end
end

slot8_0.UpdateHP = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot8_0.super.UpdateHP(slot0, slot1, slot2, slot3, slot4)

	if slot0._phaseSwitcher then
		slot0._phaseSwitcher:UpdateHP(slot0:GetHPRate())
	end

	return slot5
end

slot8_0.SetMaster = function(slot0, slot1)
	slot0._master = slot1
end

slot8_0.GetMaster = function(slot0)
	return slot0._master
end

slot8_0.SetTemplate = function(slot0, slot1, slot2)
	local slot3
	slot8_0.super.SetTemplate(slot0, slot1)

	slot0._tmpData = slot1_0.GetMonsterTmpDataFromID(slot0._tmpID)

	slot0:configWeaponQueueParallel()
	slot0:InitCldComponent()
	slot0:SetAttr()

	slot2 = slot2 or {}
	slot3 = slot0:GetExtraInfo()

	for slot7, slot8 in pairs(slot2) do
		slot3[slot7] = slot8
	end

	slot0:setStandardLabelTag()
end

slot8_0.SetTeamVO = function(slot0, slot1)
	slot0._team = slot1
end

slot8_0.SetFormationIndex = function(slot0, slot1)
	slot0._formationIndex = slot1
end

slot8_0.SetWaveIndex = function(slot0, slot1)
	slot0._waveIndex = slot1
end

slot8_0.SetAttr = function(slot0)
	slot4_0.SetEnemyAttr(slot0)
	slot4_0.InitDOTAttr(slot0._attr, slot0._tmpData)
end

slot8_0.GetTemplate = function(slot0)
	return slot0._tmpData
end

slot8_0.GetRarity = function(slot0)
	return slot0._tmpData.rarity
end

slot8_0.GetLevel = function(slot0)
	return slot0._overrideLevel or slot0._level or 1
end

slot8_0.GetTeam = function(slot0)
	return slot0._team
end

slot8_0.GetWaveIndex = function(slot0)
	return slot0._waveIndex
end

slot8_0.IsShowHPBar = function(slot0)
	return slot0._IFF ~= slot5_0.FRIENDLY_CODE
end

slot8_0.IsSpectre = function(slot0)
	local slot1, slot2
	slot1 = nil
	slot2 = slot0_0.Battle.BattleBuffSetBattleUnitType.ATTR_KEY
	slot1 = (slot0:GetAttr()[slot2] == nil or slot0:GetAttrByName(slot2)) and slot0._tmpData.battle_unit_type

	return slot1 <= slot5_0.SPECTRE_UNIT_TYPE, slot1
end

slot8_0.InitCldComponent = function(slot0)
	slot8_0.super.InitCldComponent(slot0)
	slot0._cldComponent:SetCldData({
		type = slot2_0.CldType.SHIP,
		IFF = slot0:GetIFF(),
		UID = slot0:GetUniqueID(),
		Mass = slot2_0.CldMass.L1,
		IsBoss = slot0._isBoss
	})

	if slot0:GetTemplate().friendly_cld ~= 0 then
		slot0._cldComponent:ActiveFriendlyCld()
	end
end

slot8_0.ConfigBubbleFX = function(slot0)
	slot0._bubbleFX = slot0._tmpData.bubble_fx[1]

	slot0._oxyState:SetBubbleTemplate(slot0._tmpData.bubble_fx[2], slot0._tmpData.bubble_fx[3])
end
