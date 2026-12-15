local slot3, slot4, slot0_0, slot1_0, slot2_0, slot5_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleUnitEvent
slot2_0 = slot0_0.Battle.BattleConfig
slot3 = slot0_0.Battle.BattleConst
slot4 = slot0_0.Battle.BattleCardPuzzleEvent
slot5_0 = class("BattlePlayerCharacter", slot0_0.Battle.BattleCharacter)
slot0_0.Battle.BattlePlayerCharacter = slot5_0
slot5_0.__name = "BattlePlayerCharacter"

slot5_0.Ctor = function(slot0)
	slot5_0.super.Ctor(slot0)
end

slot5_0.SetUnitData = function(slot0, slot1)
	local slot2
	slot5_0.super.SetUnitData(slot0, slot1)

	slot0._chargeWeaponList = {}

	for slot5, slot6 in ipairs(slot1:GetChargeList()) do
		slot0:InitChargeWeapon(slot6)
	end

	slot0._torpedoWeaponList = {}

	for slot5, slot6 in ipairs(slot1:GetTorpedoList()) do
		slot0:InitTorpedoWeapon(slot6)
	end

	slot0._airAssistList = {}
	slot2 = slot1:GetAirAssistList()

	if slot2 ~= nil then
		for slot6, slot7 in ipairs(slot2) do
			slot0:InitAirAssit(slot7)
		end
	end

	slot0._weaponSectorList = {}
end

slot5_0.AddUnitEvent = function(slot0)
	slot5_0.super.AddUnitEvent(slot0)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.WILL_DIE, slot0.onWillDie)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.INIT_COOL_DOWN, slot0.onInitWeaponCD)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.WEAPON_SECTOR, slot0.onActiveWeaponSector)
	slot0._unitData:RegisterEventListener(slot0, slot1_0.CREATE_POINT_AIR_STRIKE, slot0.onCreatePointAirStrike)

	if slot0._unitData:GetFleetRangeAAWeapon() then
		slot0:RegisterWeaponListener(slot0._unitData:GetFleetRangeAAWeapon())
	end
end

slot5_0.RemoveUnitEvent = function(slot0)
	if slot0._unitData:GetFleetRangeAAWeapon() then
		slot0:UnregisterWeaponListener(slot0._unitData:GetFleetRangeAAWeapon())
	end

	for slot4, slot5 in ipairs(slot0._chargeWeaponList) do
		slot5:UnregisterEventListener(slot0, slot1_0.CHARGE_WEAPON_FINISH)
		slot0:UnregisterWeaponListener(slot5)
	end

	for slot4, slot5 in ipairs(slot0._torpedoWeaponList) do
		slot5:UnregisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_FIRE)
		slot5:UnregisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_PREPAR)
		slot5:UnregisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_CANCEL)
		slot5:UnregisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_READY)
		slot0:UnregisterWeaponListener(slot5)
	end

	for slot4, slot5 in ipairs(slot0._airAssistList) do
		slot5:UnregisterEventListener(slot0, slot1_0.CHARGE_WEAPON_FINISH)
		slot5:UnregisterEventListener(slot0, slot1_0.FIRE)
	end

	slot0._unitData:UnregisterEventListener(slot0, slot1_0.WILL_DIE)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.INIT_COOL_DOWN)
	slot0._unitData:UnregisterEventListener(slot0, slot1_0.CREATE_POINT_AIR_STRIKE)
	slot5_0.super.RemoveUnitEvent(slot0)
end

slot5_0.Update = function(slot0)
	slot5_0.super.Update(slot0)
	slot0:UpdatePosition()
	slot0:UpdateMatrix()

	if not slot0._inViewArea or not slot0._alwaysHideArrow then
		slot0:UpdateArrowBarPosition()
	end

	if slot0._unitData:GetOxyState() then
		slot0:UpdateOxygenBar()
	end

	if slot0._cloakBar then
		slot0._cloakBar:UpdateCloakProgress()
		slot0._hpCloakBar:UpdateCloakProgress()

		if not slot0._inViewArea or not slot0._alwaysHideArrow then
			slot0:UpdateCloakBarPosition()
		end
	end
end

slot5_0.UpdateArrowBarPosition = function(slot0)
	local slot1, slot2
	slot5_0.super.UpdateArrowBarPosition(slot0)

	slot1 = slot0._unitData:GetFleetVO():GetLeftBoundDistance()

	if slot0._arrowCG and slot1 then
		if slot1 < 6 then
			slot0._arrowCG.alpha = 0.1
		else
			slot0._arrowCG.alpha = 1
		end
	end

	if slot0._unitData:GetGroupID() and table.contains(slot2_0.MIRROR_QICON_SHIP_GROUP, slot0._unitData:GetGroupID()) then
		slot2 = nil

		setImageSprite(findTF(slot0._arrowBar, "icon"), slot0_0.Battle.BattleResourceManager.GetInstance():GetCharacterQIcon(slot0._arrowVector.x > 0 and slot0._unitData:GetTemplate().painting .. slot2_0.MIRROR_QICON_KEY or slot0._unitData:GetTemplate().painting))
	end
end

slot5_0.UpdateHpBar = function(slot0)
	slot5_0.super.UpdateHpBar(slot0)

	if slot0._unitData.__name == slot0_0.Battle.BattleCardPuzzlePlayerUnit.__name then
		slot0:UpdateVectorBar()
	end
end

slot5_0.UpdateOxygenBar = function(slot0)
	slot0._oxygenSlider.value = slot0._unitData:GetOxygenProgress()
end

slot5_0.UpdateVectorBar = function(slot0)
	slot0._vectorProgress.fillAmount = slot0._unitData:GetHPRate()
end

slot5_0.UpdateUIComponentPosition = function(slot0)
	local slot1
	slot5_0.super.UpdateUIComponentPosition(slot0)

	slot1 = slot0._unitData:GetBornPosition()

	if slot1 then
		if not slot0._referenceVectorBorn then
			slot0._referenceVectorBorn = Vector3.New(slot1.x, slot1.y, slot1.z)
		else
			slot0._referenceVectorBorn:Set(slot1.x, slot1.y, slot1.z)
		end

		slot0_0.Battle.BattleVariable.CameraPosToUICameraByRef(slot0._referenceVectorBorn)
	end
end

slot5_0.AddArrowBar = function(slot0, slot1)
	slot5_0.super.AddArrowBar(slot0, slot1)

	slot0._arrowCG = GetOrAddComponent(slot0._arrowBarTf, typeof(CanvasGroup))
	slot0._vectorProgress = slot0._arrowBarTf:Find("HPBar/HPProgress"):GetComponent(typeof(Image))

	setImageSprite(findTF(slot0._arrowBar, "icon"), slot0_0.Battle.BattleResourceManager.GetInstance():GetCharacterQIcon(slot0._unitData:GetTemplate().painting))

	if slot0._unitData:IsMainFleetUnit() and slot0._unitData:GetFleetVO():GetMainList()[3] == slot0._unitData then
		slot1.transform:SetSiblingIndex(slot1.transform.parent.childCount - 3)
	end

	slot0:UpdateVectorBar()
end

slot5_0.GetReferenceVector = function(slot0, slot1)
	if slot0._inViewArea then
		return slot5_0.super.GetReferenceVector(slot0, slot1)
	else
		return slot0._arrowVector
	end
end

slot5_0.DisableWeaponTrack = function(slot0)
	if slot0._torpedoTrack then
		slot0._torpedoTrack:SetActive(false)
	end
end

slot5_0.SonarAcitve = function(slot0, slot1)
	if slot0_0.Battle.BattleAttr.HasSonar(slot0._unitData) then
		slot0._sonar:GetComponent(typeof(Animator)).enabled = slot1
	end
end

slot5_0.UpdateDiveInvisible = function(slot0)
	slot5_0.super.UpdateDiveInvisible(slot0)
	SetActive(slot0._diveMark, slot0._unitData:GetDiveInvisible())
	SetActive(slot0._oxygenBar, slot0._unitData:GetOxygenVisible())
end

slot5_0.Dispose = function(slot0)
	slot0._torpedoIcons = nil
	slot0._renderer = nil
	slot0._sonar = nil
	slot0._diveMark = nil
	slot0._oxygenBar = nil
	slot0._oxygenSlider = nil

	Object.Destroy(slot0._arrowBar)

	for slot4, slot5 in ipairs(slot0._weaponSectorList) do
		slot5:Dispose()
	end

	slot0._weaponSectorList = nil

	slot5_0.super.Dispose(slot0)
end

slot5_0.GetModleID = function(slot0)
	return slot0._unitData:GetTemplate().prefab
end

slot5_0.OnUpdateHP = function(slot0, slot1)
	slot5_0.super.OnUpdateHP(slot0, slot1)
	slot0:UpdateVectorBar()
end

slot5_0.onInitWeaponCD = function(slot0, slot1)
	slot0:onTorepedoReady()
end

slot5_0.onCastBlink = function(slot0, slot1)
	slot0:AddFX("jineng", false, slot1.Data.timeScale, slot1.Data.callbackFunc)
end

slot5_0.onTorpedoWeaponFire = function(slot0, slot1)
	slot0._torpedoTrack:SetActive(false)
	slot0:onTorepedoReady()
end

slot5_0.onTorpedoPrepar = function(slot0, slot1)
	local slot2
	slot0._torpedoTrack:SetActive(true)

	slot2 = slot0_0.Battle.BattleDataFunction.GetBulletTmpDataFromID(slot1.Dispatcher:GetTemplateData().bullet_ID[1])

	slot0._torpedoTrack:SetScale(Vector3(slot2.range / slot2_0.SPINE_SCALE, slot2.cld_box[3] / slot2_0.SPINE_SCALE, 1))
end

slot5_0.onTorpedoCancel = function(slot0, slot1)
	slot0._torpedoTrack:SetActive(false)
end

slot5_0.onTorepedoReady = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6, slot7 in ipairs(slot0._torpedoWeaponList) do
		if slot7:GetCurrentState() == slot7.STATE_READY then
			slot2 = slot2 + 1
		end
	end

	for slot6 = 1, slot0_0.Battle.BattleConst.MAX_EQUIPMENT_COUNT do
		LuaHelper.SetTFChildActive(slot0._torpedoIcons, "torpedo_" .. slot6, slot6 <= slot2)
	end
end

slot5_0.onAAMissileWeaponFire = function(slot0, slot1)
	slot0:onAAMissileReady()
end

slot5_0.onWillDie = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._smokeList) do
		if slot6.active == true then
			slot6.active = false

			for slot11, slot12 in pairs(slot6.smokes) do
				if not slot11.unInitialize then
					SetActive(slot12, false)
				end
			end
		end
	end
end

slot5_0.AddHPBar = function(slot0, slot1)
	slot5_0.super.AddHPBar(slot0, slot1)

	slot0._torpedoIcons = slot0._HPBarTf:Find("torpedoIcons")

	if #slot0._torpedoWeaponList <= 0 then
		slot0._torpedoIcons.gameObject:SetActive(false)
	end

	slot0._sonar = slot0._HPBarTf:Find("sonarMark")

	if slot0_0.Battle.BattleAttr.HasSonar(slot0._unitData) then
		slot0._sonar.gameObject:SetActive(true)
	else
		slot0._sonar.gameObject:SetActive(false)
	end

	slot0._diveMark = slot0._HPBarTf:Find("diveMark")
	slot0._oxygenBar = slot0._HPBarTf:Find("oxygenBar")
	slot0._oxygenSlider = slot0._oxygenBar:Find("oxygen"):GetComponent(typeof(Slider))
	slot0._oxygenSlider.value = 1

	slot0:onTorepedoReady()
end

slot5_0.AddModel = function(slot0, slot1)
	slot5_0.super.AddModel(slot0, slot1)

	slot0._renderer = slot0:GetTf():GetComponent(typeof(Renderer))
end

slot5_0.AddChargeArea = function(slot0, slot1)
	slot0._chargeWeaponArea = slot0_0.Battle.BattleChargeArea.New(slot1)
end

slot5_0.AddTorpedoTrack = function(slot0, slot1)
	slot0._torpedoTrack = slot0_0.Battle.BossSkillAlert.New(slot1)

	slot0._torpedoTrack:SetActive(false)
end

slot5_0.AddCloakBar = function(slot0, slot1)
	slot5_0.super.AddCloakBar(slot0, slot1)

	slot0._hpCloakBar = slot0_0.Battle.BattleCloakBar.New(slot0._HPBarTf:Find("cloakBar"), slot0_0.Battle.BattleCloakBar.FORM_BAR)

	slot0._hpCloakBar:ConfigCloak(slot0._unitData:GetCloak())
	slot0._hpCloakBar:UpdateCloakProgress()
	slot0._hpCloakBar:SetActive(true)
end

slot5_0.onUpdateCloakConfig = function(slot0, slot1)
	slot5_0.super.onUpdateCloakConfig(slot0, slot1)
	slot0._hpCloakBar:UpdateCloakConfig()
end

slot5_0.onUpdateCloakLock = function(slot0, slot1)
	slot5_0.super.onUpdateCloakLock(slot0, slot1)
	slot0._hpCloakBar:UpdateCloakLock()
end

slot5_0.InitChargeWeapon = function(slot0, slot1)
	slot0._chargeWeaponList[#slot0._chargeWeaponList + 1] = slot1

	slot0:RegisterWeaponListener(slot1)
	slot1:RegisterEventListener(slot0, slot1_0.CHARGE_WEAPON_FINISH, slot0.onCastBlink)
end

slot5_0.InitAirAssit = function(slot0, slot1)
	slot0._airAssistList[#slot0._airAssistList + 1] = slot1

	slot1:RegisterEventListener(slot0, slot1_0.CHARGE_WEAPON_FINISH, slot0.onCastBlink)
	slot1:RegisterEventListener(slot0, slot1_0.FIRE, slot0.onCannonFire)
end

slot5_0.InitTorpedoWeapon = function(slot0, slot1)
	slot0._torpedoWeaponList[#slot0._torpedoWeaponList + 1] = slot1

	slot0:RegisterWeaponListener(slot1)
	slot1:RegisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_FIRE, slot0.onTorpedoWeaponFire)
	slot1:RegisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_PREPAR, slot0.onTorpedoPrepar)
	slot1:RegisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_CANCEL, slot0.onTorpedoCancel)
	slot1:RegisterEventListener(slot0, slot1_0.TORPEDO_WEAPON_READY, slot0.onTorepedoReady)
end

slot5_0.onActiveWeaponSector = function(slot0, slot1)
	local slot2, slot4, slot6
	slot2 = slot1.Data
	slot4 = slot2.weapon

	if slot2.isActive then
		slot6 = slot0_0.Battle.BattleWeaponRangeSector.New(slot0._factory:GetFXPool():GetCharacterFX("weaponrange", slot0).transform)

		slot6:ConfigHost(slot0._unitData, slot4)

		slot0._weaponSectorList[slot4] = slot6
	else
		slot0._weaponSectorList[slot4]:Dispose()

		slot0._weaponSectorList[slot4] = nil
	end
end

slot5_0.onCreatePointAirStrike = function(slot0, slot1)
	slot0:InitChargeWeapon(slot1.Data.weapon)
end

slot5_0.OnAnimatorTrigger = function(slot0)
	slot0._unitData:CharacterActionTriggerCallback()
end

slot5_0.OnAnimatorEnd = function(slot0)
	slot0._unitData:CharacterActionEndCallback()
end

slot5_0.OnAnimatorStart = function(slot0)
	slot0._unitData:CharacterActionStartCallback()
end
