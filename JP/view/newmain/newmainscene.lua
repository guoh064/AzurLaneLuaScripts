local slot0_0
slot0_0 = class("NewMainScene", import("..base.BaseUI"))
slot0_0.THEME_CLASSIC = 1
slot0_0.THEME_MELLOW = 2
slot0_0.OPEN_LIVEAREA = "NewMainScene.OPEN_LIVEAREA"
slot0_0.UPDATE_COVER = "NewMainScene.UPDATE_COVER"
slot0_0.FOLD = "NewMainScene.FOLD"
slot0_0.HIDE = "NewMainScene.HIDE"
slot0_0.CHAT_STATE_CHANGE = "NewMainScene.CHAT_STATE_CHANGE"
slot0_0.ON_CHANGE_SKIN = "NewMainScene.ON_CHANGE_SKIN"
slot0_0.ON_BUFF_DESC = "NewMainScene.ON_BUFF_DESC"
slot0_0.ON_SKIN_FREEUSAGE_DESC = "NewMainScene.ON_SKIN_FREEUSAGE_DESC"
slot0_0.ENABLE_PAITING_MOVE = "NewMainScene.ENABLE_PAITING_MOVE"
slot0_0.ENABLE_PAITING_SCALE = "NewMainScene.ENABLE_PAITING_SCALE"
slot0_0.SAVE_PART_SCALE = "NewMainScene.SAVE_PART_SCALE"
slot0_0.RESET_PAITING_SCALE = "NewMainScene.RESET_PAITING_SCALE"
slot0_0.SET_SCALE_PART_CONTENT = "NewMainScene.SET_SCALE_PART_CONTENT"
slot0_0.ON_ENTER_DONE = "NewMainScene.ON_ENTER_DONE"
slot0_0.ENTER_SILENT_VIEW = "NewMainScene.ENTER_SILENT_VIEW"
slot0_0.EXIT_SILENT_VIEW = "NewMainScene.EXIT_SILENT_VIEW"
slot0_0.L2D_BOUND_CHANGE = "NewMainScene.L2D_BOUND_CHANGE"
slot0_0.STORY_BEGIN = "NewMainScene.STORY_BEGIN"
slot0_0.STORY_END = "NewMainScene.STORY_END"
slot0_0.PAINTING_LOAD_COMPLETE = "NewMainScene.PAINTING_LOAD_COMPLETE"
slot0_0.RESET_L2D = "NewMainScene.RESET_L2D"

slot0_0.getUIName = function(slot0)
	return "NewMainUI"
end

slot0_0.getResource = function(slot0_1)
	return ResPathSupport.MergeLuaArr({
		"ui/newmainui",
		"ui/paintingopacityui",
		"ui/Paintingopacityprogressui",
		"ui/paintingppacityui_atlas",
		"commonbg/bg_main_night",
		"commonbg/bg_main_twilight",
		"commonbg/bg_main_day",
		"ui/lihui_qiehuan01",
		"ui/lihui_qiehuan02",
		"spinematerials",
		"effect/jiehuntexiao",
		"ui/mainuibuffdescwindow",
		"ui/maincalibrationui",
		"clutter/mainui_calibration",
		"clutter/mainui_calibration_mellow",
		"ui/mainsilentviewui",
		"ui/mainui_atlas",
		"ui/exskinlistui",
		"ui/mainliveareaoldui",
		"ui/mainliveareaui",
		"ui/livingareacoverui",
		"ui/newmainclassictheme",
		"clutter/mainui_calibration",
		"ui/mainui_atlas",
		"ui/newmainmellowtheme",
		"clutter/mainui_calibration_mellow",
		"ui/respanel",
		"ui/goldexchangewindow",
		"ui/l2dboundsui",
		"ui/worldstaminarecoverui"
	}, (function ()
		local slot1, slot2
		slot1, slot2 = MainBGView.GetBgAndBgm()

		return ResPathSupport.MergeLuaArr({}, ResPathSupport.GetSoundResList(slot2), ResPathSupport.GetSoundResList(slot0_0.super.getBGM(slot0_1)))
	end)(), (function ()
		slot1, slot2 = MainBGView.GetBgAndBgm()

		return ResPathSupport.MergeLuaArr({}, {
			ResPathSupport.CombinePath(ResPathSupport.ConstPath.BG.CommonBG, slot1)
		})
	end)(), (function ()
		local slot1, slot3, slot0_2, slot4_2
		slot0_2 = {}
		slot1 = getProxy(LivingAreaCoverProxy)
		slot3 = slot1:GetLockList()
		slot4_2 = ResPathSupport.ConstPath.UI.LivingAreaCover

		_.each(slot1:GetUnlockList(), function (slot0)
			table.insert(slot0_2, ResPathSupport.CombinePath(slot4_2, slot0:GetIcon()))
		end)
		_.each(slot3, function (slot0)
			table.insert(slot0_2, ResPathSupport.CombinePath(slot4_2, slot0:GetIcon()))
		end)

		return slot0_2
	end)(), (function ()
		local slot1, slot0_2
		slot0_2 = {}
		slot1 = getProxy(ActivityProxy)

		_.each(slot1:getBannerDisplays(), function (slot0)
			table.insert(slot0_2, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.ActivityBanner, slot0.pic))
		end)

		return slot0_2
	end)(), (function ()
		local slot0_2
		slot0_2 = {}

		_.each(MainActivityBtnView.GetActivityBtnList(), function (slot0)
			local slot1, slot2, slot3, slot4, slot5
			slot1 = slot0.New()
			slot2 = slot1:ResPath()
			slot3 = slot1:GetLinkConfig()

			if slot3 then
				slot4 = slot3.pic

				if slot4 and #slot4 > 0 then
					table.insert(slot0_2, string.lower(ResPathSupport.CombinePath(slot2, slot4)))
				end

				slot4 = slot3.text_pic

				if slot4 and #slot4 > 0 then
					table.insert(slot0_2, string.lower(ResPathSupport.CombinePath(slot2, slot4)))
				end
			end

			slot4 = ResPathSupport.ConstPath.UI.LinkButton
			slot5 = slot1:GetTipImage()

			if slot5 and #slot5 > 0 then
				table.insert(slot0_2, string.lower(ResPathSupport.CombinePath(slot4, slot5)))
			end
		end)
		_.each(MainActivityBtnView.GetSpecailBtns(), function (slot0)
			local slot2, slot3, slot4
			slot2 = ResPathSupport.ConstPath.UI.Base
			slot3 = slot0.New():GetUIName()

			if slot3 and #slot3 > 0 then
				slot4 = string.lower(ResPathSupport.CombinePath(slot2, slot3))

				table.insert(slot0_2, slot4)
				table.insert(slot0_2, slot4 .. "4mellow")
			end
		end)

		return slot0_2
	end)(), (function ()
		local slot0_2
		slot0_2 = {}

		_.each(MainBuffView.CollectBuffs(), function (slot0)
			table.insert(slot0_2, string.lower(slot0:getConfig("icon")))
		end)

		return slot0_2
	end)(), (function ()
		local slot0, slot2
		slot0 = {}
		slot1 = getProxy(PlayerProxy):getData()
		slot2 = PlayerVitaeShipsPage.GetAllUnlockSlotCnt()

		for slot6 = 1, slot2 do
			table.insert(slot0, ResPathSupport.GetShipAllRes(slot1:GetFlagShip()))
		end

		return _.flatten(slot0)
	end)(), slot0_0.super.getResource(slot0_1))
end

slot0_0.needCache = function(slot0)
	return true
end

slot0_0.forceGC = function(slot0)
	return true
end

slot0_0.GetThemeStyle = function(slot0)
	return getProxy(SettingsProxy):GetMainSceneThemeStyle()
end

slot0_0.PlayBGM = function(slot0)
end

slot0_0.GetFlagShip = function(slot0)
	return getProxy(PlayerProxy):getRawData():GetFlagShip()
end

slot0_0.RevertAsmrShip = function(slot0)
	getProxy(BayProxy):ClearChangeSkinAsmr()
end

slot0_0.PlayBgm = function(slot0_1, slot1_1)
	local slot2_1, slot3_1
	slot2_1, slot3_1 = nil

	if underscore.any({
		function ()
			if slot1_1:IsBgmSkin() and getProxy(SettingsProxy):IsBGMEnable() then
				slot2_1 = slot1_1:GetSkinBgm()
			end

			return tobool(slot2_1)
		end,
		function ()
			if getProxy(SettingsProxy):IsEnableMainMusicPlayer() and getProxy(AppreciateProxy):CanPlayMainMusicPlayer() then
				slot2_1 = "MainMusicPlayer"
				slot3_1 = {
					loopType = getProxy(AppreciateProxy):getMusicPlayerLoopType(),
					albumName = getProxy(AppreciateProxy):getMainPlayerAlbumName()
				}
			end

			return tobool(slot2_1)
		end,
		function ()
			local slot0
			slot0, slot2_1 = MainBGView.GetBgAndBgm()

			return tobool(slot2_1)
		end,
		function ()
			slot2_1 = slot0_0.super.getBGM(slot0_1)

			return tobool(slot2_1)
		end
	}, function (slot0)
		return slot0()
	end) then
		pg.BgmMgr.GetInstance():Push(slot0_1.__cname, slot2_1, slot3_1)
	end
end

slot0_0.ResUISettings = function(slot0)
	return {
		showType = PlayerResUI.TYPE_ALL,
		anim = not slot0.resAnimFlag
	}
end

slot0_0.ShowOrHideResUI = function(slot0, slot1)
	if not slot0.isInit then
		return
	end

	slot0_0.super.ShowOrHideResUI(slot0, slot1)
end

slot0_0.init = function(slot0)
	slot0.mainCG = GetOrAddComponent(slot0._tf, typeof(CanvasGroup))
	slot0.bgView = MainBGView.New(slot0._tf:Find("Sea/bg"))
	slot0.paintingView = MainPaintingView.New(slot0._tf:Find("paint"), slot0._tf:Find("paintBg"), slot0.event)
	slot0.effectView = MainEffectView.New(slot0._tf:Find("paint/effect"))
	slot0.buffDescPage = MainBuffDescPage.New(slot0._tf, slot0.event)
	slot0.calibrationPage = MainCalibrationPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.silentView = MainSilentView.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.silentChecker = MainSilentChecker.New(slot0.event)
	slot0.skinExperienceDisplayPage = SkinExperienceDiplayPage.New(slot0._tf, slot0.event)

	if USE_OLD_MAIN_LIVE_AREA_UI then
		slot0.liveAreaPage = MainLiveAreaOldPage.New(slot0._tf, slot0.event)
	else
		slot0.liveAreaPage = MainLiveAreaPage.New(slot0._tf, slot0.event)
	end

	slot0.subMediator = MainReddotMediator.New()
	slot1 = pg.m02

	slot1:registerMediator(slot0.subMediator)

	slot0.sequenceView = MainSequenceView.New()
	slot0.awakeSequenceView = MainAwakeSequenceView.New()
	slot4 = slot0._tf
	slot5 = slot0.event
	slot0.themes = {
		[NewMainScene.THEME_CLASSIC] = NewMainClassicTheme.New(slot0._tf, slot0.event, slot0.contextData),
		[NewMainScene.THEME_MELLOW] = NewMainMellowTheme.New(slot4, slot5, slot0.contextData)
	}

	for slot4, slot5 in pairs(slot0.themes) do
		slot5:RegisterView(slot0)
	end

	slot0:RevertAsmrShip()
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:bind(NewMainScene.FOLD, function (slot0, slot1)
		local slot2
		slot0_1:FoldPanels(slot1)

		slot2 = slot0_1.paintingView.ship

		if not slot2 then
			return
		end

		slot0_1.calibrationPage:ExecuteAction("ShowOrHide", slot1, slot0_1.bgView.ship, slot0_1.theme:GetPaintingOffset(slot2), slot0_1.theme:GetCalibrationBG())
	end)
	slot0_1:bind(NewMainScene.HIDE, function (slot0, slot1)
		local slot2
		slot0_1:HidePanel(slot1)

		slot2 = slot0_1.paintingView.ship

		if not slot2 then
			return
		end

		slot0_1.calibrationPage:ExecuteAction("ShowOrHide", slot1, slot0_1.bgView.ship, slot0_1.theme:GetPaintingOffset(slot2), slot0_1.theme:GetCalibrationBG())
	end)
	slot0_1:bind(NewMainScene.ON_CHANGE_SKIN, function (slot0)
		slot0_1:SwitchToNextShip()
	end)
	slot0_1:bind(NewMainScene.ENTER_SILENT_VIEW, function ()
		slot0_1:ExitCalibrationView()
		slot0_1:FoldPanels(true)
		slot0_1.silentView:ExecuteAction("Show")
	end)
	slot0_1:bind(GAME.WILL_LOGOUT, function ()
		slot0_1:GameLogout()
	end)
	slot0_1:bind(NewMainScene.EXIT_SILENT_VIEW, function ()
		slot0_1:ExitSilentView()
		slot0_1:SetUpSilentChecker()
	end)
	slot0_1:bind(NewMainScene.ON_SKIN_FREEUSAGE_DESC, function (slot0, slot1)
		slot0_1.skinExperienceDisplayPage:ExecuteAction("Show", slot1)
	end)
	slot0_1:bind(NewMainScene.OPEN_LIVEAREA, function (slot0)
		slot0_1.liveAreaPage:ExecuteAction("Show")
	end)
	slot0_1:bind(NewMainScene.L2D_BOUND_CHANGE, function (slot0)
		slot0_1.paintingView:OnBoundChange()
	end)
	slot0_1:SetUp(false, true)
end

slot0_0.SetUp = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot0_1.mainCG.blocksRaycasts = false
	slot0_1.isInit = false
	slot0_1.resAnimFlag = false
	slot3_1 = nil

	seriesAsync({
		function (slot0)
			if slot0_1:CheckDebugBattleLoop() then
				return
			else
				slot0()
			end
		end,
		function (slot0)
			slot0_1.awakeSequenceView:Execute(slot0)
		end,
		function (slot0)
			slot3_1 = slot0_1:GetFlagShip()

			slot0_1.bgView:Init(slot3_1)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1.theme = slot0_1.themes[slot0_1:GetThemeStyle()]

			slot0_1.theme:ExecuteAction("Show", slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1.isInit = true

			slot0_1.theme:PlayEnterAnimation(slot3_1, slot0)
			slot0_1.paintingView:Init(slot3_1, slot0_1.theme:GetPaintingOffset(slot3_1), slot1_1)

			slot0_1.resAnimFlag = true
		end,
		function (slot0)
			slot0_1:PlayBgm(slot3_1)
			slot0_1.effectView:Init(slot3_1)
			slot0_1.theme:init(slot3_1)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:ShowOrHideResUI(slot0_1.theme:ApplyDefaultResUI())
			slot0_1.sequenceView:Execute(slot0)
		end
	}, function ()
		slot0_1:SetUpSilentChecker()
		slot0_1:emit(NewMainScene.ON_ENTER_DONE)

		slot0_1.mainCG.blocksRaycasts = true

		if slot2_1 then
			gcAll()
		end
	end)
end

slot0_0.SetUpSilentChecker = function(slot0)
	local slot1
	slot1 = getProxy(SettingsProxy):GetMainSceneScreenSleepTime()
	slot0.defaultSleepTimeout = Screen.sleepTimeout
	Screen.sleepTimeout = slot1

	if SettingsMainScenePanel.IsEnableStandbyMode() then
		slot0.silentChecker:SetUp()
	end
end

slot0_0.RevertSleepTimeout = function(slot0)
	if slot0.defaultSleepTimeout and Screen.sleepTimeout ~= slot0.defaultSleepTimeout then
		Screen.sleepTimeout = slot0.defaultSleepTimeout
	end

	slot0.defaultSleepTimeout = nil
end

slot0_0.FoldPanels = function(slot0, slot1, slot2)
	if not slot0.theme then
		return
	end

	slot0.foldFlag = slot1

	slot0.theme:OnFoldPanels(slot1, slot2)
	slot0.paintingView:Fold(slot1, 0.5)
	pg.playerResUI:Fold(slot1, 0.5)
	slot0:SetEffectPanelVisible(not slot1)
end

slot0_0.HidePanel = function(slot0, slot1, slot2)
	if not slot0.theme then
		return
	end

	if slot0.foldFlag == slot1 then
		return
	end

	if slot0.calibrationPage and slot0.calibrationPage:GetLoaded() and slot0.calibrationPage:isShowing() then
		return
	end

	slot0.foldFlag = slot1

	slot0.theme:OnFoldPanels(slot1, slot2)

	if slot0._asmrTurnning then
		if slot0.foldFlag == true then
			pg.playerResUI:Fold(slot1, 0.5)
		end
	else
		pg.playerResUI:Fold(slot1, 0.5)
	end

	if not slot1 and slot0._asmrTurnning then
		slot0:SetEffectPanelVisible(false)
	else
		slot0:SetEffectPanelVisible(not slot1)
	end
end

slot0_0.AsmrTurning = function(slot0, slot1)
	slot0._asmrTurnning = slot1

	slot0.paintingView:OnAsmrTurnning(slot1)
	slot0.theme:OnAsmrTurnning(slot1)
	slot0.silentChecker:SetSilentRun(not slot1)

	if not slot0._asmrTurnning then
		slot0:SetUpSilentChecker()
		pg.BgmMgr.GetInstance():ContinuePlay()
	else
		pg.BgmMgr.GetInstance():StopPlay()
	end
end

slot0_0.SwitchToNextShip = function(slot0)
	local slot1
	if slot0.paintingView:IsLoading() or slot0.bgView:IsLoading() or not slot0.theme then
		return
	end

	slot1 = getProxy(PlayerProxy):getRawData():GetNextFlagShip()

	if slot0.bgView.ship:getSkinId() ~= slot1:getSkinId() or slot0.bgView.ship.id ~= slot1.id then
		slot0.bgView:Refresh(slot1)
		slot0:PlayBgm(slot1)
		slot0.paintingView:Refresh(slot1, slot0.theme:GetPaintingOffset(slot1))
		slot0.effectView:Refresh(slot1)
		slot0.theme:OnSwitchToNextShip(slot1)
	end
end

slot0_0.UpdateFlagShip = function(slot0, slot1, slot2)
	if slot0.paintingView:IsLoading() or slot0.bgView:IsLoading() or not slot0.theme then
		return
	end

	slot0.bgView:Refresh(slot1)
	slot0:PlayBgm(slot1)
	slot0.paintingView:SetOnceLoadedCall(slot2.callback)
	slot0.paintingView:Refresh(slot1, slot0.theme:GetPaintingOffset(slot1))
	slot0.effectView:Refresh(slot1)
	slot0.theme:OnSwitchToNextShip(slot1)
end

slot0_0.CheckDebugBattleLoop = function(slot0)
	local slot1
	if not InDebugBattleLoop then
		return false
	end

	slot1 = InDebugBattleLoop

	if #slot1.tempList == 0 then
		if #slot1.loopStages > 0 then
			slot2 = table.remove(slot1.loopStages, 1)

			for slot6 = 1, slot1.loopCount do
				table.insert(slot1.tempList, slot2)
			end
		else
			InDebugBattleLoop = nil

			pg.TipsMgr.GetInstance():ShowTips("finish")

			return false
		end
	end

	slot2 = table.remove(slot1.tempList, 1)

	print(string.format("【正在执行关卡%s的第%d次战斗循环】", slot2, slot1.loopCount - #slot1.tempList))
	slot0:emit(NewMainMediator.DEBUG_BATTLE_LOOP, slot2)

	return true
end

slot0_0.PlayChangeSkinActionOut = function(slot0, slot1)
	slot0.paintingView:PlayChangeSkinActionOut(slot1)
end

slot0_0.PlayChangeSkinActionIn = function(slot0, slot1)
	slot0.paintingView:PlayChangeSkinActionIn(slot1)
end

slot0_0.CheckAndReplayBgm = function(slot0)
	slot1 = slot0:GetFlagShip()

	slot0.theme:Refresh(slot1)
	slot0:PlayBgm(slot1)
end

slot0_0.SetEffectPanelVisible = function(slot0, slot1)
	if slot0.theme then
		slot0.theme:SetEffectPanelVisible(slot1)
	end
end

slot0_0.OnVisible = function(slot0)
	slot0:RevertAsmrShip()

	if not (not slot0.theme or slot0.themes[slot0:GetThemeStyle()] ~= slot0.theme) then
		slot0:Refresh()
	else
		slot0:UnloadTheme()
		slot0:SetUp(true)
	end
end

slot0_0.Refresh = function(slot0_1)
	slot0_1.mainCG.blocksRaycasts = false

	seriesAsync({
		function (slot0)
			if slot0_1:CheckDebugBattleLoop() then
				return
			else
				slot0()
			end
		end,
		function (slot0)
			slot0_1.awakeSequenceView:Execute(slot0)
		end,
		function (slot0)
			local slot1
			slot0_1.isInit = true

			slot0_1:ShowOrHideResUI(slot0_1.theme:ApplyDefaultResUI())

			slot1 = slot0_1:GetFlagShip()

			slot0_1.bgView:Refresh(slot1)
			slot0_1.paintingView:Refresh(slot1, slot0_1.theme:GetPaintingOffset(slot1))
			slot0_1.effectView:Refresh(slot1)
			slot0_1.theme:Refresh(slot1)
			slot0_1:PlayBgm(slot1)
			slot0()
		end,
		function (slot0)
			slot0_1.sequenceView:Execute(slot0)
		end
	}, function ()
		slot0_1:SetUpSilentChecker()
		slot0_1:emit(NewMainScene.ON_ENTER_DONE)

		slot0_1.mainCG.blocksRaycasts = true
	end)
end

slot0_0.OnDisVisible = function(slot0)
	slot0:FoldPanels(false)
	slot0.paintingView:Disable()
	slot0.bgView:Disable()
	slot0.sequenceView:Disable()
	slot0.awakeSequenceView:Disable()

	if slot0.theme then
		slot0.theme:Disable()
	end

	slot0.buffDescPage:Disable()
	slot0.silentChecker:Disable()

	if slot0.silentView and slot0.silentView:isShowing() then
		slot0:ExitSilentView()
	end

	slot0.calibrationPage:Destroy()
	slot0.calibrationPage:Reset()
	slot0.skinExperienceDisplayPage:Destroy()
	slot0.skinExperienceDisplayPage:Reset()
	slot0.liveAreaPage:Destroy()
	slot0.liveAreaPage:Reset()

	slot0.isInit = false

	slot0:RevertSleepTimeout()
	slot0:RevertAsmrShip()
end

slot0_0.UnloadTheme = function(slot0)
	if slot0.theme then
		slot0.theme:Destroy()
		slot0.theme:Reset()

		slot0.theme = nil
	end
end

slot0_0.ExitCalibrationView = function(slot0)
	if slot0.calibrationPage and slot0.calibrationPage:GetLoaded() and slot0.calibrationPage:isShowing() then
		triggerButton(slot0.calibrationPage.backBtn)
	end
end

slot0_0.ExitSilentView = function(slot0)
	if slot0.silentView and slot0.silentView:isShowing() then
		slot0:FoldPanels(false)
		slot0.silentView:Destroy()
		slot0.silentView:Reset()
	end
end

slot0_0.GameLogout = function(slot0)
	slot0:ExitCalibrationView()
	slot0:ExitSilentView()
end

slot0_0.OnPlayerUpdated = function(slot0)
	if slot0.theme and slot0.theme:GetLoaded() then
		slot0.theme:OnPlayerUpdated()
	end
end

slot0_0.OnActivityEntranceChanged = function(slot0)
	if slot0.theme and slot0.theme:GetLoaded() then
		slot0.theme:RefreshActivityEntrance()
	end
end

slot0_0.ShowOrHideBtnEffect = function(slot0, slot1)
	if slot0.theme then
		slot0.theme:ShowOrHideBtnEffect(slot1)
	end
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if slot0.silentView and slot0.silentView:isShowing() then
		slot0:ExitSilentView()

		return
	end

	if slot0.liveAreaPage and slot0.liveAreaPage:GetLoaded() and slot0.liveAreaPage:isShowing() then
		slot0.liveAreaPage:Hide()

		return
	end

	if slot0.calibrationPage and slot0.calibrationPage:GetLoaded() and slot0.calibrationPage:isShowing() then
		triggerButton(slot0.calibrationPage._parentTf)

		return
	end

	pg.SdkMgr.GetInstance():OnAndoridBackPress()
	pg.PushNotificationMgr.GetInstance():PushAll()
end

slot0_0.willExit = function(slot0)
	slot0.bgView:Dispose()

	slot0.bgView = nil

	slot0:UnloadTheme()

	if slot0.calibrationPage then
		slot0.calibrationPage:Destroy()

		slot0.calibrationPage = nil
	end

	if slot0.silentView then
		slot0.silentView:Destroy()

		slot0.silentView = nil
	end

	slot0.paintingView:Dispose()

	slot0.paintingView = nil

	slot0.liveAreaPage:Destroy()

	slot0.liveAreaPage = nil

	slot0.sequenceView:Dispose()

	slot0.sequenceView = nil

	slot0.awakeSequenceView:Dispose()

	slot0.awakeSequenceView = nil

	slot0.effectView:Dispose()

	slot0.effectView = nil

	pg.m02:removeMediator(slot0.subMediator.__cname)

	slot0.subMediator = nil

	slot0.buffDescPage:Destroy()

	slot0.buffDescPage = nil

	slot0.silentChecker:Dispose()

	slot0.silentChecker = nil

	slot0.skinExperienceDisplayPage:Destroy()

	slot0.skinExperienceDisplayPage = nil

	slot0:RevertSleepTimeout()
end

return slot0_0
