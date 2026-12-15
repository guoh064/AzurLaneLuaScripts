local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleConst
slot3_0 = slot0_0.Battle.BattleConfig
slot4_0 = slot0_0.Battle.BattleVariable
slot5_0 = slot0_0.Battle.BattleDataFunction
slot6_0 = class("BattleAircraftUnit")
slot0_0.Battle.BattleAircraftUnit = slot6_0
slot6_0.__name = "BattleAircraftUnit"
slot6_0.STATE_CREATE = "Create"
slot6_0.STATE_ATTACK = "Attack"
slot6_0.STATE_DESTORY = "Destory"
slot6_0.HEIGHT = slot3_0.AircraftHeight + 5

slot6_0.Ctor = function(slot0, slot1)
	slot0_0.EventDispatcher.AttachEventDispatcher(slot0)

	slot0._uniqueID = slot1
	slot0._speedExemptKey = "air_" .. slot1
	slot0._dir = slot0_0.Battle.BattleConst.UnitDir.RIGHT
	slot0._type = slot2_0.UnitType.AIRCRAFT_UNIT
	slot0._currentState = slot0.STATE_CREATE
	slot0._distanceBackup = {}
	slot0._battleProxy = slot0_0.Battle.BattleDataProxy.GetInstance()
	slot0._frame = 0
	slot0._weaponPotential = 1

	slot0:Init()
end

slot6_0.SetBound = function(slot0, slot1, slot2)
	slot0._top = slot1
	slot0._bottom = slot2

	if slot0._tmpData.spawn_brownian == -1 then
		slot0._speedZ = 0
	else
		slot0._speedZ = (math.random() - 0.5) * 0.5
	end

	slot0:SetTargetZ()
end

slot6_0.SetViewBoundData = function(slot0, slot1, slot2, slot3, slot4)
	slot0._cameraTop = slot1 + 3
	slot0._cameraBottom = slot2 - 23
	slot0._cameraLeft = slot3 - 3
	slot0._cameraRight = slot4 + 10
end

slot6_0.Update = function(slot0, slot1)
	slot0._pos:Add(slot0._speed)
	slot0:UpdateSpeed()
	slot0:UpdateWeapon()
end

slot6_0.ActiveCldBox = function(slot0)
	slot0._cldComponent:SetActive(true)
end

slot6_0.DeactiveCldBox = function(slot0)
	slot0._cldComponent:SetActive(false)
end

slot6_0.SetCldBoxImmune = function(slot0, slot1)
	slot0._cldComponent:SetImmuneCLD(slot1)
end

slot6_0.Init = function(slot0)
	slot0._aliveState = true
	slot0._speed = Vector3.zero
	slot0._pos = Vector3.zero
	slot0._undefeated = false
	slot0._labelTagList = {}
end

slot6_0.Clear = function(slot0)
	if slot0._createTimer then
		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0._createTimer)

		slot0._createTimer = nil
	end

	slot0:ShutdownWeapon()

	slot0._distanceBackup = {}
end

slot6_0.SetWeaponPreCastBound = function(slot0)
end

slot6_0.EnterGCD = function(slot0)
end

slot6_0.CreateWeapon = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0._tmpData.weapon_ID) do
		slot1[slot5] = slot0_0.Battle.BattleDataFunction.CreateAirFighterWeaponUnit(slot6, slot0, slot5, slot0._weaponPotential)
	end

	return slot1
end

slot6_0.ShutdownWeapon = function(slot0)
	for slot4, slot5 in ipairs(slot0:GetWeapon()) do
		slot5:Clear()
	end
end

slot6_0.UpdateWeapon = function(slot0)
	if slot0._currentState == slot0.STATE_ATTACK then
		for slot4, slot5 in ipairs(slot0:GetWeapon()) do
			slot5:Update()
		end
	end
end

slot6_0.SetStrikePoint = function(slot0, slot1)
	slot0._strikePoint = slot1

	slot0:SetPosition(Vector3(slot0._pos.x, slot0._pos.y, slot1.z))
end

slot6_0.GetStrikePoint = function(slot0)
	return slot0._strikePoint
end

slot6_0.GetWeapon = function(slot0)
	return slot0._weapon
end

slot6_0.GetCurrentHP = function(slot0)
	return slot0._currentHP
end

slot6_0.GetMaxHP = function(slot0)
	return slot0_0.Battle.BattleAttr.GetCurrent(slot0, "maxHP")
end

slot6_0.IsUndefeated = function(slot0)
	return slot0._undefeated
end

slot6_0.IsAlive = function(slot0)
	return slot0._aliveState
end

slot6_0.IsCease = function(slot0)
	return false
end

slot6_0.GetOxyState = function(slot0)
	return nil
end

slot6_0.IsBoss = function(slot0)
	return nil
end

slot6_0.HandleDamageToDeath = function(slot0)
	slot0:UpdateHP(-slot0._currentHP, {
		isMiss = false,
		isCri = false,
		isHeal = false
	})
end

slot6_0.UpdateHP = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot2.isMiss
	slot4 = slot2.isCri
	slot5 = slot2.isHeal
	slot0._currentHP = slot0._currentHP + slot1
	slot6 = slot0:GetMaxHP()

	if slot6 < slot0._currentHP then
		slot0._currentHP = slot6
	end

	if slot0._currentHP < 0 then
		slot0._currentHP = 0
	end

	slot0:DispatchEvent(slot0_0.Event.New(slot1_0.UPDATE_AIR_CRAFT_HP, {
		dHP = slot1,
		isMiss = slot3,
		isCri = slot4,
		isHeal = slot5
	}))

	if slot0._currentHP <= 0 and slot0:IsAlive() then
		slot0:onDead()
	end

	return slot1
end

slot6_0.onDead = function(slot0)
	slot0._currentState = slot0.STATE_DESTORY
	slot0._aliveState = false
end

slot6_0.UpdateSpeed = function(slot0)
	local slot2, slot3, slot4
	slot2 = slot0._velocity * slot0:GetSpeedRatio()

	slot0._speed:Copy(slot0._speedDir)
	slot0._speed:Mul(slot2)

	slot3 = slot0:GetPosition()

	if slot3.y < slot6_0.HEIGHT then
		slot0._speed.y = math.max(0.4, 1 - slot3.y / slot3_0.AircraftHeight)
	end

	slot0._speed.z = slot2 * slot0._speedZ

	if slot0._tmpData.spawn_brownian == 1 then
		slot4 = slot0._targetZ - slot3.z

		if slot2 < slot4 then
			slot0._speed.z = slot2 * 0.5
		elseif slot4 < -slot2 then
			slot0._speed.z = -slot2 * 0.5
		else
			slot0:SetTargetZ()
		end
	end
end

slot6_0.OutBound = function(slot0)
	slot0._undefeated = true

	slot0:onDead()
end

slot6_0.GetSize = function(slot0)
	if slot0._currentState == slot0.STATE_CREATE then
		return Mathf.Clamp(slot0:GetPosition().y / slot6_0.HEIGHT, 0.1, slot0._scale)
	else
		return slot0._scale
	end
end

slot6_0.SetTemplate = function(slot0, slot1)
	slot0._tmpData = slot1

	slot0:InitCldComponent()
	slot0_0.Battle.BattleAttr.SetAircraftAttFromTemp(slot0)

	slot0._currentHP = slot0:GetMaxHP()
	slot0._weapon = slot0:CreateWeapon()
	slot0._modelID = slot1.model_ID
	slot0._velocity = slot0_0.Battle.BattleFormulas.ConvertAircraftSpeed(slot1.speed + slot0:GetAttrByName("aircraftBooster"))
	slot0._scale = slot1.scale or 1
end

slot6_0.SetWeanponPotential = function(slot0, slot1)
	slot0._weaponPotential = slot1
end

slot6_0.SetTargetZ = function(slot0)
	slot1 = slot0._bottom
	slot2 = slot0._top
	slot0._targetZ = (slot1 + slot2) * 0.5 + (slot2 - slot1) * (math.random() - 0.5) * 0.6
end

slot6_0.SetMotherUnit = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot0._motherUnit = slot1
	slot2 = slot0._motherUnit:GetIFF()

	slot0:SetIFF(slot2)
	slot0:SetAttr(slot1)

	slot3 = slot0._motherUnit:GetWeaponBoundBone()

	if slot3.remote then
		slot4 = slot3.remote
		slot5 = Vector3(slot4[1], slot4[2], slot4[3])
		slot5.x = slot5.x * slot2
		slot6 = slot0._battleProxy:GetStageInfo().mainUnitPosition
		slot7 = nil

		slot0:SetPosition(((not slot6 or not slot6[slot2] or slot6[slot2][1]) and slot3_0.MAIN_UNIT_POS[slot2][1]) + slot5)
	else
		slot0:SetPosition(slot0._motherUnit:GetPosition())
	end

	if slot1:GetIFF() == slot3_0.FRIENDLY_CODE then
		slot0._dir = slot2_0.UnitDir.RIGHT
		slot0._isPlayerAircraft = true
	else
		slot0._dir = slot2_0.UnitDir.LEFT
	end
end

slot6_0.GetLabelTag = function(slot0)
	return slot0._labelTagList
end

slot6_0.AddLabelTag = function(slot0, slot1)
	local slot2
	table.insert(slot0._labelTagList, slot1)

	slot2 = slot0:GetAttrByName("labelTag")
	slot2[slot1] = (slot2[slot1] or 0) + 1
end

slot6_0.ContainsLabelTag = function(slot0, slot1)
	if slot0._labelTagList == nil then
		return false
	end

	for slot5, slot6 in ipairs(slot1) do
		if table.contains(slot0._labelTagList, slot6) then
			return true
		end
	end

	return false
end

slot6_0.SetIFF = function(slot0, slot1)
	slot0._IFF = slot1
end

slot6_0.SetPosition = function(slot0, slot1)
	slot0._pos:Set(slot1.x, slot1.y, slot1.z)
end

slot6_0.IsOutViewBound = function(slot0)
	local slot3
	slot1 = slot0:GetPosition()
	slot3 = slot1.z

	if slot0._cameraRight < slot1.x or slot0._cameraTop < slot3 or slot3 < slot0._cameraBottom then
		return true
	end
end

slot6_0.GetDistance = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._battleProxy.FrameIndex

	if slot0._frame ~= slot2 then
		slot0._distanceBackup = {}
		slot0._frame = slot2
	end

	slot3 = slot0._distanceBackup[slot1]

	if slot3 == nil then
		slot3 = Vector3.Distance(pg.Tool.FilterY(slot0:GetPosition()), pg.Tool.FilterY(slot1:GetPosition()))
		slot0._distanceBackup[slot1] = slot3

		slot1:backupDistance(slot0, slot3)
	end

	return slot3
end

slot6_0.backupDistance = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0._battleProxy.FrameIndex

	if slot0._frame ~= slot3 then
		slot0._distanceBackup = {}
		slot0._frame = slot3
	end

	slot0._distanceBackup[slot1] = slot2
end

slot6_0.GetSkinID = function(slot0)
	return slot0._modelID
end

slot6_0.SetSkinID = function(slot0, slot1)
	slot0._skinID = slot1
	slot0._modelID = slot5_0.GetEquipSkin(slot0._skinID)

	for slot5, slot6 in ipairs(slot0._weapon) do
		slot6:SetDerivateSkin(slot1)
	end
end

slot6_0.SetSkinData = function(slot0, slot1)
end

slot6_0.SetAttr = function(slot0, slot1)
	slot0_0.Battle.BattleAttr.SetAircraftAttFromMother(slot0, slot1)
end

slot6_0.GetAttr = function(slot0)
	return slot0_0.Battle.BattleAttr.GetAttr(slot0)
end

slot6_0.GetAttrByName = function(slot0, slot1)
	return slot0_0.Battle.BattleAttr.GetCurrent(slot0, slot1)
end

slot6_0.GetMotherUnit = function(slot0)
	return slot0._motherUnit
end

slot6_0.GetUniqueID = function(slot0)
	return slot0._uniqueID
end

slot6_0.GetIFF = function(slot0)
	return slot0._IFF
end

slot6_0.GetCurrentState = function(slot0)
	return slot0._currentState
end

slot6_0.GetVelocity = function(slot0)
	return slot0._velocity
end

slot6_0.GetSpeed = function(slot0)
	return slot0._speed
end

slot6_0.GetPosition = function(slot0)
	return slot0._pos
end

slot6_0.GetBornPosition = function(slot0)
	return nil
end

slot6_0.GetCLDZCenterPosition = function(slot0)
	return Vector3(slot0._pos.x, slot0._pos.y, slot0._pos.z + slot0:GetBoxSize().z)
end

slot6_0.GetBeenAimedPosition = function(slot0)
	local slot1, slot2
	slot1 = slot0:GetTemplate().aim_offset
	slot2 = slot0:GetCLDZCenterPosition()

	if not slot1 then
		return slot2
	end

	return Vector3(slot2.x + slot1[1], slot2.y + slot1[2], slot2.z + slot1[3])
end

slot6_0.GetDirection = function(slot0)
	return slot0._dir
end

slot6_0.GetTemplate = function(slot0)
	return slot0._tmpData
end

slot6_0.GetTemplateID = function(slot0)
	return slot0._tmpData.id
end

slot6_0.GetUnitType = function(slot0)
	return slot0._type
end

slot6_0.GetHPRate = function(slot0)
	return slot0._currentHP / slot0:GetMaxHP()
end

slot6_0.GetBoxSize = function(slot0)
	return slot0._cldComponent:GetCldBoxSize()
end

slot6_0.GetSpeedRatio = function(slot0)
	return slot4_0.GetSpeedRatio(slot0:GetSpeedExemptKey(), slot0._IFF)
end

slot6_0.GetSpeedExemptKey = function(slot0)
	return slot0._speedExemptKey
end

slot6_0.IsPlayerAircraft = function(slot0)
	return slot0._isPlayerAircraft
end

slot6_0.IsShowHPBar = function(slot0)
	return false
end

slot6_0.SetUnVisitable = function(slot0)
	slot0_0.Battle.BattleAttr.UnVisitable(slot0)
end

slot6_0.SetVisitable = function(slot0)
	slot0_0.Battle.BattleAttr.Visitable(slot0)
end

slot6_0.IsVisitable = function(slot0)
	return slot0_0.Battle.BattleAttr.IsVisitable(slot0)
end

slot6_0.OverrideDeadFX = function(slot0, slot1)
	slot0._deadFX = slot1
end

slot6_0.GetDeadFX = function(slot0)
	return slot0._deadFX
end

slot6_0.AIRCRAFT_TRIGGER = {
	slot0_0.Battle.BattleConst.BuffEffectType.ON_BULLET_COLLIDE_BEFORE,
	slot0_0.Battle.BattleConst.BuffEffectType.ON_BOMB_BULLET_BANG,
	slot0_0.Battle.BattleConst.BuffEffectType.ON_TORPEDO_BULLET_BANG
}

slot6_0.TriggerBuff = function(slot0, slot1, slot2)
	if table.contains(slot6_0.AIRCRAFT_TRIGGER, slot1) and slot0._motherUnit and slot0._motherUnit:IsAlive() then
		slot0._motherUnit:TriggerBuff(slot1, slot2)
	end
end

slot6_0.AddCreateTimer = function(slot0_1, slot1, slot2)
	slot0_1._currentState = slot0_1.STATE_CREATE
	slot0_1._speedDir = slot1
	slot0_1._createTimer = pg.TimeMgr.GetInstance():AddBattleTimer("AddCreateTimer", 0, slot2 or 1.5, function ()
		slot0_1._currentState = slot0_1.STATE_ATTACK
		slot0_1._speedDir = Vector3(slot0_1._dir, 0, 0)

		pg.TimeMgr.GetInstance():RemoveBattleTimer(slot0_1._createTimer)

		slot0_1._createTimer = nil
	end)
end

slot6_0.Dispose = function(slot0)
	slot0_0.EventDispatcher.DetachEventDispatcher(slot0)
end

slot6_0.InitCldComponent = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0:GetTemplate().cld_box
	slot2 = slot0:GetTemplate().cld_offset
	slot3 = slot2[1]

	if slot0:GetDirection() == slot0_0.Battle.BattleConst.UnitDir.LEFT then
		slot3 = slot3 * -1
	end

	slot0._cldComponent = slot0_0.Battle.BattleCubeCldComponent.New(slot1[1], slot1[2], slot1[3], slot3, slot2[3])

	slot0._cldComponent:SetCldData({
		type = slot2_0.CldType.AIRCRAFT,
		IFF = slot0:GetIFF(),
		UID = slot0:GetUniqueID()
	})
end

slot6_0.GetCldBox = function(slot0)
	return slot0._cldComponent:GetCldBox(slot0:GetPosition())
end

slot6_0.GetCldData = function(slot0)
	return slot0._cldComponent:GetCldData()
end

slot6_0.AddBuff = function(slot0)
end

slot6_0.SetBuffStack = function(slot0)
end

slot6_0.RemoveBuff = function(slot0)
end

slot6_0.CloakExpose = function(slot0)
end

slot6_0.GetCurrentOxyState = function(slot0)
	return nil
end

slot6_0.RemoveRemoteBoundBone = function(slot0)
end

slot6_0.SetRemoteBoundBone = function(slot0)
end

slot6_0.GetRemoteBoundBone = function(slot0)
end
