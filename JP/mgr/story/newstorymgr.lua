local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0
pg = pg or {}
slot0_0 = singletonClass("NewStoryMgr")
pg.NewStoryMgr = slot0_0
slot1_0 = 1
slot2_0 = 2
slot3_0 = 3
slot4_0 = 4
slot5_0 = 5
slot6_0 = 6
slot7_0 = 7
slot8_0 = Color.New(1, 0.8705, 0.4196, 1)
slot9_0 = Color.New(1, 1, 1, 1)

require("Mgr/Story/Include")

slot10_0 = true

slot11_0 = function(...)
	if slot10_0 and IsUnityEditor then
		originalPrint(...)
	end
end

slot12_0 = {
	"",
	"JP",
	"KR",
	"US",
	""
}

slot13_0 = function(slot0)
	local slot1, slot3, slot4, slot5, slot2_1
	slot1 = slot12_0[PLATFORM_CODE]

	if slot0 == "index" then
		slot0 = slot0 .. slot1
	end

	slot2_1 = nil

	if PLATFORM_CODE == PLATFORM_JP then
		slot5 = "."
		slot2_1 = "GameCfg.story" .. slot1 .. slot5 .. slot0
	else
		slot5 = slot0
		slot2_1 = "GameCfg.story" .. "." .. slot5
	end

	slot3, slot4 = pcall(function ()
		return require(slot2_1)
	end)

	if not slot3 then
		slot5 = true

		if UnGamePlayState then
			local slot6_1
			slot6_1 = "GameCfg.dungeon." .. slot0

			if pcall(function ()
				return require(slot6_1)
			end) then
				slot5 = false
			end
		end

		if slot5 then
			errorMsg("不存在剧情ID对应的Lua:" .. slot0)
		end
	end

	return slot3 and slot4
end

slot0_0.GetScript = function(slot0, slot1)
	return slot13_0(slot1)
end

slot0_0.SetData = function(slot0, slot1)
	slot0.playedList = {}

	for slot5, slot6 in ipairs(slot1) do
		slot7 = slot6

		if slot6 == 20008 then
			slot7 = 1131
		end

		if slot6 == 20009 then
			slot7 = 1132
		end

		if slot6 == 20010 then
			slot7 = 1133
		end

		if slot6 == 20011 then
			slot7 = 1134
		end

		if slot6 == 20012 then
			slot7 = 1135
		end

		if slot6 == 20013 then
			slot7 = 1136
		end

		if slot6 == 20014 then
			slot7 = 1137
		end

		slot0.playedList[slot7] = true
	end
end

slot0_0.SetPlayedFlag = function(slot0, slot1)
	slot11_0("Update story id", slot1)

	slot0.playedList[slot1] = true
end

slot0_0.SetPlayedFlagList = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0.playedList[slot6] = true
	end
end

slot0_0.GetPlayedFlag = function(slot0, slot1)
	return slot0.playedList[slot1]
end

slot0_0.GetPlayedList = function(slot0)
	return slot0.playedList
end

slot0_0.IsPlayed = function(slot0_1, slot1, slot2_1)
	if type(slot1) ~= "table" then
		slot1 = {
			slot1
		}
	end

	return underscore.any(slot1, function (slot0)
		local slot2, slot3, slot4, slot5
		slot5, slot2 = slot0_1:StoryName2StoryId(slot0)
		slot3 = slot0_1:GetPlayedFlag(slot5)
		slot4 = true

		if slot2 and not slot2_1 then
			slot5 = slot0_1:GetPlayedFlag(slot2)
			slot4 = slot5
		end

		return slot3 and slot4
	end)
end

slot14_0 = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0) do
		slot1[slot6] = slot5
	end

	return slot1
end

slot0_0.StoryName2StoryId = function(slot0, slot1)
	if not slot0_0.indexs then
		slot0_0.indexs = slot14_0(slot13_0("index"))
	end

	if not slot0_0.againIndexs then
		slot0_0.againIndexs = slot14_0(slot13_0("index_again"))
	end

	return slot0_0.indexs[slot1], slot0_0.againIndexs[slot1]
end

slot0_0.StoryId2StoryName = function(slot0, slot1)
	if not slot0_0.indexIds then
		slot0_0.indexIds = slot13_0("index")
	end

	if not slot0_0.againIndexIds then
		slot0_0.againIndexIds = slot13_0("index_again")
	end

	return slot0_0.indexIds[slot1], slot0_0.againIndexIds[slot1]
end

slot0_0.StoryLinkNames = function(slot0, slot1)
	if not slot0_0.linkNames then
		slot0_0.linkNames = slot13_0("index_link")
	end

	return slot0_0.linkNames[slot1]
end

slot0_0._GetStoryPaintingsByName = function(slot0, slot1)
	return slot1:GetUsingPaintingNames()
end

slot0_0.GetStoryPaintingsByName = function(slot0, slot1)
	local slot2
	slot2 = slot13_0(slot1)

	if not slot2 then
		slot11_0("not exist story file")

		return {}
	end

	return slot0:_GetStoryPaintingsByName(Story.New(slot2, false))
end

slot0_0.GetStoryPaintingsByNameList = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		slot12 = slot8

		for slot12, slot13 in ipairs(slot0:GetStoryPaintingsByName(slot12)) do
			slot3[slot13] = true
		end
	end

	for slot7, slot8 in pairs(slot3) do
		table.insert(slot2, slot7)
	end

	return slot2
end

slot0_0.GetStoryPaintingsById = function(slot0, slot1)
	return slot0:GetStoryPaintingsByIdList({
		slot1
	})
end

slot0_0.GetStoryPaintingsByIdList = function(slot0_1, slot1)
	return slot0_1:GetStoryPaintingsByNameList(_.map(slot1, function (slot0)
		return slot0_1:StoryId2StoryName(slot0)
	end))
end

slot0_0.ShouldDownloadRes = function(slot0, slot1)
	return _.any(slot0:GetStoryPaintingsByName(slot1), function (slot0)
		return PaintingGroupConst.VerifyPaintingFileName(slot0)
	end)
end

slot0_0.Init = function(slot0_1, slot1_1)
	slot0_1.state = slot1_0

	LoadAndInstantiateAsync("ui", "NewStoryUI", function (slot0)
		slot0_1.UIOverlay = GameObject.Find("Overlay/UIOverlay")

		slot0.transform:SetParent(slot0_1.UIOverlay.transform, false)
		slot0_1:_Init(slot0, slot1_1)
	end, true, true)
end

slot0_0._Init = function(slot0_1, slot1, slot2)
	slot0_1.playedList = {}
	slot0_1.playQueue = {}
	slot0_1._go = slot1
	slot0_1._tf = tf(slot0_1._go)
	slot0_1.frontTr = findTF(slot0_1._tf, "front")
	slot0_1.frontEvtTr = findTF(slot0_1._tf, "block")
	slot0_1.skipBtn = findTF(slot0_1._tf, "front/btns/btns/skip_button")
	slot0_1.autoBtn = findTF(slot0_1._tf, "front/btns/btns/auto_button")
	slot0_1.autoBtnImg = findTF(slot0_1._tf, "front/btns/btns/auto_button/sel"):GetComponent(typeof(Image))
	slot0_1.alphaImage = slot0_1._tf:GetComponent(typeof(Image))
	slot0_1.mainImage = slot0_1._tf:GetComponent(typeof(Image))
	slot0_1.recordBtn = findTF(slot0_1._tf, "front/btns/record")
	slot0_1.hideUIBtn = findTF(slot0_1._tf, "front/btns/btns/hide_ui_button")
	slot0_1.dialogueContainer = findTF(slot0_1._tf, "front/dialogue")
	slot0_1.players = {
		AsideStoryPlayer.New(slot1),
		DialogueStoryPlayer.New(slot1),
		BgStoryPlayer.New(slot1),
		CarouselPlayer.New(slot1),
		VedioStoryPlayer.New(slot1),
		CastStoryPlayer.New(slot1),
		SpAnimStoryPlayer.New(slot1),
		BlinkStoryPlayer.New(slot1),
		SubPageStoryPlayer.New(slot1),
		CGStoryPlayer.New(slot1)
	}
	slot0_1.setSpeedPanel = StorySetSpeedPanel.New(slot0_1._tf, function (slot0)
		slot0_1:UpdatePlaySpeed(slot0)
	end)
	slot0_1.recordPanel = NewStoryRecordPanel.New()
	slot0_1.recorder = StoryRecorder.New()

	setActive(slot0_1._go, false)

	slot0_1.state = slot2_0

	if slot2 then
		slot2()
	end
end

slot0_0.GetPlayer = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.players) do
		if isa(slot6, slot1) then
			return slot6
		end
	end

	return nil
end

slot0_0.Play = function(slot0_1, slot1, slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7)
	table.insert(slot0_1.playQueue, {
		slot1,
		slot2,
		slot7
	})

	if #slot0_1.playQueue == 1 then
		local slot8_1
		slot8_1 = nil

		slot8_1 = function()
			local slot1_2
			if #slot0_1.playQueue == 0 then
				return
			end

			slot1_2 = slot0_1.playQueue[1][2]

			slot0_1:SoloPlay(slot0_1.playQueue[1][1], function (slot0, slot1)
				if slot1_2 then
					slot1_2(slot0, slot1)
				end

				table.remove(slot0_1.playQueue, 1)
				slot8_1()
			end, slot3_1, slot4_1, slot5_1, slot6_1, slot0_1.playQueue[1][3])
		end

		slot8_1()
	end
end

slot0_0.Pause = function(slot0)
	if slot0.state ~= slot3_0 then
		slot11_0("state is not 'running'")

		return
	end

	slot0.state = slot4_0

	for slot4, slot5 in ipairs(slot0.players) do
		slot5:Pause()
	end
end

slot0_0.Resume = function(slot0)
	if slot0.state ~= slot4_0 then
		slot11_0("state is not 'pause'")

		return
	end

	slot0.state = slot3_0

	for slot4, slot5 in ipairs(slot0.players) do
		slot5:Resume()
	end
end

slot0_0.Stop = function(slot0)
	if slot0.state ~= slot3_0 then
		slot11_0("state is not 'running'")

		return
	end

	if slot0.currPlayer and slot0.currPlayer:WaitForEvent() then
		return
	end

	slot0.state = slot5_0

	for slot4, slot5 in ipairs(slot0.players) do
		slot5:Stop()
	end
end

slot0_0.PlayForAcivitySpStory = function(slot0_1, slot1_1, slot2_1, slot3, slot4, slot5, slot6, slot7)
	slot0_1:Play(slot1_1, function ()
		_.each(slot0_1.branchSelectCache, function (slot0)
			local slot1
			slot1 = ActivitySpStoryNode.GetOptionBranchByStoryName(slot1_1, slot0)

			if slot1 then
				slot0_1:SendNotification(GAME.STORY_UPDATE, {
					storyId = slot13_0(slot1.story).id
				})
			end
		end)

		slot0_1.branchSelectCache = nil

		slot2_1()
	end, slot3, slot4, slot5, slot6, slot7)
end

slot0_0.PlayForTb = function(slot0, slot1, slot2, slot3, slot4)
	slot0:Play(slot1, slot3, slot4, false, false, true, slot2)
end

slot0_0.PlayForWorld = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8)
	slot0.optionSelCodes = slot2 or {}
	slot0.autoPlayFlag = slot6

	slot0:Play(slot1, slot3, slot4, slot5, slot7, true, slot8)
end

slot0_0.ForceAutoPlay = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5)
	slot0_1.autoPlayFlag = true

	slot0_1:Play(slot1, function (slot0, slot1)
		slot2_1(slot0, slot1, slot0_1.isAutoPlay)
	end, slot3, slot4, true, false, slot5)
end

slot0_0.ForceManualPlay = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5)
	slot0_1.banPlayFlag = true

	slot0_1:Play(slot1, function (slot0, slot1)
		slot2_1(slot0, slot1, slot0_1.isAutoPlay)
	end, slot3, slot4, true, false, slot5)
end

slot0_0.ReViewPlay = function(slot0, ...)
	slot0.isReView = true

	slot0:Play(...)
end

slot0_0.SeriesPlay = function(slot0_1, slot1, slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1)
	local slot8
	slot8 = {}

	for slot12, slot13_1 in ipairs(slot1) do
		table.insert(slot8, function (slot0)
			slot0_1:SoloPlay(slot13_1, slot0, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1)
		end)
	end

	seriesAsync(slot8, slot2)
end

slot0_0.SoloPlay = function(slot0, slot1, slot2_1, slot3, slot4, slot5, slot6, slot7)
	local slot9, slot10, slot8_1
	slot11_0("Play Story:", slot1)

	slot8_1 = 1

	slot9 = function(slot0_2, slot1_2)
		slot8_1 = slot8_1 - 1

		if slot2_1 and slot8_1 == 0 then
			onNextTick(function ()
				slot2_1(slot0_2, slot1_2)
			end)
		end
	end

	slot10 = slot13_0(slot1)

	if not slot10 then
		slot9(false)
		slot11_0("not exist story file")

		return nil
	end

	if slot0:IsReView() then
		slot3 = true
	end

	slot0.storyScript = Story.New(slot10, slot3, slot0.optionSelCodes, slot5, slot6, slot7)

	if not slot0:CheckState() then
		slot11_0("story state error")
		slot9(false)

		return nil
	end

	if not slot0.storyScript:CanPlay() then
		slot11_0("story cant be played")
		slot9(false)

		return nil
	end

	slot0:ExecuteScript(slot9)
end

slot0_0.ExecuteScript = function(slot0_1, slot1_1)
	seriesAsync({
		function (slot0)
			slot0_1:CheckResDownload(slot0_1.storyScript, slot0)
		end,
		function (slot0)
			originalPrint("start load story window...")
			slot0_1:CheckAndLoadDialogue(slot0_1.storyScript, slot0)
		end
	}, function ()
		local slot0
		originalPrint("enter story...")
		slot0_1:OnStart()

		slot0 = {}
		slot0_1.currPlayer = nil
		slot0_1.progress = 0

		for slot4_2, slot5_2 in ipairs(slot0_1.storyScript.steps) do
			table.insert(slot0, function (slot0)
				local slot1
				slot0_1.progress = slot4_2

				slot0_1:SendNotification(GAME.STORY_NEXT)

				slot1 = slot0_1.players[slot5_2:GetMode()]
				slot0_1.currPlayer = slot1

				slot1:Play(slot0_1.storyScript, slot4_2, slot0)
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:OnEnd(slot1_1)
		end)
	end)
end

slot0_0.SendNotification = function(slot0, slot1, slot2)
	pg.m02:sendNotification(slot1, slot2)
end

slot0_0.CheckResDownload = function(slot0, slot1, slot2)
	SplitPackConst.DownloadByLuaArr(slot0:_GetResList(slot1), slot2)
end

slot15_0 = function(slot0, slot1_1)
	ResourceMgr.Inst:getAssetAsync("ui/" .. slot0, "", UnityEngine.Events.UnityAction_UnityEngine_Object(function (slot0)
		slot1_1(slot0)
	end), true, true)
end

slot0_0.CheckAndLoadDialogue = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetDialogueStyleName()

	if not slot0_1.dialogueContainer:Find(slot3_1) then
		slot15_0("NewStoryDialogue" .. slot3_1, function (slot0)
			Object.Instantiate(slot0, slot0_1.dialogueContainer).name = slot3_1

			slot2_1()
		end)
	else
		slot2_1()
	end
end

slot0_0.CheckState = function(slot0)
	if slot0.state == slot3_0 or slot0.state == slot1_0 or slot0.state == slot4_0 then
		return false
	end

	return true
end

slot0_0.RegistSkipBtn = function(slot0_1)
	local slot1_1
	slot1_1 = function()
		slot0_1:TrackingSkip()
		slot0_1.storyScript:SkipAll()
		slot0_1.currPlayer:NextOneImmediately()
	end

	onButton(slot0_1, slot0_1.skipBtn, function ()
		local slot0
		if slot0_1:IsStopping() or slot0_1:IsPausing() then
			return
		end

		if not slot0_1.currPlayer:CanSkip() then
			return
		end

		if slot0_1:IsReView() or slot0_1.storyScript:IsPlayed() or not slot0_1.storyScript:ShowSkipTip() then
			slot1_1()

			return
		end

		slot0_1:Pause()

		slot0_1.isOpenMsgbox = true
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			parent = rtf(slot0_1._tf:Find("front")),
			content = i18n("story_skip_confirm"),
			onYes = function ()
				slot0_1:Resume()
				slot1_1()
			end,
			onNo = function ()
				slot0_1.isOpenMsgbox = false

				slot0_1:Resume()
			end
		})
	end, SFX_PANEL)
end

slot0_0.RegistAutoBtn = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.autoBtn, function ()
		if slot0_1:IsStopping() or slot0_1:IsPausing() then
			return
		end

		if slot0_1.storyScript:GetAutoPlayFlag() then
			slot0_1.storyScript:StopAutoPlay()
			slot0_1.currPlayer:CancelAuto()
		else
			slot0_1.storyScript:SetAutoPlay()
			slot0_1.currPlayer:NextOne()
		end

		if slot0_1.storyScript then
			slot0_1:UpdateAutoBtn()
		end
	end, SFX_PANEL)

	slot1 = slot0_1:IsAutoPlay()

	if slot1 then
		slot0_1.storyScript:SetAutoPlay()
		slot0_1:UpdateAutoBtn()

		slot0_1.autoPlayFlag = false
	end

	slot0_1.banPlayFlag = false
	slot0_1.isAutoPlay = slot1
end

slot0_0.RegistRecordBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.recordBtn, function ()
		if slot0_1.storyScript:GetAutoPlayFlag() then
			return
		end

		if not slot0_1.recordPanel:CanOpen() then
			return
		end

		slot0_1.recordPanel.Show(slot0_1.recordPanel, slot0_1.recorder)
	end, SFX_PANEL)
end

slot0_0.TriggerAutoBtn = function(slot0)
	if not slot0:IsRunning() then
		return
	end

	triggerButton(slot0.autoBtn)
end

slot0_0.TriggerSkipBtn = function(slot0)
	if not slot0:IsRunning() then
		return
	end

	triggerButton(slot0.skipBtn)
end

slot0_0.ForEscPress = function(slot0)
	if slot0.recordPanel:IsShowing() then
		slot0.recordPanel:Hide()
	elseif not slot0.currPlayer or not slot0.currPlayer:WaitForEvent() then
		if not slot0.currPlayer or not slot0.storyScript or not slot0.storyScript.hideSkip then
			slot0:TriggerSkipBtn()
		end
	end
end

slot0_0.UpdatePlaySpeed = function(slot0, slot1)
	if slot0:IsRunning() and slot0.storyScript then
		slot0.storyScript:SetPlaySpeed(slot1)
	end
end

slot0_0.GetPlaySpeed = function(slot0)
	if slot0:IsRunning() and slot0.storyScript then
		return slot0.storyScript:GetPlaySpeed()
	end
end

slot0_0.OnStart = function(slot0)
	local slot1
	slot0.recorder:Clear()
	removeOnButton(slot0._go)
	removeOnButton(slot0.skipBtn)
	removeOnButton(slot0.autoBtn)
	removeOnButton(slot0.recordBtn)
	setActive(slot0.frontEvtTr, false)

	slot0.mainImage.color = Color(0, 0, 0, slot0.storyScript:GetStoryAlpha())

	setActive(slot0.recordBtn, not slot0.storyScript:ShouldHideRecord())
	slot0:ClearStoryEventTriggerListener()

	slot1 = slot0.storyScript:GetAllStepDispatcherRecallName()

	if #slot1 > 0 then
		slot0.storyEventTriggerListener = StoryEventTriggerListener.New(slot1)
	end

	slot0.mainImage.enabled = not slot0.storyScript:CanInteraction()
	slot0.state = slot3_0

	slot0:TrackingStart()
	slot0:SendNotification(GAME.STORY_BEGIN, slot0.storyScript:GetName())

	if not slot0:IsReView() then
		slot0:SendNotification(GAME.STORY_UPDATE, {
			storyId = slot0.storyScript:GetName()
		})
	end

	pg.DelegateInfo.New(slot0)

	for slot5, slot6 in ipairs(slot0.players) do
		slot6:StoryStart(slot0.storyScript)
	end

	setActive(slot0._go, true)
	slot0._tf:SetAsLastSibling()
	setActive(slot0.skipBtn, not slot0.storyScript:ShouldHideSkip())
	setActive(slot0.autoBtn, not slot0.storyScript:ShouldHideAutoBtn())

	slot0.bgmVolumeValue = pg.CriMgr.GetInstance():getBGMVolume()

	slot0:RegistSkipBtn()
	slot0:RegistAutoBtn()
	slot0:RegistRecordBtn()
	slot0:RegistHideUIBtn()
end

slot0_0.RegistHideUIBtn = function(slot0_1)
	onButton(slot0_1, slot0_1.hideUIBtn, function ()
		if slot0_1.storyScript:GetAutoPlayFlag() then
			slot0_1.storyScript:StopAutoPlay()
			slot0_1.currPlayer:CancelAuto()
			slot0_1:UpdateAutoBtn()
		end

		setActiveByCanvasGroup(slot0_1.frontTr, false)
		setActive(slot0_1.frontEvtTr, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.frontEvtTr, function ()
		setActiveByCanvasGroup(slot0_1.frontTr, true)
		setActive(slot0_1.frontEvtTr, false)
	end, SFX_PANEL)
end

slot0_0.TrackingStart = function(slot0)
	local slot1
	if not getProxy(PlayerProxy) or not getProxy(PlayerProxy):getRawData() then
		return
	end

	slot0.trackFlag = false

	if not slot0.storyScript then
		return
	end

	slot1 = slot0:StoryName2StoryId(slot0.storyScript:GetName())

	if slot1 and not slot0:GetPlayedFlag(slot1) then
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildStoryStart(slot1, 0))

		slot0.trackFlag = true
	end
end

slot0_0.TrackingSkip = function(slot0)
	local slot1
	if not slot0.trackFlag or not slot0.storyScript then
		return
	end

	slot1 = slot0:StoryName2StoryId(slot0.storyScript:GetName())

	if slot1 then
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildStorySkip(slot1, slot0.progress or 0))
	end
end

slot0_0.TrackingOption = function(slot0, slot1, slot2)
	local slot3
	if not slot0.storyScript or not slot1 or not slot2 then
		return
	end

	slot3 = slot0:StoryName2StoryId(slot0.storyScript:GetName())

	if slot3 then
		pg.GameTrackerMgr.GetInstance():Record(GameTrackerBuilder.BuildStoryOption(slot3, slot1 .. "_" .. (slot2 or 0)))
	end
end

slot0_0.ClearStoryEvent = function(slot0)
	if slot0.storyEventTriggerListener then
		slot0.storyEventTriggerListener:Clear()
	end
end

slot0_0.CheckStoryEvent = function(slot0, slot1)
	if slot0.storyEventTriggerListener then
		return slot0.storyEventTriggerListener:ExistCache(slot1)
	end

	return false
end

slot0_0.GetStoryEventArg = function(slot0, slot1)
	if not slot0:CheckStoryEvent(slot1) then
		return nil
	end

	if slot0.storyEventTriggerListener and slot0.storyEventTriggerListener:ExistArg(slot1) then
		return slot0.storyEventTriggerListener:GetArg(slot1)
	end

	return nil
end

slot0_0.UpdateAutoBtn = function(slot0)
	slot0:ClearAutoBtn(slot0.storyScript:GetAutoPlayFlag())
end

slot0_0.ClearAutoBtn = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.autoBtnImg
	slot3 = slot1 and slot8_0
	slot2.color = slot3 or slot9_0
	slot0.isAutoPlay = slot1

	slot0.setSpeedPanel[slot1 and "Show" or "Hide"](slot0.setSpeedPanel, slot0.storyScript)
end

slot0_0.ClearStoryEventTriggerListener = function(slot0)
	if slot0.storyEventTriggerListener then
		slot0.storyEventTriggerListener:Dispose()

		slot0.storyEventTriggerListener = nil
	end
end

slot0_0.Clear = function(slot0_1)
	slot0_1.progress = 0

	slot0_1:ClearStoryEventTriggerListener()

	slot0_1.mainImage.enabled = true

	slot0_1.recorder:Clear()
	slot0_1.recordPanel:Hide()

	slot0_1.autoPlayFlag = false
	slot0_1.banPlayFlag = false
	slot0_1.isReView = false

	removeOnButton(slot0_1._go)
	removeOnButton(slot0_1.skipBtn)
	removeOnButton(slot0_1.recordBtn)
	removeOnButton(slot0_1.autoBtn)
	removeOnButton(slot0_1.hideUIBtn)
	removeOnButton(slot0_1.frontEvtTr)
	slot0_1:ClearAutoBtn(false)

	if isActive(slot0_1._go) then
		pg.DelegateInfo.Dispose(slot0_1)
	end

	if slot0_1.setSpeedPanel then
		slot0_1.setSpeedPanel:Clear()
	end

	setActive(slot0_1.skipBtn, false)
	setActive(slot0_1._go, false)

	slot0_1.branchSelectCache = {}

	_.each(slot0_1.players, function (slot0)
		for slot4, slot5 in pairs(slot0.branchCodeList) do
			_.each(slot5, function (slot0)
				table.insert(slot0_1.branchSelectCache, slot0)
			end)
		end
	end)

	for slot4, slot5 in ipairs(slot0_1.players) do
		slot5:StoryEnd(slot0_1.storyScript)
	end

	slot0_1.optionSelCodes = nil

	slot0_1:SendNotification(GAME.STORY_END)

	if slot0_1.isOpenMsgbox then
		pg.MsgboxMgr.GetInstance():hide()
	end

	slot0_1:RevertBgmVolumeValue()
end

slot0_0.RevertBgmVolumeValue = function(slot0)
	pg.BgmMgr.GetInstance():ContinuePlay()

	slot1 = pg.CriMgr.GetInstance():getBGMVolume()

	if slot0.bgmVolumeValue and slot0.bgmVolumeValue ~= slot1 then
		pg.CriMgr.GetInstance():setBGMVolume(slot0.bgmVolumeValue)
	end

	slot0.bgmVolumeValue = nil
end

slot0_0.OnEnd = function(slot0, slot1)
	local slot2, slot3
	slot0:Clear()

	if slot0.state == slot3_0 or slot0.state == slot5_0 then
		slot0.state = slot6_0
		slot2 = slot0.storyScript:GetNextScriptName()

		if slot2 and not slot0:IsReView() then
			slot0.storyScript = nil

			slot0:SoloPlay(slot2, slot1, true)
		else
			slot3 = slot0.storyScript:GetBranchCode()
			slot0.storyScript = nil

			if slot1 then
				slot1(true, slot3)
			end
		end
	else
		slot0.state = slot6_0
		slot2 = slot0.storyScript:GetBranchCode()

		if slot1 then
			slot1(true, slot2)
		end
	end
end

slot0_0.OnSceneEnter = function(slot0, slot1)
	if not slot0.scenes then
		slot0.scenes = {}
	end

	slot0.scenes[slot1.view] = true
end

slot0_0.OnSceneExit = function(slot0, slot1)
	if not slot0.scenes then
		return
	end

	slot0.scenes[slot1.view] = nil
end

slot0_0.IsReView = function(slot0)
	return tobool(slot0.isReView)
end

slot0_0.IsRunning = function(slot0)
	return slot0.state == slot3_0
end

slot0_0.IsStopping = function(slot0)
	return slot0.state == slot5_0
end

slot0_0.IsPausing = function(slot0)
	return slot0.state == slot4_0
end

slot0_0.IsAutoPlay = function(slot0)
	if slot0.banPlayFlag then
		return false
	end

	return getProxy(SettingsProxy):GetStoryAutoPlayFlag() or slot0.autoPlayFlag == true
end

slot0_0.GetRectSize = function(slot0)
	return Vector2(slot0._tf.rect.width, slot0._tf.rect.height)
end

slot0_0.AddRecord = function(slot0, slot1)
	slot0.recorder:Add(slot1)
end

slot0_0.Quit = function(slot0)
	slot0.recorder:Dispose()
	slot0.recordPanel:Dispose()
	slot0.setSpeedPanel:Dispose()

	if slot0.currPlayer and slot0.currPlayer:WaitForEvent() then
		slot0:Clear()
	end

	slot0.state = slot7_0
	slot0.storyScript = nil
	slot0.currPlayer = nil
	slot0.playQueue = {}
	slot0.playedList = {}
	slot0.scenes = {}
end

slot0_0.Fix = function(slot0_1)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot13, slot14, slot16, slot17
	slot4 = {
		10020,
		10021,
		10022,
		10023,
		10024,
		10025,
		10026,
		10027
	}

	if getProxy(PlayerProxy):getRawData():GetRegisterTime() <= pg.TimeMgr.GetInstance():parseTimeFromConfig({
		{
			2021,
			4,
			8
		},
		{
			9,
			0,
			0
		}
	}) then
		_.each(slot4, function (slot0)
			slot0_1.playedList[slot0] = true
		end)
	end

	slot5 = 5001
	slot6 = 5020
	slot7 = getProxy(TaskProxy)
	slot8 = 0

	for slot12 = slot5, slot6, -1 do
		if slot7:getFinishTaskById(slot12) or slot7:getTaskById(slot12) then
			slot8 = slot12

			break
		end
	end

	for slot12 = slot8, slot6, -1 do
		slot13 = pg.task_data_template[slot12]

		if slot13 then
			slot14 = slot13.story_id

			if slot14 and #slot14 > 0 and not slot0_1:IsPlayed(slot14) then
				slot0_1.playedList[slot14] = true
			end
		end
	end

	slot9 = getProxy(ActivityProxy):getActivityById(ActivityConst.JYHZ_ACTIVITY_ID)

	if slot9 and not slot9:isEnd() then
		slot10 = _.flatten(slot9:getConfig("config_data"))
		slot11 = nil

		for slot15 = #slot10, 1, -1 do
			slot16 = pg.task_data_template[slot10[slot15]].story_id

			if slot16 and #slot16 > 0 then
				slot17 = slot0_1:IsPlayed(slot16)

				if slot11 then
					if not slot17 then
						slot0_1.playedList[slot16] = true
					end
				elseif slot17 then
					slot11 = slot15
				end
			end
		end
	end
end

slot0_0._GetResList = function(slot0, slot1)
	local slot3, slot4_1, slot5_1, slot6_1
	slot3 = slot0:_GetStoryPaintingsByName(slot1)
	slot4_1 = {}

	_.each(slot3, function (slot0)
		table.insertto(slot4_1, ResPathSupport.GetPaintingListByPaintingName(slot0))
	end)

	slot5_1 = {}

	_.each(slot3, function (slot0)
		table.insertto(slot5_1, ResPathSupport.GetPaintingFaceListByPaintingName(slot0))
	end)

	slot6_1 = {}

	_.each(slot1.steps, function (slot0)
		table.insertto(slot6_1, slot0:GetResList())
	end)

	return ResPathSupport.MergeLuaArr({
		"ui/newstoryui",
		"ui/newstorydialogue" .. slot1:GetDialogueStyleName(),
		"ui/newstoryrecordui",
		"ui/story_atlas"
	}, slot4_1, slot5_1, slot6_1)
end
