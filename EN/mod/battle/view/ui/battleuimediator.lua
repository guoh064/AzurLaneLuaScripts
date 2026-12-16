local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleEvent
slot2_0 = slot0_0.Battle.BattleUnitEvent
slot3_0 = slot0_0.Battle.BattleConst
slot4_0 = slot0_0.Battle.BattleVariable
slot5_0 = slot0_0.Battle.BattleConfig
slot6_0 = slot0_0.Battle.BattleCardPuzzleEvent
slot7_0 = 0.12
slot8_0 = class("BattleUIMediator", slot0_0.MVC.Mediator)
slot0_0.Battle.BattleUIMediator = slot8_0
slot8_0.__name = "BattleUIMediator"

slot8_0.Ctor = function(slot0)
	slot8_0.super.Ctor(slot0)
end

slot8_0.SetBattleUI = function(slot0)
	slot0._ui = slot0._state:GetUI()
end

slot8_0.Initialize = function(slot0)
	slot8_0.super.Initialize(slot0)

	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)
	slot0._uiMGR = pg.UIMgr.GetInstance()
	slot0._fxPool = slot0_0.Battle.BattleFXPool.GetInstance()
	slot0._updateViewList = {}

	slot0:SetBattleUI()
	slot0:AddUIEvent()
	slot0:InitCamera()
	slot0:InitGuide()
end

slot8_0.Reinitialize = function(slot0)
	slot0._skillView:Dispose()
end

slot8_0.EnableComponent = function(slot0, slot1)
	slot0._ui._tf:Find("PauseBtn"):GetComponent(typeof(Button)).enabled = slot1

	slot0._skillView:EnableWeaponButton(slot1)
end

slot8_0.EnableJoystick = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot0._stickController.enabled = slot1
	slot0._joystickVisible = slot1 or slot2 == true

	slot0._uiMGR:SetStickPosition(0, 0)

	slot3 = slot0._joystick:GetComponent(typeof(Animation))

	if slot3 then
		slot3.enabled = slot0._joystickVisible
	end

	slot4 = slot0._joystick:GetComponent(typeof(Animator))

	if slot4 then
		slot4.enabled = slot0._joystickVisible
	end

	setActive(slot0._joystick, slot0._joystickVisible)

	slot5 = slot0._joystick:Find("Area/BG/spine")

	if slot5 then
		slot6 = slot5:GetComponent(typeof(SpineAnimUI))

		if slot0._joystickVisible then
			slot6:SetAction("cut_in", 0)
		end
	end
end

slot8_0.EnableWeaponButton = function(slot0, slot1)
	slot0._skillView:EnableWeaponButton(slot1)
end

slot8_0.EnableSkillFloat = function(slot0, slot1)
	slot0._ui:EnableSkillFloat(slot1)
end

slot8_0.GetAppearFX = function(slot0)
	return slot0._appearEffect
end

slot8_0.DisableComponent = function(slot0)
	slot0._ui._tf:Find("PauseBtn"):GetComponent(typeof(Button)).enabled = false

	slot0._skillView:DisableWeapnButton()
	SetActive(slot0._ui._tf:Find("HPBarContainer"), false)
	SetActive(slot0._ui._tf:Find("flagShipMark"), false)

	if slot0._jammingView then
		slot0._jammingView:Eliminate(false)
	end

	if slot0._inkView then
		slot0._inkView:SetActive(false)
	end
end

slot8_0.ActiveDebugConsole = function(slot0)
	slot0._debugConsoleView:SetActive(true)
end

slot8_0.OpeningEffect = function(slot0_1, slot1_1, slot2)
	local slot3
	slot0_1._uiMGR:SetActive(false)

	if slot2 == SYSTEM_SUBMARINE_RUN then
		slot0_1._skillView:SubmarineButton()

		slot3 = slot5_0.JOY_STICK_DEFAULT_PREFERENCE
		slot0_1._joystick.anchorMin = Vector2(slot3.x, slot3.y)
		slot0_1._joystick.anchorMax = Vector2(slot3.x, slot3.y)
	elseif slot2 == SYSTEM_SUB_ROUTINE then
		slot0_1._skillView:SubRoutineButton()
	elseif slot2 == SYSTEM_AIRFIGHT then
		slot0_1._skillView:AirFightButton()
	elseif slot2 == SYSTEM_DEBUG then
		slot0_1._skillView:NormalButton()
	elseif slot2 == SYSTEM_CARDPUZZLE then
		slot0_1._skillView:CardPuzzleButton()
	else
		slot3 = pg.SeriesGuideMgr.GetInstance()

		if slot3.currIndex and slot3:isEnd() then
			slot0_1._skillView:NormalButton()
		else
			slot0_1._skillView:CustomButton(slot0_1._dataProxy:GetDungeonData().skill_hide or {})
		end
	end

	LeanTween.delayedCall(slot5_0.COMBAT_DELAY_ACTIVE, System.Action(function ()
		slot0_1._uiMGR:SetActive(true)
		slot0_1:EnableComponent(true)

		if slot1_1 then
			slot1_1()
		end
	end))
	SetActive(slot0_1._ui._go, true)
	slot0_1._skillView:ButtonInitialAnima()
end

slot8_0.InitScene = function(slot0)
	slot0._mapId = slot0._dataProxy._mapId
	slot0._seaView = slot0_0.Battle.BattleMap.New(slot0._mapId)
end

slot8_0.InitJoystick = function(slot0_1)
	local slot1, slot2, slot3, slot5, slot6, slot7
	slot0_1._joystick = slot0_1._ui._tf:Find("Stick")
	slot1 = slot5_0.JOY_STICK_DEFAULT_PREFERENCE
	slot2 = slot0_1._joystick
	slot5 = PlayerPrefs.GetFloat("joystick_anchorX", slot1.x)
	slot6 = PlayerPrefs.GetFloat("joystick_anchorY", slot1.y)
	slot3 = 1 * PlayerPrefs.GetFloat("joystick_scale", slot1.scale)
	slot0_1._joystick.localScale = Vector3(slot3, slot3, 1)

	originalPrint("scale: ", slot0_1._joystick.localScale)

	slot2.anchoredPosition = slot2.anchoredPosition * slot3
	slot0_1._joystick.anchorMin = Vector2(slot5, slot6)
	slot0_1._joystick.anchorMax = Vector2(slot5, slot6)
	slot0_1._stickController = slot0_1._joystick:GetComponent("StickController")

	slot0_1._uiMGR:AttachStickOb(slot0_1._joystick)

	slot7 = slot0_1._joystick:Find("Area/BG/spine")

	if slot7 then
		local slot8_1
		slot8_1 = slot7:GetComponent(typeof(SpineAnimUI))

		slot8_1:SetActionCallBack(function (slot0)
			if slot0 == "finish" then
				if slot0_1._stickController.enabled or slot0_1._joystickVisible then
					slot8_1:SetAction("normal", 0)
				else
					SetActive(slot0_1._joystick, false)
				end
			end
		end)
	end
end

slot8_0.InitTimer = function(slot0)
	if slot0._dataProxy:GetInitData().battleType == SYSTEM_DUEL then
		slot0._timerView = slot0_0.Battle.BattleTimerView.New(slot0._ui._tf:Find("DuelTimer"))
	else
		slot0._timerView = slot0_0.Battle.BattleTimerView.New(slot0._ui._tf:Find("Timer"))
	end
end

slot8_0.InitEnemyHpBar = function(slot0)
	slot0._enemyHpBar = slot0_0.Battle.BattleEnmeyHpBarView.New(slot0._ui._tf:Find("EnemyHPBar"))
end

slot8_0.InitAirStrikeIcon = function(slot0)
	slot0._airStrikeView = slot0_0.Battle.BattleAirStrikeIconView.New(slot0._ui._tf:Find("AirFighterContainer/AirStrikeIcon"))
	slot0._airSupportTF = slot0._ui._tf:Find("AirSupportLabel")
end

slot8_0.InitCommonWarning = function(slot0)
	slot0._warningView = slot0_0.Battle.BattleCommonWarningView.New(slot0._ui._tf:Find("WarningView"))
	slot0._updateViewList[slot0._warningView] = true
end

slot8_0.InitScoreBar = function(slot0)
	slot0._scoreBarView = slot0_0.Battle.BattleScoreBarView.New(slot0._ui._tf:Find("DodgemCountBar"))
end

slot8_0.InitAirFightScoreBar = function(slot0)
	slot0._scoreBarView = slot0_0.Battle.BattleScoreBarView.New(slot0._ui._tf:Find("AirFightCountBar"))
end

slot8_0.InitAutoBtn = function(slot0)
	local slot1, slot2, slot3, slot4
	slot0._autoBtn = slot0._ui._tf:Find("AutoBtn")
	slot1 = slot5_0.AUTO_DEFAULT_PREFERENCE
	slot2 = PlayerPrefs.GetFloat("auto_scale", slot1.scale)
	slot3 = PlayerPrefs.GetFloat("auto_anchorX", slot1.x)
	slot4 = PlayerPrefs.GetFloat("auto_anchorY", slot1.y)
	slot0._autoBtn.localScale = Vector3(slot2, slot2, 1)
	slot0._autoBtn.anchorMin = Vector2(slot3, slot4)
	slot0._autoBtn.anchorMax = Vector2(slot3, slot4)
end

slot8_0.InitDuelRateBar = function(slot0)
	slot0._duelRateBar = slot0_0.Battle.BattleDuelDamageRateView.New(slot0._ui._tf:Find("DuelDamageRate"))

	return slot0._duelRateBar
end

slot8_0.InitSimulationBuffCounting = function(slot0)
	slot0._simulationBuffCountView = slot0_0.Battle.BattleSimulationBuffCountView.New(slot0._ui._tf:Find("SimulationWarning"))

	return slot0._simulationBuffCountView
end

slot8_0.InitMainDamagedView = function(slot0)
	slot0._mainDamagedView = slot0_0.Battle.BattleMainDamagedView.New(slot0._ui._tf:Find("HPWarning"))
end

slot8_0.InitInkView = function(slot0, slot1)
	slot0._inkView = slot0_0.Battle.BattleInkView.New(slot0._ui._tf:Find("InkContainer"))

	slot1:RegisterEventListener(slot0, slot1_0.FLEET_HORIZON_UPDATE, slot0.onFleetHorizonUpdate)
end

slot8_0.InitDebugConsole = function(slot0)
	slot0._debugConsoleView = slot0._debugConsoleView or slot0_0.Battle.BattleDebugConsole.New(slot0._ui._tf:Find("Debug_Console"), slot0._state)
end

slot8_0.InitCameraGestureSlider = function(slot0)
	slot0._gesture = slot0_0.Battle.BattleCameraSlider.New(slot0._ui._tf:Find("CameraController"))

	slot0_0.Battle.BattleCameraUtil.GetInstance():SetCameraSilder(slot0._gesture)
	slot0._cameraUtil:SwitchCameraPos("FOLLOW_GESTURE")
end

slot8_0.InitAlchemistAPView = function(slot0)
	local slot1
	if not slot0._alchemistAP then
		slot1 = slot0_0.Battle.BattleResourceManager.GetInstance():InstReisalinAPUI()

		setParent(slot1, slot0._ui.uiCanvas, false)

		slot0._alchemistAP = slot0_0.Battle.BattleReisalinAPView.New(slot1.transform:Find("APPanel"))
	end
end

slot8_0.InitAlchemistManaView = function(slot0)
	local slot1
	if not slot0._alchemistMana then
		slot1 = slot0_0.Battle.BattleResourceManager.GetInstance():InstYumiaManaUI()

		setParent(slot1, slot0._ui.uiCanvas, false)

		slot0._alchemistMana = slot0_0.Battle.BattleYumiaManaView.New(slot1.transform:Find("ManaPanel"))
	end
end

slot8_0.InitGuide = function(slot0)
end

slot8_0.InitCamera = function(slot0)
	slot0._camera = pg.UIMgr.GetInstance():GetMainCamera():GetComponent(typeof(Camera))
	slot0._uiCamera = GameObject.Find("UICamera"):GetComponent(typeof(Camera))
	slot0._cameraUtil = slot0_0.Battle.BattleCameraUtil.GetInstance()

	slot0._cameraUtil:RegisterEventListener(slot0, slot1_0.CAMERA_FOCUS, slot0.onCameraFocus)
	slot0._cameraUtil:RegisterEventListener(slot0, slot1_0.SHOW_PAINTING, slot0.onShowPainting)
	slot0._cameraUtil:RegisterEventListener(slot0, slot1_0.BULLET_TIME, slot0.onBulletTime)
end

slot8_0.Update = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	if slot0._joystickVisible and not slot0._stickController.enabled then
		slot1 = slot0._dataProxy:GetFleetByIFF(slot5_0.FRIENDLY_CODE)
		slot2 = slot1:GetFleetVelocity()
		slot3 = 0
		slot4 = 0

		if slot2 > 0 then
			slot5 = slot1:GetMotion():GetSpeed()
			slot3 = slot5.x / slot2
			slot4 = slot5.z / slot2
		end

		slot0._uiMGR:SetStickPosition(slot3, slot4, Time.deltaTime * 2 / slot7_0)
	end

	for slot4, slot5 in pairs(slot0._updateViewList) do
		slot4:Update()
	end
end

slot8_0.AddUIEvent = function(slot0)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.STAGE_DATA_INIT_FINISH, slot0.onStageInit)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.COMMON_DATA_INIT_FINISH, slot0.onCommonInit)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.ADD_FLEET, slot0.onAddFleet)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.ADD_UNIT, slot0.onAddUnit)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.REMOVE_UNIT, slot0.onRemoveUnit)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.HIT_ENEMY, slot0.onEnemyHit)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.ADD_AIR_FIGHTER_ICON, slot0.onAddAirStrike)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.REMOVE_AIR_FIGHTER_ICON, slot0.onRemoveAirStrike)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_AIR_SUPPORT_LABEL, slot0.onUpdateAirSupportLabel)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_HOSTILE_SUBMARINE, slot0.onUpdateHostileSubmarine)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_ENVIRONMENT_WARNING, slot0.onUpdateEnvironmentWarning)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_COUNT_DOWN, slot0.onUpdateCountDown)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.HIDE_INTERACTABLE_BUTTONS, slot0.OnHideButtons)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.ADD_UI_FX, slot0.OnAddUIFX)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.EDIT_CUSTOM_WARNING_LABEL, slot0.onEditCustomWarning)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.GRIDMAN_SKILL_FLOAT, slot0.onGridmanSkillFloat)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.SKILL_FLOAT_SPECIAL, slot0.onSkillFloatSpecial)
	slot0._dataProxy:RegisterEventListener(slot0, slot6_0.CARD_PUZZLE_INIT, slot0.OnCardPuzzleInit)
end

slot8_0.RemoveUIEvent = function(slot0)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.COMMON_DATA_INIT_FINISH)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.STAGE_DATA_INIT_FINISH)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_FLEET)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_UNIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.HIT_ENEMY)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.UPDATE_COUNT_DOWN)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_AIR_FIGHTER_ICON)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_AIR_FIGHTER_ICON)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.UPDATE_AIR_SUPPORT_LABEL)
	slot0._cameraUtil:UnregisterEventListener(slot0, slot1_0.SHOW_PAINTING)
	slot0._cameraUtil:UnregisterEventListener(slot0, slot1_0.CAMERA_FOCUS)
	slot0._cameraUtil:UnregisterEventListener(slot0, slot1_0.BULLET_TIME)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_SUBMARINE_WARINING)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.REMOVE_SUBMARINE_WARINING)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.UPDATE_DODGEM_SCORE)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.UPDATE_DODGEM_COMBO)
	slot0._userFleet:UnregisterEventListener(slot0, slot1_0.SHOW_BUFFER)
	slot0._userFleet:UnregisterEventListener(slot0, slot2_0.POINT_HIT_CHARGE)
	slot0._userFleet:UnregisterEventListener(slot0, slot2_0.POINT_HIT_CANCEL)
	slot0._userFleet:UnregisterEventListener(slot0, slot1_0.MANUAL_SUBMARINE_SHIFT)
	slot0._userFleet:UnregisterEventListener(slot0, slot1_0.FLEET_BLIND)
	slot0._userFleet:UnregisterEventListener(slot0, slot1_0.FLEET_HORIZON_UPDATE)
	slot0._userFleet:UnregisterEventListener(slot0, slot1_0.UPDATE_FLEET_ATTR)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.UPDATE_HOSTILE_SUBMARINE)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.UPDATE_ENVIRONMENT_WARNING)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.HIDE_INTERACTABLE_BUTTONS)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.ADD_UI_FX)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.EDIT_CUSTOM_WARNING_LABEL)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.GRIDMAN_SKILL_FLOAT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.SKILL_FLOAT_SPECIAL)
	slot0._dataProxy:UnregisterEventListener(slot0, slot6_0.CARD_PUZZLE_INIT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot6_0.UPDATE_FLEET_SHIP)
	slot0._dataProxy:UnregisterEventListener(slot0, slot6_0.COMMON_BUTTON_ENABLE)
	slot0._dataProxy:UnregisterEventListener(slot0, slot6_0.LONG_PRESS_BULLET_TIME)
	slot0._dataProxy:UnregisterEventListener(slot0, slot6_0.SHOW_CARD_DETAIL)
end

slot8_0.ShowSkillPainting = function(slot0, slot1, slot2, slot3)
	slot3 = slot3 or 1
	slot4 = nil

	if slot2 then
		if slot2.cutin_cover then
			slot4 = slot2.cutin_cover
		elseif slot2.cutin_cover_DAL then
			slot0._ui:CutInPaintingDAL(slot1:GetTemplate(), slot3, slot1:GetIFF(), slot2)

			return
		end
	end

	slot0._ui:CutInPainting(slot1:GetTemplate(), slot3, slot1:GetIFF(), slot4)
end

slot8_0.ShowSkillFloat = function(slot0, slot1, slot2, slot3)
	slot0._ui:SkillHrzPop(slot2, slot1, slot3)
end

slot8_0.ShowSkillFloatCover = function(slot0, slot1, slot2, slot3)
	slot0._ui:SkillHrzPopCover(slot2, slot1, slot3)
end

slot8_0.SeaSurfaceShift = function(slot0, slot1, slot2, slot3, slot4)
	slot0._seaView:ShiftSurface(slot1, slot2, slot3 or slot0_0.Battle.BattleConfig.calcInterval, slot4)
end

slot8_0.ShowAutoBtn = function(slot0)
	SetActive(slot0._autoBtn.transform, true)
	triggerToggle(slot0._autoBtn, slot0_0.Battle.BattleState.IsAutoBotActive(slot0:GetState():GetBattleType()))
end

slot8_0.ShowTimer = function(slot0)
	slot0._timerView:SetActive(true)
end

slot8_0.ShowDuelBar = function(slot0)
	slot0._duelRateBar:SetActive(true)
end

slot8_0.ShowSimulationView = function(slot0)
	slot0._simulationBuffCountView:SetActive(true)
end

slot8_0.ShowPauseButton = function(slot0, slot1)
	setActive(slot0._ui._tf:Find("PauseBtn"), slot1)
end

slot8_0.ShowDodgemScoreBar = function(slot0)
	slot0:InitScoreBar()
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_DODGEM_SCORE, slot0.onUpdateDodgemScore)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_DODGEM_COMBO, slot0.onUpdateDodgemCombo)
	slot0._scoreBarView:UpdateScore(0)
	slot0._scoreBarView:SetActive(true)
end

slot8_0.ShowAirFightScoreBar = function(slot0)
	slot0:InitAirFightScoreBar()
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_DODGEM_SCORE, slot0.onUpdateDodgemScore)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.UPDATE_DODGEM_COMBO, slot0.onUpdateDodgemCombo)
	slot0._scoreBarView:UpdateScore(0)
	slot0._scoreBarView:SetActive(true)
end

slot8_0.ScaleUISpeed = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0._ui._tf:Find("AutoBtn/on"):GetComponent(typeof(Animation))

	if slot2 then
		slot2:get_Item("autobtn_toOn").speed = slot1
	end

	slot3 = slot0._ui._tf:Find("AutoBtn/off"):GetComponent(typeof(Animation))

	if slot3 then
		slot3:get_Item("autobtn_toOff").speed = slot1
	end
end

slot8_0.onStageInit = function(slot0, slot1)
	slot0:InitJoystick()
	slot0:InitScene()
	slot0:InitTimer()
	slot0:InitEnemyHpBar()
	slot0:InitAirStrikeIcon()
	slot0:InitCommonWarning()
	slot0:InitAutoBtn()
	slot0:InitMainDamagedView()
end

slot8_0.onEnemyHit = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data

	if slot2:GetDiveInvisible() and not slot2:GetDiveDetected() then
		return
	end

	slot3 = slot0._enemyHpBar:GetCurrentTarget()

	if slot3 then
		if slot3 ~= slot2 then
			slot0._enemyHpBar:SwitchTarget(slot2, slot0._dataProxy:GetUnitList())
		end
	else
		slot0._enemyHpBar:SwitchTarget(slot2, slot0._dataProxy:GetUnitList())
	end
end

slot8_0.onEnemyHpUpdate = function(slot0, slot1)
	local slot2
	slot2 = slot1.Dispatcher

	if slot2 == slot0._enemyHpBar:GetCurrentTarget() and (not slot2:GetDiveInvisible() or slot2:GetDiveDetected()) then
		slot0._enemyHpBar:UpdateHpBar()
	end
end

slot8_0.onPlayerMainUnitHpUpdate = function(slot0, slot1)
	if slot1.Data.dHP < 0 then
		slot0._mainDamagedView:Play()
	end
end

slot8_0.onSkillFloat = function(slot0, slot1)
	local slot3, slot5, slot6
	slot2 = slot1.Data
	slot3 = slot2.coverHrzIcon
	slot4 = slot2.commander
	slot5 = slot2.skillName
	slot6 = slot1.Dispatcher

	if slot3 then
		slot0:ShowSkillFloatCover(slot6, slot5, slot3)
	else
		slot0:ShowSkillFloat(slot6, slot5, slot4)
	end
end

slot8_0.onCommonInit = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot0._skillView = slot0_0.Battle.BattleSkillView.New(slot0, slot1.Data)
	slot0._updateViewList[slot0._skillView] = true
	slot0._userFleet = slot0._dataProxy:GetFleetByIFF(slot5_0.FRIENDLY_CODE)

	slot0._userFleet:RegisterEventListener(slot0, slot1_0.SHOW_BUFFER, slot0.onShowBuffer)
	slot0._userFleet:RegisterEventListener(slot0, slot2_0.POINT_HIT_CHARGE, slot0.onPointHitSight)
	slot0._userFleet:RegisterEventListener(slot0, slot2_0.POINT_HIT_CANCEL, slot0.onPointHitSight)
	slot0._userFleet:RegisterEventListener(slot0, slot1_0.MANUAL_SUBMARINE_SHIFT, slot0.onManualSubShift)
	slot0._userFleet:RegisterEventListener(slot0, slot1_0.FLEET_BLIND, slot0.onFleetBlind)
	slot0._userFleet:RegisterEventListener(slot0, slot1_0.UPDATE_FLEET_ATTR, slot0.onFleetAttrUpdate)

	slot0._sightView = slot0_0.Battle.BattleOpticalSightView.New(slot0._ui._tf:Find("ChargeAreaContainer"))

	slot0._sightView:SetFleetVO(slot0._userFleet)

	slot2, slot3, slot4, slot5 = slot0._dataProxy:GetTotalBounds()

	slot0._sightView:SetAreaBound(slot4, slot5)

	slot6, slot7 = nil

	if slot0._dataProxy:GetInitData().ChapterBuffIDs then
		for slot11, slot12 in ipairs(slot0._dataProxy:GetInitData().ChapterBuffIDs) do
			if slot12 == 9727 then
				slot6 = true

				break
			end
		end
	end

	if #slot0._dataProxy:GetFleetByIFF(slot5_0.FRIENDLY_CODE):GetSupportUnitList() > 0 then
		slot7 = true
	end

	if slot7 and not slot6 then
		slot0._airAdavantageTF = slot0._airSupportTF:Find("player_advantage")
	elseif slot6 and not slot7 then
		slot0._airAdavantageTF = slot0._airSupportTF:Find("enemy_advantage")
	elseif slot6 and slot7 then
		slot0._airAdavantageTF = slot0._airSupportTF:Find("draw")
	end
end

slot8_0.onAddFleet = function(slot0, slot1)
	slot2 = slot1.Data.fleetVO

	if SettingsConst.GetConfigSettingsActivate(SettingsConst.ShowBattleExposeLine) then
		slot0:SetFleetCloakLine(slot2)
	end
end

slot8_0.SetFleetCloakLine = function(slot0, slot1)
	if #slot1:GetCloakList() > 0 then
		slot0._seaView:SetExposeLine(slot1:GetIFF(), slot1:GetFleetVisionLine(), slot1:GetFleetExposeLine())
	end
end

slot8_0.onAddUnit = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1.Data.type
	slot3 = slot1.Data.unit

	if slot2 == slot3_0.UnitType.PLAYER_UNIT or slot2 == slot3_0.UnitType.ENEMY_UNIT or slot2 == slot3_0.UnitType.BOSS_UNIT then
		slot0:registerUnitEvent(slot3)
	end

	if slot3:IsBoss() and slot0._dataProxy:GetActiveBossCount() == 1 then
		slot0:AddBossWarningUI()
	elseif slot2 == slot3_0.UnitType.ENEMY_UNIT then
		slot0:registerNPCUnitEvent(slot3)
	elseif slot2 == slot3_0.UnitType.PLAYER_UNIT and slot3:IsMainFleetUnit() and slot3:GetIFF() == slot5_0.FRIENDLY_CODE then
		slot0:registerPlayerMainUnitEvent(slot3)
	end

	slot4 = slot3:GetTemplate().nationality

	if table.contains(slot5_0.ALCHEMIST_AP_UI, slot4) and slot3:GetIFF() == slot5_0.FRIENDLY_CODE then
		slot0:InitAlchemistAPView()
	end

	if table.contains(slot5_0.YUMIA_MANA_UI, slot4) and slot3:GetIFF() == slot5_0.FRIENDLY_CODE then
		slot0:InitAlchemistManaView()
	end
end

slot8_0.onSubmarineDetected = function(slot0, slot1)
	local slot2
	slot2 = slot1.Dispatcher

	if slot0._enemyHpBar:GetCurrentTarget() and slot0._enemyHpBar:GetCurrentTarget() == slot2 and slot2:GetDiveDetected() == false then
		slot0._enemyHpBar:RemoveUnit()
	end
end

slot8_0.onRemoveUnit = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1.Data.unit
	slot3 = slot1.Data.type

	if slot3 == slot3_0.UnitType.PLAYER_UNIT or slot3 == slot3_0.UnitType.ENEMY_UNIT or slot3 == slot3_0.UnitType.BOSS_UNIT then
		slot0:unregisterUnitEvent(slot2)
	end

	if slot3 == slot3_0.UnitType.ENEMY_UNIT and not slot2:IsBoss() then
		slot0:unregisterNPCUnitEvent(slot2)
	elseif slot2:GetIFF() == slot5_0.FRIENDLY_CODE and slot2:IsMainFleetUnit() then
		slot0:unregisterPlayerMainUnitEvent(slot2)
	end

	if slot1.Data.deadReason == slot3_0.UnitDeathReason.LEAVE and slot0._enemyHpBar:GetCurrentTarget() and slot0._enemyHpBar:GetCurrentTarget() == slot1.Data.unit then
		slot0._enemyHpBar:RemoveUnit(slot1.Data.deadReason)
	end
end

slot8_0.onUpdateCountDown = function(slot0, slot1)
	slot0._timerView:SetCountDownText(slot0._dataProxy:GetCountDown())
end

slot8_0.onUpdateDodgemScore = function(slot0, slot1)
	slot0._scoreBarView:UpdateScore(slot1.Data.totalScore)
end

slot8_0.onUpdateDodgemCombo = function(slot0, slot1)
	slot0._scoreBarView:UpdateCombo(slot1.Data.combo)
end

slot8_0.onAddAirStrike = function(slot0, slot1)
	slot2 = slot1.Data.index

	slot0._airStrikeView:AppendIcon(slot2, slot0._dataProxy:GetAirFighterInfo(slot2))
end

slot8_0.onRemoveAirStrike = function(slot0, slot1)
	slot2 = slot1.Data.index

	slot0._airStrikeView:RemoveIcon(slot2, slot0._dataProxy:GetAirFighterInfo(slot2))
end

slot8_0.onUpdateAirSupportLabel = function(slot0, slot1)
	local slot3
	slot3 = 0

	for slot7, slot8 in ipairs(slot0._dataProxy:GetAirFighterList()) do
		slot3 = slot3 + slot8.totalNumber
	end

	if slot3 == 0 or slot0._warningView:GetCount() > 0 then
		eachChild(slot0._airSupportTF, function (slot0)
			setActive(slot0, false)
		end)
	elseif slot0._airAdavantageTF then
		setActive(slot0._airAdavantageTF, true)
	end
end

slot8_0.onUpdateHostileSubmarine = function(slot0, slot1)
	slot0._warningView:UpdateHostileSubmarineCount(slot0._dataProxy:GetEnemySubmarineCount())
	slot0:onUpdateAirSupportLabel()
end

slot8_0.onUpdateEnvironmentWarning = function(slot0, slot1)
	if slot1.Data.isActive then
		slot0._warningView:ActiveWarning(slot0._warningView.WARNING_TYPE_ARTILLERY)
	else
		slot0._warningView:DeactiveWarning(slot0._warningView.WARNING_TYPE_ARTILLERY)
	end
end

slot8_0.onCameraFocus = function(slot0_1, slot1)
	local slot2
	slot2 = slot1.Data

	if slot2.unit ~= nil then
		slot0_1:EnableComponent(false)
		slot0_1:EnableSkillFloat(slot2.skill or false)
	else
		LeanTween.delayedCall(slot0_1._ui._go, slot2.duration + slot2.extraBulletTime, System.Action(function ()
			slot0_1:EnableComponent(true)
			slot0_1:EnableSkillFloat(true)
		end))
	end
end

slot8_0.onShowPainting = function(slot0, slot1)
	slot2 = slot1.Data

	slot0:ShowSkillPainting(slot2.caster, slot2.skill, slot2.speed)
end

slot8_0.onBulletTime = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1.Data
	slot3 = slot2.key
	slot4 = slot2.rate

	if slot4 then
		slot4_0.AppendMapFactor(slot3, slot4)
	else
		slot4_0.RemoveMapFactor(slot3)
	end

	slot0._seaView:UpdateSpeedScaler()
end

slot8_0.onShowBuffer = function(slot0, slot1)
	slot0._seaView:UpdateBufferAlpha(slot1.Data.dist)
end

slot8_0.onManualSubShift = function(slot0, slot1)
	slot0._skillView:ShiftSubmarineManualButton(slot1.Data.state)
end

slot8_0.onPointHitSight = function(slot0, slot1)
	local slot2
	slot2 = slot1.ID

	if slot2 == slot2_0.POINT_HIT_CHARGE then
		slot0._sightView:SetActive(true)

		slot0._updateViewList[slot0._sightView] = true
	elseif slot2 == slot2_0.POINT_HIT_CANCEL then
		slot0._sightView:SetActive(false)

		slot0._updateViewList[slot0._sightView] = nil
	end
end

slot8_0.onFleetBlind = function(slot0, slot1)
	local slot3
	slot2 = slot1.Data.isBlind
	slot3 = slot1.Dispatcher

	if not slot0._inkView then
		slot0:InitInkView(slot3)
	end

	if slot2 then
		slot0._inkView:SetActive(true, slot3:GetUnitList())
		slot0._skillView:HideSkillButton(true)

		slot0._updateViewList[slot0._inkView] = true
	else
		slot0._inkView:SetActive(false)
		slot0._skillView:HideSkillButton(false)

		slot0._updateViewList[slot0._inkView] = nil
	end
end

slot8_0.onFleetHorizonUpdate = function(slot0, slot1)
	if not slot0._inkView then
		return
	end

	slot0._inkView:UpdateHollow(slot1.Dispatcher:GetUnitList())
end

slot8_0.onFleetAttrUpdate = function(slot0, slot1)
	if slot0._alchemistAP and slot1.Data.attr == slot0._alchemistAP:GetAttrName() then
		slot0._alchemistAP:UpdateAP(slot1.Data.value)
	end

	if slot0._alchemistMana and slot1.Data.attr == slot0._alchemistMana:GetAttrName() then
		slot0._alchemistMana:UpdateMana(slot1.Data.value)
	end
end

slot8_0.OnAddUIFX = function(slot0, slot1)
	slot0:AddUIFX(slot1.Data.orderDiff, slot1.Data.FXID, slot1.Data.position, slot1.Data.localScale)
end

slot8_0.AddUIFX = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = slot0._fxPool:GetFX(slot2)
	slot1 = slot1 or 1
	slot6 = slot1 > 0
	slot7 = slot0._ui:AddUIFX(slot5, slot1)
	slot4 = slot4 or 1
	slot5.transform.localScale = Vector3(slot4 / slot7.x, slot4 / slot7.y, slot4 / slot7.z)

	pg.EffectMgr.GetInstance():PlayBattleEffect(slot5, slot3, true)
end

slot8_0.AddBossWarningUI = function(slot0_1)
	local slot1_1, slot2_1
	slot0_1._dataProxy:BlockManualCast(true)

	slot1_1 = slot0_0.Battle.BattleResourceManager.GetInstance()
	slot0_1._appearEffect = slot1_1:InstBossWarningUI()
	slot2_1 = slot0_1._appearEffect:GetComponent(typeof(Animator))

	slot0_1._state:SetTakeoverProcess({
		Pause = function ()
			slot2_1.speed = 0
		end,
		Resume = function ()
			slot2_1.speed = 1
		end
	})

	slot2_1.speed = 1 / slot0_1._state:GetTimeScaleRate()

	setParent(slot0_1._appearEffect, slot0_1._ui.uiCanvas, false)
	slot0_1._appearEffect:GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		slot0_1._userFleet:CoupleEncourage()
		slot0_1._dataProxy:BlockManualCast(false)
		slot0_1._state:ClearTakeoverProcess()
		slot1_1:DestroyOb(slot0_1._appearEffect)

		slot0_1._appearEffect = nil
	end)
	SetActive(slot0_1._appearEffect, true)
end

slot8_0.OnHideButtons = function(slot0, slot1)
	slot2 = slot1.Data.isActive

	slot0._skillView:HideSkillButton(not slot2)
	SetActive(slot0._autoBtn.transform, slot2)
end

slot8_0.onEditCustomWarning = function(slot0, slot1)
	slot0._warningView:EditCustomWarning(slot1.Data.labelData)
end

slot8_0.onGridmanSkillFloat = function(slot0, slot1)
	local slot2, slot3, slot4
	if not slot0._gridmanSkillFloat then
		slot3 = slot0_0.Battle.BattleResourceManager.GetInstance():InstGridmanSkillUI()
		slot0._gridmanSkillFloat = slot0_0.Battle.BattleGridmanSkillFloatView.New(slot3)

		setParent(slot3, slot0._ui.uiCanvas, false)
	end

	slot2 = slot1.Data
	slot3 = slot2.type
	slot4 = slot2.IFF

	if slot3 == 5 then
		slot0._gridmanSkillFloat:DoFusionFloat(slot4)
	else
		slot0._gridmanSkillFloat:DoSkillFloat(slot3, slot4)
	end
end

slot8_0.onSkillFloatSpecial = function(slot0, slot1)
	local slot2, slot3
	if not slot0._skillFloatSpecial then
		slot3 = slot0_0.Battle.BattleResourceManager.GetInstance():InstSkillFloatSpecialUI("CombatSkillFloatSpecial")
		slot0._skillFloatSpecial = slot0_0.Battle.BattleSkillFloatSpecialView.New(slot3)

		setParent(slot3, slot0._ui.uiCanvas, false)
	end

	slot2 = slot1.Data

	slot0._skillFloatSpecial:DoSkillFloat(slot2.prefabName, slot2.IFF)
end

slot8_0.registerUnitEvent = function(slot0, slot1)
	slot1:RegisterEventListener(slot0, slot2_0.SKILL_FLOAT, slot0.onSkillFloat)
	slot1:RegisterEventListener(slot0, slot2_0.CUT_INT, slot0.onShowPainting)
end

slot8_0.registerNPCUnitEvent = function(slot0, slot1)
	slot1:RegisterEventListener(slot0, slot2_0.UPDATE_HP, slot0.onEnemyHpUpdate)

	if table.contains(ShipType.SubShipType, slot1:GetTemplate().type) then
		slot1:RegisterEventListener(slot0, slot2_0.SUBMARINE_DETECTED, slot0.onSubmarineDetected)
	end
end

slot8_0.registerPlayerMainUnitEvent = function(slot0, slot1)
	slot1:RegisterEventListener(slot0, slot2_0.UPDATE_HP, slot0.onPlayerMainUnitHpUpdate)
end

slot8_0.unregisterUnitEvent = function(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot2_0.SKILL_FLOAT)
	slot1:UnregisterEventListener(slot0, slot2_0.CUT_INT)
end

slot8_0.unregisterNPCUnitEvent = function(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot2_0.SKILL_FLOAT)
	slot1:UnregisterEventListener(slot0, slot2_0.CUT_INT)
	slot1:UnregisterEventListener(slot0, slot2_0.UPDATE_HP)

	if table.contains(ShipType.SubShipType, slot1:GetTemplate().type) then
		slot1:UnregisterEventListener(slot0, slot2_0.SUBMARINE_DETECTED)
	end
end

slot8_0.unregisterPlayerMainUnitEvent = function(slot0, slot1)
	slot1:UnregisterEventListener(slot0, slot2_0.UPDATE_HP)
end

slot8_0.Dispose = function(slot0)
	LeanTween.cancel(slot0._ui._go)
	slot0._uiMGR:ClearStick()

	slot0._uiMGR = nil

	if slot0._appearEffect then
		Destroy(slot0._appearEffect)
	end

	slot0:RemoveUIEvent()

	slot0._updateViewList = nil

	slot0._timerView:Dispose()
	slot0._enemyHpBar:Dispose()
	slot0._skillView:Dispose()
	slot0._seaView:Dispose()
	slot0._airStrikeView:Dispose()
	slot0._sightView:Dispose()
	slot0._mainDamagedView:Dispose()
	slot0._warningView:Dispose()

	slot0._seaView = nil
	slot0._enemyHpBar = nil
	slot0._skillView = nil
	slot0._timerView = nil
	slot0._joystick = nil
	slot0._airStrikeView = nil
	slot0._warningView = nil
	slot0._mainDamagedView = nil

	if slot0._duelRateBar then
		slot0._duelRateBar:Dispose()

		slot0._duelRateBar = nil
	end

	if slot0._simulationBuffCountView then
		slot0._simulationBuffCountView:Dispose()

		slot0._simulationBuffCountView = nil
	end

	if slot0._jammingView then
		slot0._jammingView:Dispose()

		slot0._jammingView = nil
	end

	if slot0._inkView then
		slot0._inkView:Dispose()

		slot0._inkView = nil
	end

	if slot0._alchemistAP then
		slot0._alchemistAP:Dispose()

		slot0._alchemistAP = nil
	end

	if slot0._alchemistMana then
		slot0._alchemistMana:Dispose()

		slot0._alchemistMana = nil
	end

	if slot0._gridmanSkillFloat then
		slot0._gridmanSkillFloat:Dispose()
	end

	if slot0._skillFloatSpecial then
		slot0._skillFloatSpecial:Dispose()

		slot0._skillFloatSpecial = nil
	end

	if go(slot0._ui._tf:Find("CardPuzzleConsole")).activeSelf then
		slot0:DisposeCardPuzzleComponent()
	end

	slot8_0.super.Dispose(slot0)
end

slot8_0.OnCardPuzzleInit = function(slot0, slot1)
	slot0._cardPuzzleComponent = slot0._dataProxy:GetFleetByIFF(slot5_0.FRIENDLY_CODE):GetCardPuzzleComponent()

	slot0:ShowCardPuzzleComponent()
	slot0:RegisterCardPuzzleEvent()
end

slot8_0.RegisterCardPuzzleEvent = function(slot0)
	slot0._cardPuzzleComponent:RegisterEventListener(slot0, slot6_0.UPDATE_FLEET_SHIP, slot0.onUpdateFleetShip)
	slot0._cardPuzzleComponent:RegisterEventListener(slot0, slot6_0.COMMON_BUTTON_ENABLE, slot0.onBlockCommonButton)
	slot0._cardPuzzleComponent:RegisterEventListener(slot0, slot6_0.LONG_PRESS_BULLET_TIME, slot0.onLongPressBulletTime)
	slot0._cardPuzzleComponent:RegisterEventListener(slot0, slot6_0.SHOW_CARD_DETAIL, slot0.onShowCardDetail)
end

slot8_0.ShowCardPuzzleComponent = function(slot0)
	setActive(slot0._ui._tf:Find("CardPuzzleConsole"), true)
	slot0:InitCardPuzzleCommonHPBar()
	slot0:InitCardPuzzleEnergyBar()
	slot0:IntCardPuzzleFleetHead()
	slot0:InitCameraCardBoardClicker()
	slot0:InitCardPuzzleMovePile()
	slot0:InitCardPuzzleDeckPile()
	slot0:InitCardPuzzleIconList()
	slot0:InitCardPuzzleHandBoard()
	slot0:InitCardPuzzleCardDetail()
	slot0:InitCardPuzzleGoalRemind()
end

slot8_0.InitCardPuzzleCommonHPBar = function(slot0)
	slot0._cardPuzzleHPBar = slot0_0.Battle.CardPuzzleCommonHPBar.New(slot0._ui._tf:Find("CardPuzzleConsole/commonHP"))

	slot0._cardPuzzleHPBar:SetCardPuzzleComponent(slot0._cardPuzzleComponent)

	slot0._updateViewList[slot0._cardPuzzleHPBar] = true
end

slot8_0.InitCardPuzzleEnergyBar = function(slot0)
	slot0._cardPuzzleEnergyBar = slot0_0.Battle.CardPuzzleEnergyBar.New(slot0._ui._tf:Find("CardPuzzleConsole/energy_block"))

	slot0._cardPuzzleEnergyBar:SetCardPuzzleComponent(slot0._cardPuzzleComponent)

	slot0._updateViewList[slot0._cardPuzzleEnergyBar] = true
end

slot8_0.InitCameraCardBoardClicker = function(slot0)
	slot0._cardPuzzleBoardClicker = slot0_0.Battle.CardPuzzleBoardClicker.New(slot0._ui._tf:Find("CardBoardController"))

	slot0._cardPuzzleBoardClicker:SetCardPuzzleComponent(slot0._cardPuzzleComponent)
end

slot8_0.IntCardPuzzleFleetHead = function(slot0)
	slot0._cardPuzzleFleetHead = slot0_0.Battle.CardPuzzleFleetHead.New(slot0._ui._tf:Find("CardPuzzleConsole/fleet"))

	slot0._cardPuzzleFleetHead:SetCardPuzzleComponent(slot0._cardPuzzleComponent)
end

slot8_0.InitCardPuzzleMovePile = function(slot0)
	slot0._cardPuzzleMovePile = slot0_0.Battle.CardPuzzleMovePile.New(slot0._ui._tf:Find("CardPuzzleConsole/movedeck"))

	slot0._cardPuzzleMovePile:SetCardPuzzleComponent(slot0._cardPuzzleComponent)

	slot0._updateViewList[slot0._cardPuzzleMovePile] = true
end

slot8_0.InitCardPuzzleDeckPile = function(slot0)
	slot0._cardPuzzleDeckPile = slot0_0.Battle.CardPuzzleDeckPool.New(slot0._ui._tf:Find("CardPuzzleConsole/deck"))

	slot0._cardPuzzleDeckPile:SetCardPuzzleComponent(slot0._cardPuzzleComponent)
end

slot8_0.InitCardPuzzleIconList = function(slot0)
	slot0._cardPuzzleStatusIcon = slot0_0.Battle.CardPuzzleFleetIconList.New(slot0._ui._tf:Find("CardPuzzleConsole/statusIcon"))

	slot0._cardPuzzleStatusIcon:SetCardPuzzleComponent(slot0._cardPuzzleComponent)

	slot0._updateViewList[slot0._cardPuzzleStatusIcon] = true
end

slot8_0.InitCardPuzzleHandBoard = function(slot0)
	slot0._cardPuzzleHandBoard = slot0_0.Battle.CardPuzzleHandBoard.New(slot0._ui._tf:Find("CardPuzzleConsole/cardboard"), slot0._ui._tf:Find("CardPuzzleConsole/hand"))

	slot0._cardPuzzleHandBoard:SetCardPuzzleComponent(slot0._cardPuzzleComponent)

	slot0._updateViewList[slot0._cardPuzzleHandBoard] = true
end

slot8_0.InitCardPuzzleGoalRemind = function(slot0)
	slot0._cardPuzzleGoalRemind = slot0_0.Battle.CardPuzzleGoalRemind.New(slot0._ui._tf:Find("CardPuzzleConsole/goal"))

	slot0._cardPuzzleGoalRemind:SetCardPuzzleComponent(slot0._cardPuzzleComponent)
end

slot8_0.InitCardPuzzleCardDetail = function(slot0)
	slot0._cardPuzzleCardDetail = slot0_0.Battle.CardPuzzleCardDetail.New(slot0._ui._tf:Find("CardPuzzleConsole/cardDetail"))
end

slot8_0.DisposeCardPuzzleComponent = function(slot0)
	slot0._cardPuzzleHPBar:Dispose()
	slot0._cardPuzzleEnergyBar:Dispose()
	slot0._cardPuzzleBoardClicker:Dispose()
	slot0._cardPuzzleFleetHead:Dispose()
	slot0._cardPuzzleMovePile:Dispose()
	slot0._cardPuzzleDeckPile:Dispose()
	slot0._cardPuzzleStatusIcon:Dispose()
	slot0._cardPuzzleHandBoard:Dispose()
	slot0._cardPuzzleGoalRemind:Dispose()
	slot0._cardPuzzleCardDetail:Dispose()
end

slot8_0.onUpdateFleetBuff = function(slot0)
end

slot8_0.onUpdateFleetShip = function(slot0, slot1)
	slot0._cardPuzzleFleetHead:UpdateShipIcon(slot1.Data.teamType)
end

slot8_0.onBlockCommonButton = function(slot0, slot1)
	slot0:EnableComponent(slot1.Data.flag)
end

slot8_0.onLongPressBulletTime = function(slot0, slot1)
	slot0._state:ScaleTimer(slot1.Data.timeScale)
end

slot8_0.onShowCardDetail = function(slot0, slot1)
	local slot2
	slot2 = slot1.Data.card

	if slot2 then
		slot0._cardPuzzleCardDetail:Active(true)
		slot0._cardPuzzleCardDetail:SetReferenceCard(slot2)
	else
		slot0._cardPuzzleCardDetail:Active(false)
	end
end
