local slot1_0, slot2_0
pg = pg or {}
slot1_0 = singletonClass("BrightnessMgr")
pg.BrightnessMgr = slot1_0
slot2_0 = YSNormalTool.BrightnessTool
slot1_0.AutoIntoDarkModeTime = 10
slot1_0.DarkModeBrightness = 0.1
slot1_0.BrightnessMode = {
	AUTO_ANDROID = 1,
	MANUAL_ANDROID = 0,
	MANUAL_IOS = 2
}

slot1_0.Init = function(slot0_1, slot1)
	GlobalClickEventMgr.Inst:AddPointerDownFunc(function ()
		if not slot0_1.manulStatus then
			return
		end

		slot0_1:AwakeForAWhile()
	end)

	slot0_1.manulStatus = false
	slot0_1.originalBrightnessValue = 0
	slot0_1.originalBrightnessMode = 0
	slot0_1.sleepTimeOutCounter = 0

	slot1()
end

slot1_0.AwakeForAWhile = function(slot0)
	if not slot0:IsPermissionGranted() then
		slot0:ExitManualMode()

		return
	end

	slot2_0.SetBrightnessValue(slot0.originalBrightnessValue)
	slot0:SetDelayTask()
end

slot1_0.SetDelayTask = function(slot0_1)
	slot0_1:ClearTask()

	slot0_1.task = Timer.New(function ()
		slot2_0.SetBrightnessValue(math.min(slot1_0.DarkModeBrightness, slot0_1.originalBrightnessValue))
	end, slot1_0.AutoIntoDarkModeTime)

	slot0_1.task:Start()
end

slot1_0.ClearTask = function(slot0)
	if not slot0.task then
		return
	end

	slot0.task:Stop()

	slot0.task = nil
end

slot1_0.EnterManualMode = function(slot0)
	local slot1
	if slot0.manulStatus then
		return
	end

	slot1 = slot2_0.GetBrightnessValue()
	slot0.originalBrightnessValue = slot1

	slot2_0.SetBrightnessValue(math.min(slot1_0.DarkModeBrightness, slot1))

	slot0.manulStatus = true
end

slot1_0.ExitManualMode = function(slot0)
	if not slot0.manulStatus then
		return
	end

	slot2_0.SetBrightnessValue(slot0.originalBrightnessValue)
	slot0:ClearTask()

	slot0.manulStatus = false
end

slot1_0.IsPermissionGranted = function(slot0)
	if IsUnityEditor or PLATFORM == PLATFORM_OPENHARMONY then
		return false
	end

	return slot2_0.CanWriteSetting()
end

slot1_0.OpenPermissionSettings = function(slot0)
	YSNormalTool.OtherTool.OpenAndroidWriteSettings()
end

slot1_0.RequestPremission = function(slot0_1, slot1_1)
	slot0_1:OpenPermissionSettings()

	if slot1_1 then
		FrameTimer.New(function ()
			slot1_1(slot0_1:IsPermissionGranted())
		end, 2):Start()
	end
end

slot1_0.SetScreenNeverSleep = function(slot0, slot1)
	if tobool(slot1) then
		if slot0.sleepTimeOutCounter == 0 then
			Screen.sleepTimeout = SleepTimeout.NeverSleep
		end

		slot0.sleepTimeOutCounter = slot0.sleepTimeOutCounter + 1
	else
		slot0.sleepTimeOutCounter = slot0.sleepTimeOutCounter - 1

		assert(slot0.sleepTimeOutCounter >= 0, "InCorrect Call of SetScreenNeverSleep")

		slot0.sleepTimeOutCounter = math.max(0, slot0.sleepTimeOutCounter)

		if slot0.sleepTimeOutCounter == 0 then
			Screen.sleepTimeout = SleepTimeout.SystemSetting
		end
	end
end
