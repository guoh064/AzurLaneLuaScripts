local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0
slot0_0 = class("MainSilentView", import("view.base.BaseSubView"))
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6_0 = 6
slot7_0 = 7
slot8_0 = {
	[slot1_0] = "noti_1",
	[slot2_0] = "noti_2",
	[slot3_0] = "noti_1",
	[slot4_0] = "noti_1",
	[slot5_0] = "noti_1",
	[slot6_0] = "noti_1",
	[slot7_0] = "noti_1"
}
slot9_0 = 1
slot10_0 = 2

slot0_0.getUIName = function(slot0)
	return "MainSilentViewUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.cg = slot0._tf:GetComponent(typeof(CanvasGroup))
	slot0.animationPlayer = slot0._tf:GetComponent(typeof(Animation))
	slot0.dftAniEvent = slot0._tf:GetComponent(typeof(DftAniEvent))
	slot0.timeTxt = slot0._tf:Find("adapt/en/time"):GetComponent(typeof(Text))
	slot0.timeEnTxt = slot0._tf:Find("adapt/en"):GetComponent(typeof(Text))
	slot1 = slot0._tf:Find("adapt/battery/Text")
	slot0.batteryTxt = slot1:GetComponent(typeof(Text))
	slot0.electric = {
		slot0._tf:Find("adapt/battery/kwh/1"),
		slot0._tf:Find("adapt/battery/kwh/2"),
		slot0._tf:Find("adapt/battery/kwh/3")
	}
	slot0.dateTxt = slot0._tf:Find("adapt/date"):GetComponent(typeof(Text))
	slot0.changeBtn = slot0._tf:Find("change")
	slot0.tips = UIItemList.New(slot0._tf:Find("tips"), slot0._tf:Find("tips/tpl"))
	slot0.chatTr = slot0._tf:Find("chat")
	slot0.chatTxt = slot0.chatTr:GetComponent(typeof(Text))
	slot0.changeSkinBtn = MainChangeSkinBtn.New(slot0.changeBtn, slot0.event)
	slot0.systemTimeUtil = LocalSystemTimeUtil.New()
	slot0.musicPlayerView = MainMusicPlayerView.New(slot0._tf:Find("adapt"), slot0.event)

	slot0.musicPlayerView:Load(slot0._tf:Find("adapt/MusicPlayer").gameObject)
	slot0.musicPlayerView:ActionInvoke("Hide")

	slot0.playedList = {}
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.changeBtn, function ()
		slot0_1:TrackingSwitchShip()

		slot0_1.changeSkinCount = slot0_1.changeSkinCount + 1

		slot0_1.changeSkinBtn:OnClick()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Tracking(slot9_0)
		slot0_1:Exit()
	end, SFX_PANEL)
	slot0_1:bind(GAME.ZERO_HOUR_OP_DONE, function ()
		slot0_1:FlushDate()
	end)
	slot0_1:bind(GAME.REMOVE_LAYERS, function (slot0, slot1)
		slot0_1:OnRemoveLayer(slot1.context)
	end)
	slot0_1:bind(MainWordView.SET_CONTENT, function (slot0, slot1, slot2)
		slot0_1:SetChatTxt(slot2)
	end)
	slot0_1:bind(MainWordView.START_ANIMATION, function (slot0, slot1, slot2)
		slot0_1:RemoveChatTimer()
		slot0_1:AddChatTimer(slot1 + slot2)
	end)
	slot0_1:bind(MainWordView.STOP_ANIMATION, function (slot0, slot1, slot2)
		slot0_1:RemoveChatTimer()
		slot0_1:SetChatTxt("")
	end)
	slot0_1.changeSkinBtn:Flush()
end

slot0_0.RemoveChatTimer = function(slot0)
	if slot0.chatTimer then
		slot0.chatTimer:Stop()

		slot0.chatTimer = nil
	end
end

slot0_0.AddChatTimer = function(slot0_1, slot1)
	slot0_1.chatTimer = Timer.New(function ()
		slot0_1:SetChatTxt("")
	end, slot1, 1)

	slot0_1.chatTimer:Start()
end

slot0_0.SetChatTxt = function(slot0, slot1)
	setActive(slot0.chatTr, slot1 and slot1 ~= "")

	slot0.chatTxt.text = slot1 or ""
end

slot0_0.OnRemoveLayer = function(slot0, slot1)
	if slot1.mediator == CommissionInfoMediator or slot1.mediator == NotificationMediator then
		slot0:Exit()
	end
end

slot0_0.Exit = function(slot0_1, slot1_1)
	slot0_1:RemoveChatTimer()
	slot0_1:TrackingSwitchShip()
	slot0_1.dftAniEvent:SetEndEvent(nil)
	slot0_1.dftAniEvent:SetEndEvent(function ()
		slot0_1:emit(NewMainScene.EXIT_SILENT_VIEW)

		if slot1_1 then
			slot1_1()
		end
	end)
	slot0_1.animationPlayer:Play("anim_silentview_out")
end

slot0_0.Tracking = function(slot0, slot1)
	slot4 = slot0.changeSkinCount

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildExitSilentView(slot0.enterTime, pg.TimeMgr.GetInstance():GetServerTime(), slot1))
end

slot0_0.TrackingSwitchShip = function(slot0)
	local slot1
	if not getProxy(PlayerProxy) then
		return
	end

	slot1 = getProxy(PlayerProxy):getRawData()

	if not slot1 then
		return
	end

	slot2 = slot1:GetFlagShip()
	slot3 = slot2:getSkinId()

	if isa(slot2, VirtualEducateCharShip) then
		slot3 = 0
	end

	slot4 = pg.TimeMgr.GetInstance():GetServerTime()

	pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildSwitchPainting(slot3, slot4 - slot0.paintingTime))

	slot0.paintingTime = slot4
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:FlushTips()
	slot0:FlushBattery()
	slot0:FlushTime()
	slot0:FlushDate()
	slot0:FlushMusicPlayer()
	slot0:AddTimer()
	slot0:SetChatTxt("")

	slot0.changeSkinCount = 0
	slot0.enterTime = pg.TimeMgr.GetInstance():GetServerTime()
	slot0.paintingTime = slot0.enterTime
end

slot0_0.Reset = function(slot0)
	slot0_0.super.Reset(slot0)

	slot0.exited = false
end

slot0_0.AddTimer = function(slot0_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		slot0_1:FlushTips()
		slot0_1:FlushBattery()
	end, 30, -1)

	slot0_1.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.FlushTips = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = {}

	slot0_1:CollectTips(slot1_1)

	slot2_1 = {}
	slot3 = slot0_1.tips

	slot3:make(function (slot0, slot1, slot2_2)
		if UIItemList.EventUpdate == slot0 then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]
			slot2_2:Find("icon"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/MainUI_atlas", slot8_0[slot3_2.type])

			setText(slot2_2:Find("num"), slot3_2.count)
			setText(slot2_2:Find("Text"), i18n("main_silent_tip_" .. slot3_2.type))
			onButton(slot0_1, slot2_2, function ()
				slot0_1:PlayTipOutAnimation(slot2_2, function ()
					slot0_1:Skip(slot3_2.type)
				end)
			end, SFX_PANEL)
			slot0_1:InsertAnimation(slot2_1, slot2_2)
		end
	end)

	slot3 = slot0_1.tips

	slot3:align(#slot1_1)
	seriesAsync(slot2_1, function ()
	end)
end

slot0_0.PlayTipOutAnimation = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1
	slot0_1.cg.blocksRaycasts = false
	slot3 = slot1:GetComponent(typeof(Animation))
	slot4_1 = slot1:GetComponent(typeof(DftAniEvent))

	slot4_1:SetEndEvent(nil)
	slot4_1:SetEndEvent(function ()
		slot0_1.cg.blocksRaycasts = true

		slot4_1:SetEndEvent(nil)
		slot2_1()
	end)
	slot3:Play("anim_silentview_tip_out")
end

slot0_0.InsertAnimation = function(slot0_1, slot1, slot2_1)
	local slot3_1
	if table.contains(slot0_1.playedList, slot2_1) then
		return
	end

	slot3_1 = GetOrAddComponent(slot2_1, typeof(CanvasGroup))
	slot3_1.alpha = 0

	table.insert(slot1, function (slot0)
		if slot0_1.exited then
			return
		end

		slot3_1.alpha = 1

		slot2_1:GetComponent(typeof(Animation)):Play("anim_silentview_tip_in")
		onDelayTick(slot0, 0.066)
	end)
	table.insert(slot0_1.playedList, slot2_1)
end

slot0_0.Skip = function(slot0, slot1_1)
	slot0:Tracking(slot10_0)
	slot0:Exit(function ()
		if slot1_1 == slot1_0 then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.EVENT)
		elseif slot1_1 == slot2_0 then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.GETBOAT)
		elseif slot1_1 == slot3_0 then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.TECHNOLOGY)
		elseif slot1_1 == slot4_0 then
			pg.m02:sendNotification(GAME.GO_SCENE, SCENE.NAVALACADEMYSCENE, {
				warp = NavalAcademyScene.WARP_TO_TACTIC
			})
		end
	end)
end

slot0_0.CollectTips = function(slot0, slot1)
	slot0:CollectEventTips(slot1)
	slot0:CollectBuildTips(slot1)
	slot0:CollectTechTips(slot1)
	slot0:CollectStudentTips(slot1)
	slot0:CollectIslandTips(slot1)
	slot0:CollectChapterAutoTips(slot1)
end

slot0_0.CollectEventTips = function(slot0, slot1)
	local slot2
	slot2 = getProxy(EventProxy):countByState(EventInfo.StateFinish)

	if slot2 > 0 then
		table.insert(slot1, {
			count = slot2,
			type = slot1_0
		})
	end
end

slot0_0.CollectBuildTips = function(slot0, slot1)
	local slot2
	slot2 = getProxy(BuildShipProxy):getFinishCount()

	if slot2 > 0 then
		table.insert(slot1, {
			count = slot2,
			type = slot2_0
		})
	end
end

slot0_0.CollectTechTips = function(slot0, slot1)
	local slot3
	slot3 = 0

	for slot7, slot8 in pairs(getProxy(TechnologyProxy):getPlanningTechnologys()) do
		if slot8:isCompleted() then
			slot3 = slot3 + 1
		end
	end

	if slot3 > 0 then
		table.insert(slot1, {
			count = slot3,
			type = slot3_0
		})
	end
end

slot0_0.CollectStudentTips = function(slot0, slot1)
	local slot3
	slot3 = 0

	for slot7, slot8 in pairs(getProxy(NavalAcademyProxy):RawGetStudentList()) do
		if slot8:IsFinish() then
			slot3 = slot3 + 1
		end
	end

	if slot3 > 0 then
		table.insert(slot1, {
			count = slot3,
			type = slot4_0
		})
	end
end

slot0_0.CollectIslandTips = function(slot0, slot1)
	local slot2, slot3
	if LOCK_ISLAND_DISPLAY then
		return
	end

	slot2, slot3 = getProxy(SystemTipProxy):GetIslandTipInfos()

	if slot2 > 0 then
		table.insert(slot1, {
			count = slot2,
			type = slot5_0
		})
	end

	if slot3 > 0 then
		table.insert(slot1, {
			count = slot3,
			type = slot6_0
		})
	end
end

slot0_0.CollectChapterAutoTips = function(slot0, slot1)
	local slot3, slot4
	slot3, slot4 = getProxy(ChapterAutoProxy):GetCntInfo()

	if slot4 > 0 and slot3 == slot4 then
		table.insert(slot1, {
			count = slot4,
			type = slot7_0
		})
	end
end

slot0_0.FlushBattery = function(slot0)
	local slot2
	if SystemInfo.batteryLevel < 0 then
		slot1 = 1
	end

	slot2 = math.floor(slot1 * 100)
	slot0.batteryTxt.text = slot2 .. "%"
	slot3 = 1 / #slot0.electric

	for slot7, slot8 in ipairs(slot0.electric) do
		setActive(slot8, not (slot2 < (slot7 - 1) * slot3))
	end
end

slot0_0.FlushTime = function(slot0_1)
	local slot1
	slot1 = slot0_1.systemTimeUtil

	slot1:SetUp(function (slot0, slot1, slot2)
		if SettingsMainScenePanel.IsEnable24HourSystem() then
			slot0_1.timeEnTxt.color = Color.New(1, 1, 1, 0)
		else
			slot0_1.timeEnTxt.color = Color.New(1, 1, 1, 1)

			if slot0 > 12 then
				slot0 = slot0 - 12
			end
		end

		if slot0 < 10 then
			slot0 = "0" .. slot0
		end

		slot0_1.timeTxt.text = slot0 .. ":" .. slot1
		slot0_1.timeEnTxt.text = slot2
	end)
end

slot11_0 = {
	"MONDAY",
	"TUESDAY",
	"WEDNESDAY",
	"THURSDAY",
	"FRIDAY",
	"SATURDAY",
	"SUNDAY"
}
slot12_0 = {
	"JAN",
	"FEB",
	"MAR",
	"APR",
	"MAY",
	"JUN",
	"JUL",
	"AUG",
	"SEP",
	"OCT",
	"NOV",
	"DEC"
}

slot0_0.FlushDate = function(slot0)
	local slot2, slot4
	slot2 = string.split(os.date("%Y/%m/%d"), "/")
	slot4 = tonumber(slot2[2])
	slot0.dateTxt.text = table.concat({
		slot11_0[pg.TimeMgr.GetInstance():GetServerWeek()],
		slot12_0[slot4],
		slot2[3],
		slot2[1]
	}, " / ")
end

slot0_0.FlushMusicPlayer = function(slot0)
	local slot1
	slot1 = pg.BgmMgr.GetInstance():GetNow() == "MainMusicPlayer"

	if tobool(slot0.musicPlayerView:isShowing()) ~= slot1 then
		if slot1 then
			slot0.musicPlayerView:ExecuteAction("Show", true)
		else
			slot0.musicPlayerView:ExecuteAction("Hide")
		end
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveChatTimer()

	slot0.exited = true

	slot0.dftAniEvent:SetEndEvent(nil)
	slot0:RemoveTimer()
	slot0.changeSkinBtn:Dispose()

	slot0.changeSkinBtn = nil

	slot0.systemTimeUtil:Dispose()

	slot0.systemTimeUtil = nil

	slot0.musicPlayerView:Destroy()

	slot0.musicPlayerView = nil
end

return slot0_0
