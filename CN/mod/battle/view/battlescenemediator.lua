local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleEvent
slot2_0 = slot0_0.Battle.BattleCardPuzzleEvent
slot3_0 = slot0_0.Battle.BattleConst
slot4_0 = slot0_0.Battle.BattleConfig
slot5_0 = slot0_0.Battle.BattleVariable
slot6_0 = slot0_0.Battle.BattleTargetChoise
slot7_0 = class("BattleSceneMediator", slot0_0.MVC.Mediator)
slot0_0.Battle.BattleSceneMediator = slot7_0
slot7_0.__name = "BattleSceneMediator"
slot8_0 = Vector3(0, 0.8, 0)

slot7_0.Ctor = function(slot0)
	slot7_0.super.Ctor(slot0)

	slot0.FlagShipUIPos = Vector3.zero
end

slot7_0.Initialize = function(slot0)
	slot7_0.super.Initialize(slot0)

	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)

	slot0:InitCharacterFactory()
	slot0:Init()
	slot0:AddEvent()
end

slot7_0.Init = function(slot0)
	slot0._characterList = {}
	slot0._bulletList = {}
	slot0._particleBulletList = {}
	slot0._aircraftList = {}
	slot0._areaList = {}
	slot0._shelterList = {}
	slot0._arcEffectList = {}
	slot0._bulletContainer = GameObject.Find("BulletContainer")
	slot0._fxPool = slot0_0.Battle.BattleFXPool.GetInstance()
	slot0._aimBiasTFList = {}

	slot0_0.Battle.BattleCharacterFXContainersPool.GetInstance():Init()
	slot0:InitPlayerAntiAirArea()
	slot0:InitPlayerAntiSubArea()
	slot0:InitFlagShipMark()
	slot0:InitSkillAim()
	pg.CameraFixMgr.GetInstance():Adapt()
end

slot7_0.InitCamera = function(slot0)
	slot0._cameraUtil = slot0_0.Battle.BattleCameraUtil.GetInstance()

	slot0._cameraUtil:RegisterEventListener(slot0, slot1_0.CAMERA_FOCUS_RESET, slot0.onCameraFocusReset)
	slot0._cameraUtil:RegisterEventListener(slot0, slot1_0.BULLET_TIME, slot0.onBulletTime)
end

slot7_0.InitPopNumPool = function(slot0)
	local slot1, slot2
	slot1 = slot0_0.Battle.BattlePopNumManager
	slot0._popNumMgr = slot1.GetInstance()
	slot2 = slot0._state:GetUI()

	if slot0._dataProxy:GetInitData().battleType == SYSTEM_DODGEM then
		slot0._popNumMgr:InitialScorePool(slot2._tf:Find(slot1.CONTAINER_CHARACTER_HP .. "/container"))
	else
		slot0._popNumMgr:InitialBundlePool(slot2._tf:Find(slot1.CONTAINER_CHARACTER_HP .. "/container"))
	end
end

slot7_0.InitFlagShipMark = function(slot0)
	slot1 = slot0._state:GetUI()._tf:Find("flagShipMark").gameObject

	slot1:SetActive(true)

	slot0._goFlagShipMarkTf = slot1.transform
end

slot7_0.InitSkillAim = function(slot0)
	slot0._cardAimTargetFilter = {}
	slot0._cardAimTargetList = {}
end

slot7_0.InitCharacterFactory = function(slot0)
	local slot1
	slot1 = slot0._state:GetUI()

	slot0_0.Battle.BattleHPBarManager.GetInstance():InitialPoolRoot(slot1._tf:Find(slot0_0.Battle.BattleHPBarManager.ROOT_NAME))
	slot0_0.Battle.BattleArrowManager.GetInstance():Init(slot1._tf:Find(slot0_0.Battle.BattleArrowManager.ROOT_NAME))

	slot0._characterFactoryList = {
		[slot3_0.UnitType.PLAYER_UNIT] = slot0_0.Battle.BattlePlayerCharacterFactory.GetInstance(),
		[slot3_0.UnitType.ENEMY_UNIT] = slot0_0.Battle.BattleEnemyCharacterFactory.GetInstance(),
		[slot3_0.UnitType.MINION_UNIT] = slot0_0.Battle.BattleMinionCharacterFactory.GetInstance(),
		[slot3_0.UnitType.BOSS_UNIT] = slot0_0.Battle.BattleBossCharacterFactory.GetInstance(),
		[slot3_0.UnitType.AIRCRAFT_UNIT] = slot0_0.Battle.BattleAircraftCharacterFactory.GetInstance(),
		[slot3_0.UnitType.AIRFIGHTER_UNIT] = slot0_0.Battle.BattleAirFighterCharacterFactory.GetInstance(),
		[slot3_0.UnitType.SUB_UNIT] = slot0_0.Battle.BattleSubCharacterFactory.GetInstance(),
		[slot3_0.UnitType.SUPPORT_UNIT] = slot0_0.Battle.BattleSupportCharacterFactory.GetInstance()
	}
end

slot7_0.InitPlayerAntiAirArea = function(slot0)
	slot0._antiAirArea = slot0._fxPool:GetFX("AntiAirArea")
	slot0._antiAirAreaTF = slot0._antiAirArea.transform

	slot0._antiAirArea:SetActive(false)
end

slot7_0.InitPlayerAntiSubArea = function(slot0)
	slot0._anitSubArea = slot0._fxPool:GetFX("AntiSubArea")
	slot0._anitSubAreaTF = slot0._anitSubArea.transform

	slot0._anitSubArea:SetActive(false)

	slot0._antiSubScanAnima = slot0._anitSubAreaTF:Find("Quad"):GetComponent(typeof(Animator))
	slot0._anitSubAreaTFList = {
		[slot0._anitSubAreaTF] = true
	}
end

slot7_0.InitDetailAntiSubArea = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1, slot2, slot3, slot4 = slot0_1._leftFleet:GetFleetSonar():GetTotalRangeDetail()

	slot5 = function(slot0, slot1, slot2)
		local slot3, slot4
		slot3 = slot0_1._fxPool:GetFX("AntiSubArea")
		slot3.name = slot2
		slot4 = slot3.transform
		slot4.localScale = Vector3(slot0, 0, slot0)
		slot4:Find("static"):GetComponent("SpriteRenderer").color = slot1

		slot3:SetActive(true)

		slot0_1._anitSubAreaTFList[slot4] = true
	end

	slot5(slot1 + slot2 + slot3 + slot4, Color.New(1, 1, 1, 1), "技能额外直径：" .. slot4)
	slot5(slot1 + slot2 + slot3, Color.New(0.07, 1, 0, 1), "装备提供直径：" .. slot3)
	slot5(slot1 + slot2, Color.New(1, 0.32, 0, 1), "主力提供直径：" .. slot2)
	slot5(slot1, Color.New(1, 0, 0, 1), "基础直径：" .. slot1)
end

slot7_0.AddEvent = function(slot0_1)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.STAGE_DATA_INIT_FINISH, slot0_1.onStageInitFinish)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.ADD_UNIT, slot0_1.onAddUnit)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.REMOVE_UNIT, slot0_1.onRemoveUnit)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.REMOVE_BULLET, slot0_1.onRemoveBullet)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.REMOVE_AIR_CRAFT, slot0_1.onRemoveAircraft)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.REMOVE_AIR_FIGHTER, slot0_1.onRemoveAirFighter)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.ADD_AREA, slot0_1.onAddArea)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.REMOVE_AREA, slot0_1.onRemoveArea)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.ADD_EFFECT, slot0_1.onAddEffect)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.ADD_SHELTER, slot0_1.onAddShelter)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.REMOVE_SHELTER, slot0_1.onRemoveShleter)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.ANTI_AIR_AREA, slot0_1.onAntiAirArea)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.UPDATE_HOSTILE_SUBMARINE, slot0_1.onUpdateHostileSubmarine)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.ADD_CAMERA_FX, slot0_1.onAddCameraFX)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.ADD_AIM_BIAS, slot0_1.onAddAimBias)
	slot0_1._dataProxy:RegisterEventListener(slot0_1, slot1_0.REMOVE_AIM_BIAS, slot0_1.onRemoveAimBias)

	slot0_1._camEventId = pg.CameraFixMgr.GetInstance():bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function ()
		slot0_1._dataProxy:OnCameraRatioUpdate()
	end)
end

slot7_0.RemoveEvent = function(slot0)
	slot0._leftFleet:UnregisterEventListener(slot0, slot1_0.SONAR_SCAN)
	slot0._leftFleet:UnregisterEventListener(slot0, slot1_0.SONAR_UPDATE)
	slot0._leftFleet:UnregisterEventListener(slot0, slot1_0.ADD_AIM_BIAS)
	slot0._leftFleet:UnregisterEventListener(slot0, slot1_0.REMOVE_AIM_BIAS)
	slot0._leftFleet:UnregisterEventListener(slot0, slot2_0.FLEET_MOVE_TO)
	slot0._leftFleet:UnregisterEventListener(slot0, slot2_0.UPDATE_CARD_TARGET_FILTER)
	slot0._leftFleet:UnregisterEventListener(slot0, slot1_0.ON_BOARD_CLICK)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.STAGE_DATA_INIT_FINISH)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_BULLET)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_AIR_CRAFT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_AIR_FIGHTER)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_AREA)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_AREA)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_EFFECT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_SHELTER)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_SHELTER)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ANTI_AIR_AREA)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.UPDATE_HOSTILE_SUBMARINE)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_CAMERA_FX)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_AIM_BIAS)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_AIM_BIAS)
	slot0._cameraUtil:UnregisterEventListener(slot0, slot1_0.CAMERA_FOCUS_RESET)
	slot0._cameraUtil:UnregisterEventListener(slot0, slot1_0.BULLET_TIME)
	pg.CameraFixMgr.GetInstance():disconnect(slot0._camEventId)
end

slot7_0.onStageInitFinish = function(slot0, slot1)
	slot0._leftFleet = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
	slot0._leftFleetMotion = slot0._leftFleet:GetMotion()

	slot0:InitCamera()
	slot0._leftFleet:RegisterEventListener(slot0, slot1_0.SONAR_SCAN, slot0.onSonarScan)
	slot0._leftFleet:RegisterEventListener(slot0, slot1_0.SONAR_UPDATE, slot0.onUpdateHostileSubmarine)
	slot0._leftFleet:RegisterEventListener(slot0, slot1_0.ADD_AIM_BIAS, slot0.onAddAimBias)
	slot0._leftFleet:RegisterEventListener(slot0, slot1_0.REMOVE_AIM_BIAS, slot0.onRemoveAimBias)
	slot0._leftFleet:RegisterEventListener(slot0, slot2_0.FLEET_MOVE_TO, slot0.onUpdateMoveMark)
	slot0._leftFleet:RegisterEventListener(slot0, slot2_0.ON_BOARD_CLICK, slot0.onBoardClick)
	slot0._leftFleet:RegisterEventListener(slot0, slot2_0.UPDATE_CARD_TARGET_FILTER, slot0.onUpdateSkillAim)
	slot0:InitPopNumPool()
end

slot7_0.onAddUnit = function(slot0, slot1)
	slot0._characterFactoryList[slot1.Data.type]:CreateCharacter(slot1.Data)
end

slot7_0.onRemoveUnit = function(slot0, slot1)
	local slot2, slot4
	slot2 = slot1.Data.UID
	slot3 = slot1.Data.deadReason
	slot4 = slot0._characterList[slot2]

	if slot4 then
		slot4:GetFactory():RemoveCharacter(slot4, slot3)

		slot0._characterList[slot2] = nil
	end
end

slot7_0.onRemoveAircraft = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.UID
	slot3 = slot0._aircraftList[slot2]

	if slot3 then
		slot3:GetFactory():RemoveCharacter(slot3)

		slot0._aircraftList[slot2] = nil
	end
end

slot7_0.onRemoveAirFighter = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.UID
	slot3 = slot0._aircraftList[slot2]

	if slot3 then
		slot3:GetFactory():RemoveCharacter(slot3)

		slot0._aircraftList[slot2] = nil
	end
end

slot7_0.onRemoveBullet = function(slot0, slot1)
	slot0:RemoveBullet(slot1.Data.UID)
end

slot7_0.onAddArea = function(slot0, slot1)
	slot0:AddArea(slot1.Data.area, slot1.Data.FXID)
end

slot7_0.onRemoveArea = function(slot0, slot1)
	slot0:RemoveArea(slot1.Data.id)
end

slot7_0.onAddEffect = function(slot0, slot1)
	slot0:AddEffect(slot1.Data.FXID, slot1.Data.position, slot1.Data.localScale)
end

slot7_0.onAddShelter = function(slot0, slot1)
	local slot2, slot3, slot4, slot6, slot7
	slot2 = slot1.Data.shelter
	slot3, slot4 = slot0._fxPool:GetFX(slot2:GetFXID())

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot3, slot2:GetPosition():Add(slot4), true)

	if slot2:GetIFF() == slot4_0.FOE_CODE then
		slot6 = slot3.transform
		slot7 = slot6.localEulerAngles
		slot7.y = 180
		slot6.localEulerAngles = slot7
	end

	slot0._shelterList[slot2:GetUniqueID()] = slot3
end

slot7_0.onRemoveShleter = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.uid
	slot3 = slot0._shelterList[slot2]

	if slot3 then
		slot0_0.Battle.BattleResourceManager.GetInstance():DestroyOb(slot3)

		slot0._shelterList[slot2] = nil
	end
end

slot7_0.onAntiAirArea = function(slot0, slot1)
	local slot2
	slot2 = slot1.Data.isShow

	if slot2 ~= nil then
		slot0._antiAirArea.gameObject:SetActive(slot1.Data.isShow)

		if slot2 == true then
			slot3 = slot0._leftFleet:GetFleetAntiAirWeapon():GetRange() * 2
			slot0._antiAirAreaTF.localScale = Vector3(slot3, 0, slot3)
		end
	end
end

slot7_0.onAntiAirOverload = function(slot0, slot1)
	local slot3
	slot3 = slot0._antiAirAreaTF:Find("Quad"):GetComponent(typeof(Animator))

	if slot1.Dispatcher:IsOverLoad() then
		slot3.enabled = false
	else
		slot3.enabled = true
	end
end

slot7_0.onUpdateHostileSubmarine = function(slot0, slot1)
	slot0:updateSonarView()
end

slot7_0.updateSonarView = function(slot0)
	local slot1, slot3, slot4
	slot1 = slot0._dataProxy:GetEnemySubmarineCount() > 0
	slot0._sonarActive = slot1

	for slot5, slot6 in pairs(slot0._characterList) do
		slot6:SonarAcitve(slot1)
	end

	slot3 = slot0._leftFleet:GetFleetSonar():GetCurrentState() ~= slot0_0.Battle.BattleFleetStaticSonar.STATE_DISABLE and slot1

	slot0._anitSubArea.gameObject:SetActive(slot3)

	if slot3 then
		slot4 = slot0._leftFleet:GetFleetSonar():GetRange()
		slot0._anitSubAreaTF.localScale = Vector3(slot4, 0, slot4)
	end
end

slot7_0.onSonarScan = function(slot0_1, slot1)
	local slot5, slot6
	if slot1.Data.indieSonar then
		local slot4_1
		slot4_1 = slot0_1._fxPool:GetFX("AntiSubArea").transform
		slot4_1.localScale = Vector3(100, 0, 100)

		SetActive(slot4_1:Find("static"), false)

		slot5 = slot4_1:Find("Quad")
		slot6 = slot5:GetComponent(typeof(Animator))
		slot6.enabled = true

		slot6:Play("antiSubZoom", -1, 0)

		slot0_1._anitSubAreaTFList[slot4_1] = true

		slot5:GetComponent("DftAniEvent"):SetEndEvent(function (slot0)
			slot0_1._anitSubAreaTFList[slot4_1] = nil
		end)

		return
	end

	if slot0_1._antiSubScanAnima and slot0_1._sonarActive then
		slot0_1._antiSubScanAnima.enabled = true

		slot0_1._antiSubScanAnima:Play("antiSubZoom", -1, 0)
	end
end

slot7_0.onAddAimBias = function(slot0, slot1)
	slot0._aimBiasTFList[slot1.Data.aimBias] = {
		tf = slot0._fxPool:GetFX("AimBiasArea").transform,
		vector = Vector3(5, 0, 5)
	}
end

slot7_0.onRemoveAimBias = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.aimBias
	slot3 = slot0._aimBiasTFList[slot2]

	if slot3 then
		slot0_0.Battle.BattleResourceManager.GetInstance():DestroyOb(slot3.tf.gameObject)

		slot0._aimBiasTFList[slot2] = nil
	end
end

slot7_0.onUpdateMoveMark = function(slot0, slot1)
	local slot2
	slot2 = slot1.Data.pos

	if not slot0._moveMarkFXTF then
		slot0._moveMarkFX = slot0._fxPool:GetFX("kapai_weizhi")
		slot0._moveMarkFXTF = slot0._moveMarkFX.transform
	end

	if slot2 then
		setActive(slot0._moveMarkFXTF, true)

		slot0._moveMarkFXTF.position = slot2
	else
		setActive(slot0._moveMarkFXTF, false)
	end
end

slot7_0.onBoardClick = function(slot0, slot1)
	local slot3, slot4
	slot3 = slot1.Data.click
	slot4 = slot0._leftFleet:GetCardPuzzleComponent():GetTouchScreenPoint()

	if slot3 == slot0_0.Battle.CardPuzzleBoardClicker.CLICK_STATE_CLICK then
		slot0._clickMarkFxTF = slot0._fxPool:GetFX("kapai_weizhi").transform
		slot0._clickMarkFxTF.position = slot4
	elseif slot3 == slot0_0.Battle.CardPuzzleBoardClicker.CLICK_STATE_DRAG then
		slot0._clickMarkFxTF.position = slot4
	elseif slot3 == slot0_0.Battle.CardPuzzleBoardClicker.CLICK_STATE_RELEASE and slot0._clickMarkFxTF then
		slot0_0.Battle.BattleResourceManager.GetInstance():DestroyOb(slot0._clickMarkFxTF.gameObject)
	end
end

slot7_0.onCameraFocusReset = function(slot0, slot1)
	slot0:ResetFocus()
end

slot7_0.onAddCameraFX = function(slot0, slot1)
	slot0:AddCameraFX(slot1.Data.orderDiff, slot1.Data.FXID, slot1.Data.position, slot1.Data.localScale)
end

slot7_0.AddCameraFX = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot0._fxPool:GetFX(slot2)
	slot6 = slot0._cameraUtil:Add2Camera(slot5, slot1)
	slot4 = slot4 or 1
	slot5.transform.localScale = Vector3(slot4 / slot6.x, slot4 / slot6.y, slot4 / slot6.z)

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot5, slot3, true)
end

slot7_0.onUpdateSkillAim = function(slot0, slot1)
	slot0._cardAimTargetFilter = slot1.Data.targetFilterList
end

slot7_0.Update = function(slot0)
	for slot4, slot5 in pairs(slot0._characterList) do
		slot5:Update()
	end

	for slot4, slot5 in pairs(slot0._aircraftList) do
		slot5:Update()
	end

	for slot4, slot5 in pairs(slot0._bulletList) do
		slot5:Update()
	end

	for slot4, slot5 in pairs(slot0._areaList) do
		slot5:Update()
	end

	for slot4, slot5 in ipairs(slot0._arcEffectList) do
		slot5:Update()
	end

	slot0:updateCardAim()
	slot0:UpdateAntiAirArea()
	slot0:UpdateAimBiasArea()
	slot0:UpdateFlagShipMark()
end

slot7_0.UpdatePause = function(slot0)
	for slot4, slot5 in pairs(slot0._characterList) do
		slot5:UpdateUIComponentPosition()
		slot5:UpdateHPBarPosition()
	end

	for slot4, slot5 in pairs(slot0._aircraftList) do
		slot5:UpdateUIComponentPosition()

		if slot5:GetUnitData():GetUniqueID() == slot4_0.FOE_CODE then
			slot5:UpdateHPBarPosition()
		end
	end

	slot0:UpdateFlagShipMark()
end

slot7_0.UpdateEscapeOnly = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0._characterList) do
		if slot6.__name == slot0_0.Battle.BattleEnemyCharacter.__name or slot6.__name == slot0_0.Battle.BattleBossCharacter.__name then
			slot6:Update(slot1)
		end
	end
end

slot7_0.Pause = function(slot0)
	slot0:PauseCharacterAction(true)

	for slot4, slot5 in pairs(slot0._areaList) do
		for slot10, slot11 in ipairs(slot5._go:GetComponentsInChildren(typeof(ParticleSystem)):ToTable()) do
			slot11:Pause()
		end
	end

	slot0._cameraUtil:PauseShake()

	for slot4, slot5 in ipairs(slot0._arcEffectList) do
		for slot10, slot11 in ipairs(slot5._go:GetComponentsInChildren(typeof(ParticleSystem)):ToTable()) do
			slot11:Pause()
		end
	end

	for slot4, slot5 in pairs(slot0._particleBulletList) do
		for slot10, slot11 in ipairs(slot4._go:GetComponentsInChildren(typeof(ParticleSystem)):ToTable()) do
			slot11:Pause()
		end
	end
end

slot7_0.Resume = function(slot0)
	slot0:PauseCharacterAction(false)

	for slot4, slot5 in pairs(slot0._areaList) do
		for slot10, slot11 in ipairs(slot5._go:GetComponentsInChildren(typeof(ParticleSystem)):ToTable()) do
			slot11:Pause()
		end
	end

	slot0._cameraUtil:ResumeShake()

	for slot4, slot5 in ipairs(slot0._arcEffectList) do
		for slot10, slot11 in ipairs(slot5._go:GetComponentsInChildren(typeof(ParticleSystem)):ToTable()) do
			slot11:Pause()
		end
	end

	for slot4, slot5 in pairs(slot0._particleBulletList) do
		for slot10, slot11 in ipairs(slot4._go:GetComponentsInChildren(typeof(ParticleSystem)):ToTable()) do
			slot11:Pause()
		end
	end
end

slot7_0.onBulletTime = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1.Data
	slot3 = slot2.key
	slot4 = slot2.speed

	if slot4 then
		slot5 = slot2.exemptUnit:GetUniqueID()

		slot5_0.AppendIFFFactor(slot4_0.FOE_CODE, slot3, slot4)
		slot5_0.AppendIFFFactor(slot4_0.FRIENDLY_CODE, slot3, slot4)

		for slot9, slot10 in pairs(slot0._characterList) do
			if slot9 == slot5 then
				slot10:SetAnimaSpeed(1 / slot4)

				break
			end
		end
	else
		slot5_0.RemoveIFFFactor(slot4_0.FOE_CODE, slot3)
		slot5_0.RemoveIFFFactor(slot4_0.FRIENDLY_CODE, slot3)

		for slot8, slot9 in pairs(slot0._characterList) do
			slot9:SetAnimaSpeed(1)
		end

		for slot8, slot9 in pairs(slot0._bulletList) do
			slot9:SetAnimaSpeed(1)
		end
	end
end

slot7_0.ResetFocus = function(slot0)
	slot5_0.RemoveIFFFactor(slot4_0.FOE_CODE, slot4_0.SPEED_FACTOR_FOCUS_CHARACTER)
	slot5_0.RemoveIFFFactor(slot4_0.FRIENDLY_CODE, slot4_0.SPEED_FACTOR_FOCUS_CHARACTER)

	for slot4, slot5 in pairs(slot0._characterList) do
		slot5:SetAnimaSpeed(1)
	end

	for slot4, slot5 in pairs(slot0._bulletList) do
		slot5:SetAnimaSpeed(1)
	end

	slot0._cameraUtil:ZoomCamara(nil, nil, slot4_0.CAM_RESET_DURATION)
end

slot7_0.UpdateFlagShipMark = function(slot0)
	slot0._goFlagShipMarkTf.position = slot5_0.CameraPosToUICamera(slot0.FlagShipUIPos:Copy(slot0._leftFleetMotion:GetPos())):Add(slot8_0)
end

slot7_0.UpdateAntiAirArea = function(slot0)
	slot0._antiAirAreaTF.position = slot0._leftFleetMotion:GetPos()

	for slot4, slot5 in pairs(slot0._anitSubAreaTFList) do
		slot4.position = slot0._leftFleetMotion:GetPos()
	end
end

slot7_0.UpdateAimBiasArea = function(slot0)
	local slot6, slot10
	for slot4, slot5 in pairs(slot0._aimBiasTFList) do
		slot6 = slot5.tf
		slot7 = slot5.vector
		slot9 = slot4:GetRange() * 2

		slot7:Set(slot9, 0, slot9)

		slot6.position = slot4:GetPosition()
		slot6.localScale = slot7
		slot10 = slot4:GetCurrentState()

		if slot10 ~= slot5.cacheState then
			setActive(slot6:Find("suofang/Quad"), slot10 ~= slot4.STATE_SKILL_EXPOSE)
		end

		slot5.cacheState = slot10
	end
end

slot7_0.updateCardAim = function(slot0)
	local slot1, slot7, slot8, slot13
	slot1 = {}

	for slot5, slot6 in pairs(slot0._cardAimTargetFilter) do
		slot7 = slot6_0.TargetFleetIndex(nil, {
			fleetPos = slot5
		})[1]

		for slot11, slot12 in ipairs(slot6) do
			slot13 = nil

			for slot17, slot18 in ipairs(slot12) do
				slot13 = slot6_0[slot18](slot7, nil, slot13)
			end

			for slot17, slot18 in ipairs(slot13) do
				slot1[slot18:GetUniqueID()] = true
			end
		end
	end

	for slot5, slot6 in pairs(slot0._cardAimTargetList) do
		if not slot1[slot5] then
			Object.Destroy(go(slot6))

			slot0._cardAimTargetList[slot5] = nil
		end
	end

	for slot5, slot6 in pairs(slot1) do
		slot7 = slot0._cardAimTargetList[slot5]
		slot7 = slot7 or slot0:InstantiateCharacterComponent("SkillAimContainer/SkillAim").transform
		slot0._cardAimTargetList[slot5] = slot7
		slot8 = slot0._characterList[slot5]

		if slot8 then
			slot7.position = slot8:GetReferenceVector(slot8.AIM_OFFSET)
		end
	end
end

slot7_0.AddBullet = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:GetBulletData()

	if slot1.__name == slot0_0.Battle.BattleScaleBullet.__name then
		slot1:TraceLifecycle("scene.add.begin", slot0)
	end

	slot0._bulletList[slot2:GetUniqueID()] = slot1

	if slot1.__name == slot0_0.Battle.BattleScaleBullet.__name then
		slot1:TraceLifecycle("scene.add.registered", slot0)
	end

	slot3 = slot1:GetGO()

	if slot3 and slot3:GetComponent(typeof(ParticleSystem)) then
		slot0._particleBulletList[slot1] = true
	end

	if slot5_0.focusExemptList[slot2:GetSpeedExemptKey()] then
		slot1:SetAnimaSpeed(1 / slot0._state:GetTimeScaleRate())
	end
end

slot7_0.RemoveBullet = function(slot0, slot1)
	local slot2
	slot2 = slot0._bulletList[slot1]

	if slot2 then
		if slot2.__name == slot0_0.Battle.BattleScaleBullet.__name then
			slot2:TraceLifecycle("scene.remove.begin", slot0)
		end

		slot0._particleBulletList[slot2] = nil

		slot2:GetFactory():RemoveBullet(slot2)
	end

	slot0._bulletList[slot1] = nil

	if slot2 and slot2.__name == slot0_0.Battle.BattleScaleBullet.__name then
		slot2:TraceLifecycle("scene.remove.end", slot0)
	end
end

slot7_0.GetBulletRoot = function(slot0)
	return slot0._bulletContainer
end

slot7_0.EnablePopContainer = function(slot0, slot1, slot2)
	setActive(slot0._state:GetUI()._tf:Find(slot1), slot2)
end

slot7_0.AddPlayerCharacter = function(slot0, slot1)
	local slot2
	slot0:AppendCharacter(slot1)

	slot2 = slot0._dataProxy:GetInitData().battleType
	slot3 = slot1:GetUnitData():IsMainFleetUnit()

	if slot2 == SYSTEM_DUEL then
		-- Nothing
	elseif slot2 == SYSTEM_SUBMARINE_RUN or slot2 == SYSTEM_SUB_ROUTINE then
		slot1:SetBarHidden(false, false)
	else
		slot1:SetBarHidden(not slot3, slot3)
	end
end

slot7_0.AddEnemyCharacter = function(slot0, slot1)
	slot0:AppendCharacter(slot1)
end

slot7_0.AppendCharacter = function(slot0, slot1)
	slot0._characterList[slot1:GetUnitData():GetUniqueID()] = slot1
end

slot7_0.InstantiateCharacterComponent = function(slot0, slot1)
	slot3 = slot0._state:GetUI()._tf:Find(slot1)

	return cloneTplTo(slot3, slot3.parent).gameObject
end

slot7_0.GetCharacterList = function(slot0)
	return slot0._characterList
end

slot7_0.GetPopNumPool = function(slot0)
	return slot0._popNumMgr
end

slot7_0.PauseCharacterAction = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0._characterList) do
		slot6:PauseActionAnimation(slot1)
	end
end

slot7_0.GetCharacter = function(slot0, slot1)
	return slot0._characterList[slot1]
end

slot7_0.GetAircraft = function(slot0, slot1)
	return slot0._aircraftList[slot1]
end

slot7_0.AddAirCraftCharacter = function(slot0, slot1)
	slot0._aircraftList[slot1:GetUnitData():GetUniqueID()] = slot1
end

slot7_0.AddArea = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0._fxPool:GetFX(slot2)
	slot4 = pg.effect_offset[slot2]
	slot5 = false

	if slot4 and slot4.top_cover_offset == true then
		slot5 = true
	end

	slot0._areaList[slot1:GetUniqueID()] = slot0_0.Battle.BattleEffectArea.New(slot3, slot1, slot5)
end

slot7_0.RemoveArea = function(slot0, slot1)
	if slot0._areaList[slot1] then
		slot0._areaList[slot1]:Dispose()

		slot0._areaList[slot1] = nil
	end
end

slot7_0.AddEffect = function(slot0, slot1, slot2, slot3)
	slot4 = slot0._fxPool:GetFX(slot1)
	slot3 = slot3 or 1
	slot4.transform.localScale = Vector3(slot3, 1, slot3)

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot4, slot2, true)
end

slot7_0.AddArcEffect = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot6_1
	slot6_1 = slot0_0.Battle.BattleArcEffect.New(slot0_1._fxPool:GetFX(slot1), slot2, slot3, slot4)

	slot6_1:ConfigCallback(function ()
		slot0_1:RemoveArcEffect(slot6_1)
	end)
	table.insert(slot0_1._arcEffectList, slot6_1)
end

slot7_0.RemoveArcEffect = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0._arcEffectList) do
		if slot6 == slot1 then
			slot6:Dispose()
			table.remove(slot0._arcEffectList, slot5)

			break
		end
	end
end

slot7_0.Reinitialize = function(slot0)
	slot0:Clear()
	slot0:Init()
end

slot7_0.AllBulletNeutralize = function(slot0)
	local slot1
	for slot4, slot5 in pairs(slot0._characterList) do
		if slot5.__name == slot0_0.Battle.BattlePlayerCharacter.__name or slot5.__name == slot0_0.Battle.BattleSubCharacter.__name then
			slot5:DisableWeaponTrack()
		end
	end

	slot0._antiAirArea:SetActive(false)

	slot1 = 0

	for slot5, slot6 in pairs(slot0._bulletList) do
		slot1 = slot1 + 1

		slot6:Neutrailze()
	end

	slot0_0.Battle.BattleBulletFactory.NeutralizeBullet()
end

slot7_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0._characterList) do
		slot5:GetFactory():RemoveCharacter(slot5)
	end

	for slot4, slot5 in pairs(slot0._aircraftList) do
		slot5:GetFactory():RemoveCharacter(slot5)
	end

	slot0._characterList = nil
	slot0._characterFactoryList = nil

	for slot4, slot5 in pairs(slot0._bulletList) do
		slot0:RemoveBullet(slot4)
	end

	for slot5, slot6 in pairs(slot0_0.Battle.BattleBulletFactory.GetFactoryList()) do
		slot6:Clear()
	end

	slot0._fxPool:Clear()

	for slot5, slot6 in pairs(slot0._areaList) do
		slot0:RemoveArea(slot5)
	end

	slot0._areaList = nil

	for slot5, slot6 in ipairs(slot0._arcEffectList) do
		slot6:Dispose()
	end

	slot0._arcEffectList = nil

	for slot5, slot6 in pairs(slot0._cardAimTargetList) do
		Object.Destroy(go(slot6))
	end

	slot0._cardAimTargetList = nil

	slot0_0.Battle.BattleCharacterFXContainersPool.GetInstance():Clear()
	slot0._popNumMgr:Clear()
	slot0_0.Battle.BattleHPBarManager.GetInstance():Clear()
	slot0_0.Battle.BattleArrowManager.GetInstance():Clear()

	slot0._anitSubAreaTFList = nil
end

slot7_0.Dispose = function(slot0)
	slot0:Clear()
	slot0:RemoveEvent()
	slot7_0.super.Dispose(slot0)
end
