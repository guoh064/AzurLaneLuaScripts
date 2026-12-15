local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0 = class("IslandFishingOPView", import("Mod.Island.Core.View.IslandASynLoadAndCacheSubView"))
slot1_0 = 0
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3
slot5_0 = 4
slot6_0 = 5

slot0.GetUIName = function(slot0)
	return "IslandFishingOpUI"
end

slot0.FirstFlush = function(slot0_1)
	local slot1, slot2
	slot0_1.loadingIdList = {}
	slot1 = slot0_1._tf
	slot0_1.backBtn = slot1:Find("back")
	slot1 = slot0_1._tf
	slot0_1.fishContainer = slot1:Find("container")
	slot0_1.player = slot0_1:GetView().player
	slot1 = slot0_1._tf
	slot0_1.escapeTip = slot1:Find("escape_tip")
	slot1 = slot0_1._tf
	slot0_1.hookedTip = slot1:Find("escape_tip_1")
	slot1 = slot0_1._tf
	slot0_1.resultTr = slot1:Find("result")
	slot1 = slot0_1.resultTr
	slot0_1.resultNewTr = slot1:Find("new")
	slot1 = slot0_1.resultTr
	slot0_1.resultCupMinTr = slot1:Find("cup_min")
	slot1 = slot0_1.resultTr
	slot0_1.resultCupMaxTr = slot1:Find("cup_max")
	slot1 = slot0_1.resultTr
	slot0_1.resultRecordTr = slot1:Find("record")
	slot1 = slot0_1.resultTr
	slot1 = slot1:Find("Text")
	slot0_1.resultTxt = slot1:GetComponent(typeof(Text))
	slot0_1.cg = GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup))
	slot2 = slot0_1._tf

	setText(slot2:Find("escape_tip/Text"), i18n("island_fishing_tip_escape"))

	slot2 = slot0_1._tf

	setText(slot2:Find("escape_tip_1/Text"), i18n("island_fishing_tip_hooked"))

	slot0_1.fishingPlayer = IslandFishingPlayer.New(slot0_1:GetView(), slot0_1:GetView().player)

	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:PauseGame()
		slot0_1:ShowMsgbox({
			content = i18n("island_fishing_exit"),
			onYes = function ()
				slot0_1:ExitGame()
			end,
			onHide = function ()
				slot0_1:ResumeGame()
			end
		})
	end, SFX_PANEL)

	slot0_1.state = slot1_0
end

slot0.Flush = function(slot0, slot1, slot2)
	slot0.fishPointId = slot1
	slot0.opBtnLocalPosition = slot2
	slot0.state = slot2_0

	slot0:StartGame(slot1, baitId)

	slot0.startTime = pg.TimeMgr.GetInstance():GetServerTime()
end

slot0.StartGame = function(slot0_1, slot1_1)
	local slot2
	slot2 = pg.GameTrackerMgr.GetInstance()

	slot2:Record(GameTrackerBuilder.BuildIslandFishingEnter(slot0_1.fishPointId))
	seriesAsync({
		function (slot0)
			slot0_1:BlockEvent()
			slot0_1:TurnToFishPoistion(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:CheckServerBait(slot0)
		end,
		function (slot0)
			slot0_1:DisableOpView(slot1_1)
			slot0_1:GetFishFromServer(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:LoadFishRodModel(slot0)
		end,
		function (slot0)
			slot0_1:PreloadEffects(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:PlayEffect(IslandFishingEffectMgr.EFFECT_ENTER, IslandFishingEffectMgr.EFFECT_ENTER_TIME)
			slot0_1:PlayCastAnimation(slot0)
		end,
		function (slot0)
			slot0_1:UnBlockEvent()
			slot0_1:PlayEffect(IslandFishingEffectMgr.EFFECT_WAITING)
			slot0_1:WaitingToBeHooked(slot0)
		end,
		function (slot0)
			if not slot0_1:IsRunning() and not slot0_1:IsPausing() then
				return
			end

			slot0_1:RemoveWaitingToBeHooked()
			slot0_1:PlayEffect(IslandFishingEffectMgr.EFFECT_HOOKED)
			slot0_1:PlayHookedAnimation(slot0)
		end,
		function (slot0)
			if not slot0_1:IsRunning() and not slot0_1:IsPausing() then
				return
			end

			slot0_1:PlayEffect(IslandFishingEffectMgr.EFFECT_SHAKE)
			slot0_1:LoadQteUI(slot0)
		end
	})
end

slot0.PreloadEffects = function(slot0, slot1, slot2)
	slot0.fishingPlayer:PreloadEffects(slot2)
end

slot0.PlayEffect = function(slot0, slot1, slot2)
	slot0.fishingPlayer:PlayEffect(slot1, slot2)
end

slot0.ExitGame = function(slot0_1)
	slot0_1:BlockEvent()
	slot0_1:OnCancel(function ()
		slot0_1:UnBlockEvent()
		slot0_1:Dispose()
	end)
end

slot0.SwitchToFishingCamrea = function(slot0, slot1)
	local slot2
	slot2 = pg.island_fish_point[slot1].camera
	slot2 = slot2 or IslandConst.FISHING_CAMERA_NAME
	slot3 = IslandCameraMgr.instance:GetVirtualCamera(slot2)
	slot3.Follow = slot0.player._tf
	slot3.LookAt = slot0.player._tf

	IslandCameraMgr.instance:ActiveVirtualCamera(slot2)
end

slot0.ResetCamrea = function(slot0)
	IslandCameraMgr.instance:ActiveVirtualCamera(IslandConst.FOLLOW_CAMERA_NAME)
end

slot0.CheckServerBait = function(slot0, slot1)
	local slot2
	slot2 = slot0:GetSelfIsland():GetFishingAgency()

	if not slot2:NeedUpdateServerBait() then
		slot1()

		return
	end

	slot0:NotifiyMeditor(IslandBaseMediator.EXCHANGE_LURE, slot2:GetBaitId(), slot0.fishPointId, slot1)
end

slot0.GetFishFromServer = function(slot0_1, slot1, slot2_1)
	slot0_1:NotifiyMeditor(IslandBaseMediator.GO_FISHING, slot1, 0, function (slot0, slot1, slot2)
		if slot0 == 0 and slot1 == 0 then
			slot0_1:UnBlockEvent()

			slot0_1.state = slot4_0
		else
			slot0_1.fishId = slot0
			slot0_1.weight = slot1
			slot0_1.cupType = slot2

			slot0_1:InitArgs(slot0, slot1)
			slot2_1()
		end
	end)
end

slot0.InitArgs = function(slot0, slot1, slot2)
	slot3 = pg.island_fish[slot1]

	assert(slot3, "island_fish>>>>>>>>>>>>" .. slot1)

	slot0.fishId = slot1
	slot0.fishConfig = slot3
	slot0.fishName = slot3.name
	slot0.fishWeight = slot2
	slot0.biteTime = math.random(slot3.bite_time[1], slot3.bite_time[2])
	slot6 = slot0:GetView():GetSelfIsland():GetFishingAgency()
	slot0.isNew = slot6:IsNewFish(slot1)
	slot0.isNewRecord = slot6:IsNewRecord(slot1, slot2)
	slot7 = slot6:GetFishRodId()

	assert(pg.island_fish_rod[slot7], "island_fish_rod>>>>>>>>>>>>" .. slot7)

	slot0.fishRodId = pg.island_fish_rod[slot7].attachment_id
	slot0.rodProfile = pg.island_fish_rod[slot7].qte_effect
	slot0.fishPrifile = slot3.qte_effect

	if not slot0.rodProfile or slot0.rodProfile == "" then
		slot0.rodProfile = "default"
	end

	if not slot0.fishPrifile or slot0.fishPrifile == "" then
		slot0.fishPrifile = "default"
	end

	slot0.fishingPlayer:InitArgs(slot0.fishPointId, slot0.fishRodId, slot0.fishId)
end

slot0.TurnToFishPoistion = function(slot0, slot1, slot2)
	slot0.fishingPlayer:TurnToFishPoistion(slot1, slot2)
end

slot0.PlayCastAnimation = function(slot0, slot1)
	slot0.fishingPlayer:PlayCastAnimation(slot1)
end

slot0.PlayHookedAnimation = function(slot0, slot1)
	slot0:ShowTip(slot0.hookedTip, 1, slot1)
	slot0.fishingPlayer:PlayHookedAnimation()
end

slot0.PlayHookEndAnimation = function(slot0, slot1)
	slot0.fishingPlayer:PlayHookEndAnimation(slot1)
end

slot0.PlayFailAnimation = function(slot0, slot1)
	slot0.fishingPlayer:PlayFailAnimation(slot1)
end

slot0.PlayHookMiddleAnimation = function(slot0)
	slot0.fishingPlayer:PlayHookMiddleAnimation()
end

slot0.PlayCancelAnimation = function(slot0, slot1)
	slot0.fishingPlayer:PlayCancelAnimation(slot1)
end

slot0.PlayMovementAnimation = function(slot0)
	slot0.fishingPlayer:PlayMovementAnimation()
end

slot0.WaitingToBeHooked = function(slot0, slot1)
	slot0:RemoveWaitingToBeHooked()

	slot0.beitTimer = Timer.New(slot1, slot0.biteTime, 1)

	slot0.beitTimer:Start()
end

slot0.RemoveWaitingToBeHooked = function(slot0)
	if slot0.beitTimer then
		slot0.beitTimer:Stop()

		slot0.beitTimer = nil
	end
end

slot0.LoadQteUI = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1, slot3_1 = nil

	slot0_1:BlockEvent()
	seriesAsync({
		function (slot0_2)
			local slot1, slot2
			slot1 = IslandAssetLoadDispatcher.Instance
			slot2 = slot0_1

			slot2:AddLoadingID(slot1:Enqueue("island/FishRod/" .. slot0_1.rodProfile, "", typeof(FishRodProfile), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				slot2_1 = slot0

				slot0_2()
			end), true, true))
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0_2)
			local slot1, slot2
			slot1 = IslandAssetLoadDispatcher.Instance
			slot2 = slot0_1

			slot2:AddLoadingID(slot1:Enqueue("island/fishingcurve/" .. slot0_1.fishPrifile, "", typeof(FishMotionProfile), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				slot3_1 = slot0

				slot0_2()
			end), true, true))
		end,
		function (slot0_2)
			local slot1, slot2
			slot1 = IslandAssetLoadDispatcher.Instance
			slot2 = slot0_1

			slot2:AddLoadingID(slot1:Enqueue("UI/IslandFishingQteUI", "", typeof(GameObject), UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
				slot0_1:OnLoadQTE(slot0, slot3_1, slot2_1)
				slot0_2()
			end), true, true))
		end,
		function (slot0)
			onNextTick(slot0)
		end
	}, function ()
		slot0_1:UpdateQteLayout()

		if slot0_1:IsPausing() then
			slot0_1:PauseGame()
		end

		slot0_1:UnBlockEvent()
		slot1_1()
	end)
end

slot0.OnLoadQTE = function(slot0, slot1, slot2, slot3)
	slot0.qteTr = Object.Instantiate(slot1, slot0.fishContainer)
	slot0.clickEffect = slot0.qteTr.transform:Find("fishing_btn/vfx_diaoyuui_fankui")
	slot0.hitEffect = slot0.qteTr.transform:Find("bar/vfx_diaoyuui_mingzhong")
	slot0.getAnim = slot0.qteTr.transform:Find("power"):GetComponent(typeof(Animation))
	slot0.getAnimDft = slot0.qteTr.transform:Find("power"):GetComponent(typeof(DftAniEvent))
	slot0.failedEffect = slot0.qteTr.transform:Find("P_glow_02")
	slot0.failedAnim = slot0.qteTr.transform:Find("energy"):GetComponent(typeof(Animation))
	slot0.failedAnimDft = slot0.qteTr.transform:Find("energy"):GetComponent(typeof(DftAniEvent))
	slot0.qteAim = slot0.qteTr:GetComponent(typeof(Animation))
	slot0.qteAimDft = slot0.qteTr:GetComponent(typeof(DftAniEvent))
	slot0.clickableTip = slot0.qteTr.transform:Find("fishing_btn/vx")
	slot5 = slot0.qteTr:GetComponent(typeof(IslandFishingSliderDriver))

	slot5:UpdateFish(slot2)
	slot5:UpdateRod(slot3)
	slot0:AddResultListener(slot5)
end

slot0.UpdateQteLayout = function(slot0)
	if not slot0.qteTr then
		return
	end

	slot2 = slot0.qteTr.transform:InverseTransformPoint(slot0._tf:TransformPoint(slot0.opBtnLocalPosition))
	slot0.qteTr.transform:Find("fishing_btn").localPosition = Vector3(slot2.x, slot2.y, 0)
end

slot0.UnloadQteUI = function(slot0_1, slot1_1)
	slot0_1:RemoveResultListener()

	if slot0_1.qteTr and slot1_1 then
		slot0_1.qteAimDft:SetEndEvent(nil)
		slot0_1.qteAimDft:SetEndEvent(function ()
			slot0_1.qteAimDft:SetEndEvent(nil)
			Object.Destroy(slot0_1.qteTr)

			slot0_1.qteTr = nil

			slot1_1()
		end)
		slot0_1.qteAim:Play("anim_IslandFishingQteUI_out")
	elseif slot0_1.qteTr and not slot1_1 then
		Object.Destroy(slot0_1.qteTr)

		slot0_1.qteTr = nil
	elseif slot1_1 then
		slot1_1()
	end
end

slot0.AddResultListener = function(slot0_1, slot1)
	slot1.OnSuccess = function()
		slot0_1:OnQteSuccess()
	end

	slot1.OnFailure = function()
		slot0_1:OnQteFailed()
	end

	slot1.OnProgress = function(slot0)
		slot0_1:OnQteProgress(slot0)
	end

	slot1.OnHit = function(slot0)
		slot0_1:OnHit(slot0)
	end

	slot0_1.fishingSliderDriver = slot1
end

slot0.RemoveResultListener = function(slot0)
	if slot0.fishingSliderDriver then
		slot1 = slot0.fishingSliderDriver
		slot1.OnSuccess = nil
		slot1.OnFailure = nil
		slot1.OnProgress = nil
		slot1.OnHit = nil
		slot0.fishingSliderDriver = nil
	end
end

slot0.LoadFishRodModel = function(slot0, slot1)
	slot0.fishingPlayer:LoadFishRodModel(slot1)
end

slot0.UnLoadFishRodModel = function(slot0)
	slot0.fishingPlayer:UnLoadFishRodModel(callback)
end

slot0.LoadFishModel = function(slot0, slot1)
	slot0.fishingPlayer:LoadFishModel(slot1)
end

slot0.UnLoadFishModel = function(slot0)
	slot0.fishingPlayer:UnLoadFishModel(callback)
end

slot0.NotifyServerResultSuccess = function(slot0, slot1)
	slot0:NotifiyMeditor(IslandBaseMediator.FISHING_RESULT, IslandConst.FISHING_OP_SUCCESS, slot0.fishPointId, slot0.fishId, slot0.weight, slot0.cupType, slot1)
end

slot0.NotifyServerResultFaild = function(slot0, slot1)
	slot0:NotifiyMeditor(IslandBaseMediator.FISHING_RESULT, IslandConst.FISHING_OP_FAILD, slot0.fishPointId, slot0.fishId, slot0.weight, slot0.cupType, slot1)
end

slot0.NotifyServerResultCancel = function(slot0, slot1)
	slot0:NotifiyMeditor(IslandBaseMediator.FISHING_RESULT, IslandConst.FISHING_OP_CANCEL, slot0.fishPointId, slot0.fishId, slot0.weight, slot0.cupType, slot1)
end

slot0.IsRunning = function(slot0)
	return slot0.state == slot2_0
end

slot0.IsPausing = function(slot0)
	return slot0.state == slot6_0
end

slot0.PauseGame = function(slot0)
	slot0.state = slot6_0

	if slot0.fishingSliderDriver then
		slot0.fishingSliderDriver:Pause()
	end
end

slot0.ResumeGame = function(slot0)
	slot0.state = slot2_0

	if slot0.fishingSliderDriver then
		slot0.fishingSliderDriver:Reseume()
	end
end

slot0.BuildResultData = function(slot0, slot1)
	if not slot0.fishingSliderDriver then
		return
	end

	slot2 = slot0:GetView():GetSelfIsland():GetFishingAgency()

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandFishingResult(slot0.fishPointId, slot2:GetFishRodId(), slot2:GetBaitId(), slot0.fishId, slot0.fishWeight, slot0.fishingSliderDriver.SuccesCnt, slot0.fishingSliderDriver.FailCnt, math.floor(slot0.fishingSliderDriver.PowerRatio * 100), math.floor(slot0.fishingSliderDriver.Ratio * 100), slot1))
end

slot0.OnQteSuccess = function(slot0_1)
	slot0_1.state = slot3_0

	slot0_1:BuildResultData(1)
	slot0_1:BlockEvent()
	seriesAsync({
		function (slot0)
			slot0_1:PlayGetEffect(slot0)
		end,
		function (slot0)
			slot0_1:UnloadQteUI(slot0)
		end,
		function (slot0)
			slot0_1:NotifyServerResultSuccess(slot0)
		end,
		function (slot0)
			slot0_1:LoadFishModel(slot0)
		end,
		function (slot0)
			slot0_1:PlayEffect(IslandFishingEffectMgr.EFFECT_LEAVE, IslandFishingEffectMgr.EFFECT_LEAVE_TIME)
			slot0_1:PlayHookEndAnimation(slot0)
		end,
		function (slot0)
			slot0_1:WaitForExit(slot0)
			slot0_1:DisplayResult()
		end
	}, function ()
		slot0_1:UnBlockEvent()
		slot0_1:Dispose()
	end)
end

slot0.PlayGetEffect = function(slot0_1, slot1_1)
	slot0_1.getAnimDft:SetEndEvent(nil)
	slot0_1.getAnimDft:SetEndEvent(function ()
		slot0_1.getAnimDft:SetEndEvent(nil)
		onNextTick(slot1_1)
	end)
	slot0_1.getAnim:Play("anim_IslandExchangeUI_power_get")
end

slot0.WaitForExit = function(slot0, slot1)
	slot0:RemoveWaitForExit()

	slot0.exitTimer = Timer.New(slot1, math.max(0.01, pg.island_set.island_fishing_success_exit_time.key_value_int), 1)

	slot0.exitTimer:Start()
end

slot0.RemoveWaitForExit = function(slot0)
	if slot0.exitTimer then
		slot0.exitTimer:Stop()

		slot0.exitTimer = nil
	end
end

slot0.OnQteFailed = function(slot0_1)
	slot0_1:BuildResultData(0)
	slot0_1:PlayEffect(IslandFishingEffectMgr.EFFECT_NORMAL)

	slot0_1.state = slot4_0

	slot0_1:ShowTip(slot0_1.escapeTip)
	slot0_1:BlockEvent()
	parallelAsync({
		function (slot0)
			slot0_1:UnloadQteUI(slot0)
		end,
		function (slot0)
			slot0_1:PlayFailAnimation(slot0)
		end
	}, function ()
		slot0_1:UnBlockEvent()
		slot0_1:NotifyServerResultFaild(function ()
		end)
		slot0_1:Dispose()
	end)
end

slot0.OnQteProgress = function(slot0, slot1)
	if slot1 > 0 and not slot0.isFirstClick then
		slot0:PlayHookMiddleAnimation()

		slot0.isFirstClick = true
	end
end

slot0.OnHit = function(slot0_1, slot1)
	if not slot1 then
		setActive(slot0_1.failedEffect, true)
		slot0_1.failedAnimDft:SetEndEvent(nil)
		slot0_1.failedAnimDft:SetEndEvent(function ()
			slot0_1.failedAnimDft:SetEndEvent(nil)
			setActive(slot0_1.failedEffect, false)
		end)
		slot0_1.failedAnim:Play("anim_IslandExchangeUI_default_energy")
	else
		setActive(slot0_1.hitEffect, false)
		setActive(slot0_1.hitEffect, true)
	end

	setActive(slot0_1.clickEffect, false)
	setActive(slot0_1.clickEffect, true)
	setActive(slot0_1.clickableTip, false)
end

slot0.OnCancel = function(slot0_1, slot1_1)
	local slot2
	if slot0_1.state == slot2_0 or slot0_1.state == slot1_0 then
		slot0_1:BuildResultData(2)

		slot2 = pg.GameTrackerMgr.GetInstance()

		slot2:Record(GameTrackerBuilder.BuildIslandFishingCancel(slot0_1.fishPointId, IsNil(slot0_1.qteTr) and 1 or 2))
		slot0_1:PlayEffect(IslandFishingEffectMgr.EFFECT_NORMAL)

		slot0_1.state = slot5_0

		parallelAsync({
			function (slot0)
				slot0_1:UnloadQteUI(slot0)
			end,
			function (slot0)
				slot0_1:PlayCancelAnimation(slot0)
			end
		}, function ()
			slot0_1:NotifyServerResultCancel(function ()
			end)
			slot1_1()
		end)
	else
		slot0_1.state = slot5_0

		slot0_1:Dispose()
	end
end

slot0.DisplayResult = function(slot0)
	slot0.resultTxt.text = slot0.fishName .. "   " .. slot0.fishWeight / 1000 .. "KG"

	setActive(slot0.resultNewTr, slot0.isNew)
	setActive(slot0.resultCupMaxTr, slot0.cupType == IslandFish.CUP_STATE_MAX)
	setActive(slot0.resultCupMinTr, slot0.cupType == IslandFish.CUP_STATE_MIN)
	setActive(slot0.resultRecordTr, slot0.isNewRecord)
	slot0:ShowTip(slot0.resultTr)
end

slot0.DisableOpView = function(slot0, slot1)
	slot0:SwitchToFishingCamrea(slot1)
	slot0:GetView():DisablePlayerOp()
	slot0:NotifiyIsland(ISLAND_EX_EVT.ENTER_FISH_POINT)
end

slot0.EnableOpView = function(slot0)
	slot0:ResetCamrea()
	slot0:GetView():EnablePlayerOp()
	slot0:NotifiyIsland(ISLAND_EX_EVT.EXIT_FISH_POINT)
end

slot0.ShowTip = function(slot0_1, slot1_1, slot2, slot3_1)
	setActive(slot1_1, true)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:RemoveTimer()
		setActive(slot1_1, false)

		if slot3_1 then
			slot3_1()
		end
	end, slot2 or 3, 1)

	slot0_1.timer:Start()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.BlockEvent = function(slot0)
	slot0.cg.blocksRaycasts = false
end

slot0.UnBlockEvent = function(slot0)
	slot0.cg.blocksRaycasts = true
end

slot0.AddLoadingID = function(slot0, slot1)
	table.insert(slot0.loadingIdList, slot1)
end

slot0.OnHide = function(slot0)
	slot0:Clear()
end

slot0.Clear = function(slot0)
	slot0:EnableOpView()
	slot0:PlayEffect(IslandFishingEffectMgr.EFFECT_NORMAL)

	for slot4, slot5 in ipairs(slot0.loadingIdList) do
		IslandAssetLoadDispatcher.Instance:Cancel(slot5)
	end

	slot0.loadingIdList = {}

	if slot0.failedAnimDft then
		slot0.failedAnimDft:SetEndEvent(nil)

		slot0.failedAnimDft = nil
	end

	if slot0.getAnimDft then
		slot0.getAnimDft:SetEndEvent(nil)

		slot0.getAnimDft = nil
	end

	if slot0.qteAimDft then
		slot0.qteAimDft:SetEndEvent(nil)

		slot0.qteAimDft = nil
	end

	slot0:UnloadQteUI()
	slot0:UnLoadFishModel()
	slot0:UnLoadFishRodModel()
	setActive(slot0.escapeTip, false)
	setActive(slot0.hookedTip, false)
	setActive(slot0.resultTr, false)
	slot0:RemoveWaitingToBeHooked()
	slot0:RemoveTimer()
	slot0:RemoveWaitForExit()

	slot0.isFirstClick = false

	slot0:PlayMovementAnimation()

	if slot0.fishingPlayer then
		slot0.fishingPlayer:Dispose()

		slot0.fishingPlayer = nil
	end

	slot0.state = slot1_0

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildIslandFishingExit(slot0.fishPointId, pg.TimeMgr.GetInstance():GetServerTime() - slot0.startTime))
end

slot0.OnDestroy = function(slot0)
	slot0:Clear()
end

return slot0
