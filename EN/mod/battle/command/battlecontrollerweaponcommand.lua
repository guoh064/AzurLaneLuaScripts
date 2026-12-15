local slot0_0, slot1_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1_0 = slot0_0.Battle.BattleEvent
slot0_0.Battle.BattleControllerWeaponCommand = class("BattleControllerWeaponCommand", slot0_0.MVC.Command)
slot0_0.Battle.BattleControllerWeaponCommand.__name = "BattleControllerWeaponCommand"
slot2_0 = slot0_0.Battle.BattleControllerWeaponCommand

slot2_0.Ctor = function(slot0)
	slot2_0.super.Ctor(slot0)
end

slot2_0.Initialize = function(slot0)
	slot2_0.super.Initialize(slot0)

	slot0._dataProxy = slot0._state:GetProxyByName(slot0_0.Battle.BattleDataProxy.__name)

	slot0:InitBattleEvent()

	slot0._focusBlockCast = false
end

slot2_0.ActiveBot = function(slot0, slot1, slot2)
	slot0._manualWeaponAutoBot:SetActive(slot1, slot2)
	slot0._joyStickAutoBot:SetActive(slot1)
end

slot2_0.TryAutoSub = function(slot0)
	local slot3
	if slot0_0.Battle.BattleState.IsAutoSubActive(slot0:GetState():GetBattleType()) then
		slot3 = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)._submarineVO

		if slot3:GetUseable() and slot3:GetCount() > 0 then
			slot0._dataProxy:SubmarineStrike(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)
			slot3:Cast()
		end
	end
end

slot2_0.GetWeaponBot = function(slot0)
	return slot0._manualWeaponAutoBot
end

slot2_0.GetBotActiveDuration = function(slot0)
	return slot0._manualWeaponAutoBot:GetTotalActiveDuration()
end

slot2_0.GetStickBot = function(slot0)
	return slot0._joyStickAutoBot
end

slot2_0.InitBattleEvent = function(slot0)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.COMMON_DATA_INIT_FINISH, slot0.onUnitInitFinish)
	slot0._dataProxy:RegisterEventListener(slot0, slot1_0.JAMMING, slot0.onJamming)
end

slot2_0.Update = function(slot0, slot1)
	if slot0._jammingFlag then
		return
	end

	if not slot0._focusBlockCast then
		slot0._manualWeaponAutoBot:Update()
	end

	for slot5, slot6 in pairs(slot0._fleetList) do
		slot6:UpdateManualWeaponVO(slot1)
	end
end

slot2_0.onJamming = function(slot0, slot1)
	slot0._jammingFlag = slot1.Data.jammingFlag
end

slot2_0.onUnitInitFinish = function(slot0, slot1)
	local slot2
	slot0._fleetList = slot0._dataProxy:GetFleetList()
	slot2 = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)

	slot2:RegisterEventListener(slot0, slot1_0.REFRESH_FLEET_FORMATION, slot0.onFleetFormationUpdate)
	slot2:RegisterEventListener(slot0, slot1_0.OVERRIDE_AUTO_BOT, slot0.onOverrideAutoBot)

	slot0._manualWeaponAutoBot = slot0_0.Battle.BattleManualWeaponAutoBot.New(slot2)
	slot0._joyStickAutoBot = slot0_0.Battle.BattleJoyStickAutoBot.New(slot0._dataProxy, slot2)

	if slot0._dataProxy:GetInitData().battleType == SYSTEM_SCENARIO_SUB_STRIKE then
		slot0._joyStickAutoBot:SwitchStrategy(slot0._joyStickAutoBot.IDLE)
	else
		slot0._joyStickAutoBot:SwitchStrategy(slot0._joyStickAutoBot.RANDOM)
	end

	slot0_0.Battle.BattleCameraUtil.GetInstance():RegisterEventListener(slot0, slot1_0.CAMERA_FOCUS, slot0.onCameraFocus)
end

slot2_0.onFleetFormationUpdate = function(slot0, slot1)
	slot0._joyStickAutoBot:FleetFormationUpdate()
end

slot2_0.onOverrideAutoBot = function(slot0, slot1)
	slot0._joyStickAutoBot:SwitchStrategy(slot0_0.Battle.BattleJoyStickAutoBot.AUTO_PILOT)
end

slot2_0.onCameraFocus = function(slot0_1, slot1)
	local slot2
	slot2 = slot1.Data

	if slot2.unit ~= nil then
		slot0_1._focusBlockCast = true
	else
		LeanTween.delayedCall(slot2.duration + slot2.extraBulletTime, System.Action(function ()
			slot0_1._focusBlockCast = false
		end))
	end
end

slot2_0.Dispose = function(slot0)
	local slot1
	slot1 = slot0._dataProxy:GetFleetByIFF(slot0_0.Battle.BattleConfig.FRIENDLY_CODE)

	slot1:UnregisterEventListener(slot0, slot1_0.REFRESH_FLEET_FORMATION)
	slot1:UnregisterEventListener(slot0, slot1_0.OVERRIDE_AUTO_BOT)
	slot0._dataProxy:UnregisterEventListener(slot0, slot1_0.COMMON_DATA_INIT_FINISH)
	slot0_0.Battle.BattleCameraUtil.GetInstance():UnregisterEventListener(slot0, slot1_0.CAMERA_FOCUS)
	slot0._joyStickAutoBot:Dispose()

	slot0._joyStickAutoBot = nil

	slot0._manualWeaponAutoBot:Dispose()

	slot0._manualWeaponAutoBot = nil

	slot2_0.super.Dispose(slot0)
end
