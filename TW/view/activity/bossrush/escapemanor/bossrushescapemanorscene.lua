local slot1, slot0_0
slot0_0 = class("BossRushEscapeManorScene", import("view.activity.BossRush.BossRushBaseScene"))
slot1 = "anim_BRVZ_change"
slot0_0.DISPLAY = {
	STORY = "Story",
	BATTLE = "Battle"
}

slot0_0.getUIName = function(slot0)
	return "BossRushEscapeManorUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.top = slot0_1._tf:Find("Top")
	slot0_1.ptBtn = slot0_1.top:Find("right/pt")
	slot0_1.ptTip = slot0_1.ptBtn:Find("tip")
	slot0_1.rankBtn = slot0_1.top:Find("right/rank")

	setText(slot0_1.rankBtn:Find("Text"), i18n("escape_series_rank"))

	slot0_1.taskBtn = slot0_1.top:Find("right/task")

	setText(slot0_1.taskBtn:Find("Text"), i18n("escape_series_task"))

	slot0_1.taskTip = slot0_1.taskBtn:Find("tip")
	slot0_1.seriesNodes = {}

	eachChild(slot0_1._tf:Find("Battle/Nodes"), function (slot0, slot1)
		slot0_1.seriesNodes[slot0.name] = slot0
	end)

	slot0_1.nodes = {}

	eachChild(slot0_1._tf:Find("Story/Nodes"), function (slot0, slot1)
		slot0_1.nodes[slot0.name] = slot0
	end)

	slot0_1.switchToggle = slot0_1.top:Find("bottom/switch_toggle")
	slot0_1.ActionSequence = {}

	slot0_1:UpdateRatioScale()

	slot0_1.camEventId = pg.CameraFixMgr.GetInstance():bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateRatioScale()
	end)
	slot0_1.storyAward = slot0_1.top:Find("bottom/Award")
	slot0_1.progressText = slot0_1.storyAward:Find("desc")
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.SetPtActivity = function(slot0, slot1)
	slot0.ptActivity = slot1
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)
end

slot0_0.didEnter = function(slot0_1)
	local slot4, slot5
	onButton(slot0_1, slot0_1.top:Find("top/back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.top:Find("top/home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.top:Find("top/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("escape_manor_series_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1:emit(BossRushEscapeManorMediator.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ptBtn, function ()
		slot0_1:emit(BossRushEscapeManorMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0_1.ptActivity.id
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(BossRushEscapeManorMediator.GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.switchToggle:Find("Story"), function (slot0)
		if slot0 then
			if slot0_1.blockAnim then
				slot0_1.blockAnim = false
			end

			slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)
		end
	end, SFX_PANEL)

	slot5 = SFX_PANEL

	onToggle(slot0_1, slot0_1.switchToggle:Find("Battle"), function (slot0)
		if slot0 then
			if slot0_1.blockAnim then
				slot0_1.blockAnim = false
			end

			slot0_1:SetDisplayMode(slot0_0.DISPLAY.BATTLE)
		end
	end, slot5)

	slot0_1.storyNodesDict = {}
	slot4 = "config_client"

	for slot4, slot5 in ipairs(slot0_1.activity:getConfig(slot4).storys) do
		slot0_1.storyNodesDict[slot5] = BossRushStoryNode.New({
			id = slot5
		})
	end

	slot0_1.blockAnim = true

	triggerToggle(slot0_1.switchToggle:Find(slot0_1.contextData.displayMode or slot0_0.DISPLAY.BATTLE), true)
end

slot0_0.getBGM = function(slot0)
	local slot1, slot2, slot3
	if slot0.contextData.displayMode ~= slot0_0.DISPLAY.STORY then
		return slot0_0.super.getBGM(slot0)
	else
		slot1 = slot0.activity:getConfig("config_client").storybgm
		slot2 = pg.TimeMgr.GetInstance():GetServerHour()
		slot3 = slot1[#slot1][2]

		for slot7, slot8 in ipairs(slot1) do
			if slot2 < slot8[1] then
				break
			else
				slot3 = slot8[2]
			end
		end

		return slot3
	end
end

slot0_0.getBG = function(slot0)
	if slot0.contextData.displayMode ~= slot0_0.DISPLAY.STORY then
		return "bg1"
	else
		return "bg2"
	end
end

slot0_0.SetDisplayMode = function(slot0, slot1)
	slot0.contextData.displayMode = slot1

	slot0:UpdateView()
end

slot0_0.UpdateRatioScale = function(slot0, slot1)
	local slot2, slot8, slot9
	slot2 = nil

	for slot6, slot7 in ipairs({
		"Mask",
		"Battle",
		"Story"
	}) do
		slot8 = slot0._tf:Find(slot7)
		slot9 = slot8.rect.height
		slot2 = slot2 or slot9 > 1440 and slot9 / 1440 or 1

		setLocalScale(slot8, {
			x = slot2,
			y = slot2
		})
	end
end

slot0_0.UpdateView = function(slot0_1)
	local slot1, slot2_1, slot3_1
	slot1 = slot0_1.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	setActive(slot0_1._tf:Find("Battle"), slot1)
	setActive(slot0_1._tf:Find("Story"), not slot1)
	setActive(slot0_1.storyAward, not slot1)

	if slot1 then
		slot0_1:UpdateBattle()
	else
		slot0_1:UpdateStory()
	end

	slot0_1:UpdateStoryTask()

	slot2_1 = slot0_1:getBG()

	eachChild(slot0_1._tf:Find("Mask"), function (slot0, slot1)
		setActive(slot0, slot0.name == slot2_1 or slot0.name == "FX")
	end)
	slot0_1:PlayBGM()
	setText(slot0_1.ptBtn:Find("Text"), i18n("escape_series_pt", slot0_1.ptActivity.data1))
	setActive(slot0_1.ptTip, Activity.IsActivityReady(slot0_1.ptActivity))

	slot3_1 = slot0_1.contextData.displayMode

	slot0_1:addbubbleMsgBoxList({
		function (slot0)
			local slot1
			slot1 = nil

			if slot3_1 == slot0_0.DISPLAY.BATTLE then
				slot1 = slot0_1.activity:getConfig("config_client").openActivityStory
			elseif slot3_1 == slot0_0.DISPLAY.STORY then
				slot1 = slot0_1.activity:getConfig("config_client").openStory
			end

			slot0_1:PlayStory(slot1, slot0)
		end,
		function (slot0)
			if underscore.all(underscore.values(slot0_1.storyNodesDict), function (slot0)
				return slot0:IsReaded()
			end) and slot0_1.storyTask and slot0_1.storyTask:getTaskStatus() == 2 then
				slot0_1:PlayStory(slot0_1.activity:getConfig("config_client").endStory, slot0)
			else
				slot0()
			end
		end
	})
end

slot0_0.UpdateBattle = function(slot0_1)
	local slot1, slot8, slot11, slot12, slot13, slot14, slot15, slot16
	slot1 = slot0_1.activity

	for slot6, slot7 in ipairs(slot1:GetActiveSeriesIds()) do
		local slot9_1, slot10_1
		slot8 = slot0_1.seriesNodes[tostring(slot7)]
		slot9_1 = BossRushSeriesData.New({
			id = slot7,
			actId = slot1.id
		})
		slot10_1 = slot9_1:IsUnlock(slot1)

		setActive(slot8, slot10_1)

		slot11 = slot9_1:GetType()

		setActive(slot8:Find("blue"), slot11 == BossRushSeriesData.TYPE.NORMAL)
		setActive(slot8:Find("red"), slot11 ~= BossRushSeriesData.TYPE.NORMAL)

		slot12 = nil
		slot12 = (slot11 ~= BossRushSeriesData.TYPE.NORMAL or slot8:Find("blue")) and slot8:Find("red")

		setText(slot12:Find("Text"), slot9_1:GetName())

		slot14 = slot12:Find("diff/Text")

		setText(slot14, switch(slot7, {
			[6001] = function ()
				return i18n("zengke_series_easy")
			end,
			[6002] = function ()
				return i18n("zengke_series_normal")
			end,
			[6003] = function ()
				return i18n("zengke_series_hard")
			end,
			[6004] = function ()
				return i18n("zengke_series_sp")
			end,
			[6005] = function ()
				return i18n("zengke_series_ex")
			end
		}))

		slot13 = slot11 == BossRushSeriesData.TYPE.SP

		setActive(slot8:Find("times"), slot13)

		slot14 = true

		if slot13 then
			slot15 = slot1:GetUsedBonus()[slot6]
			slot15 = slot15 or 0
			slot16 = slot9_1:GetMaxBonusCount()

			setText(slot8:Find("times/Text"), i18n("series_enemy_SP_count") .. setColorStr(math.max(0, slot16 - slot15) .. "/" .. slot16, slot16 - slot15 > 0 and "#6EE868" or "#7f7f7f"))
		end

		onButton(slot0_1, slot8, function ()
			if not slot10_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_unlock", BossRushSeriesData.New({
					id = slot9_1:GetPreSeriesId()
				}):GetName()))

				return
			end

			slot0_1:emit(BossRushEscapeManorMediator.ON_FLEET_SELECT, slot9_1)
		end, SFX_PANEL)
	end
end

slot0_0.UpdateStory = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot7, slot9
	slot1 = pg.NewStoryMgr.GetInstance()
	slot2 = 0
	slot3 = 0

	for slot7, slot8_1 in pairs(slot0_1.storyNodesDict) do
		local slot10_1, slot11_1
		print("find node id " .. tostring(slot8_1.id))

		slot9 = slot0_1.nodes[tostring(slot8_1.id)]
		slot10_1 = slot8_1:IsActive(slot0_1.activity, slot0_1.ptActivity)

		setActive(slot9, slot10_1)
		setText(slot9:Find("main/char/bg/Text"), slot8_1:GetName())

		slot11_1 = slot8_1:IsReaded()
		slot2 = slot2 + (slot11_1 and 1 or 0)
		slot3 = slot3 + 1

		setActive(slot9:Find("main/char"), not slot11_1)
		setActive(slot9:Find("main/talk"), slot11_1)
		onButton(slot0_1, slot9, function ()
			if not slot10_1 or slot11_1 then
				return
			end

			slot0_1:PlayStory(slot8_1:GetStory(), function ()
				slot0_1:UpdateView()
			end)
		end)
	end

	setText(slot0_1.progressText, i18n("escape_story_reward_count"))
	setText(findTF(slot0_1.progressText, "progress"), setColorStr(slot2, "#f34f66") .. "/" .. slot3)

	if slot0_1.storyTask then
		local slot5_1
		slot5_1 = Drop.Create(slot0_1.storyTask:getConfig("award_display")[1])
		slot6 = slot0_1.storyAward:Find("award_bg")

		updateDrop(slot6:Find("IconTpl"), slot5_1)
		onButton(slot0_1, slot6, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot5_1)
		end, SFX_PANEL)

		slot7 = slot0_1.storyTask:getTaskStatus()

		setActive(slot6:Find("get"), slot7 == 1)
		setActive(slot6:Find("got"), slot7 == 2)
	end
end

slot0_0.PlayStory = function(slot0_1, slot1_1, slot2)
	local slot3_1, slot4_1
	if not slot1_1 then
		return existCall(slot2)
	end

	slot3_1 = pg.NewStoryMgr.GetInstance()
	slot4_1 = slot3_1:IsPlayed(slot1_1)

	seriesAsync({
		function (slot0)
			local slot1
			if slot4_1 then
				return slot0()
			end

			slot1 = tonumber(slot1_1)

			if slot1 and slot1 > 0 then
				slot0_1:emit(BossRushEscapeManorMediator.ON_PERFORM_COMBAT, slot1)
			else
				slot3_1:Play(slot1_1, slot0)
			end
		end
	}, slot2)
end

slot0_0.UpdateStoryTask = function(slot0_1)
	local slot1, slot4, slot5
	slot1 = slot0_1.activity:getConfig("config_client").tasks[1]
	slot0_1.storyTask = getProxy(TaskProxy):getTaskVO(slot1) or Task.New({
		submit_time = 1,
		id = slot1
	})

	setActive(slot0_1.switchToggle:Find("Story/new"), slot0_1.storyTask and slot0_1.storyTask:getTaskStatus() ~= 2)
	setActive(slot0_1.taskTip, Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.ESCAPE_BOSS_RUSH_TASK_ACT_ID)))

	if slot0_1.storyTask then
		local slot3_1
		slot3_1 = Drop.Create(slot0_1.storyTask:getConfig("award_display")[1])
		slot4 = slot0_1.storyAward:Find("award_bg")

		updateDrop(slot4:Find("IconTpl"), slot3_1)
		onButton(slot0_1, slot4:Find("IconTpl"), function ()
			slot0_1:emit(BaseUI.ON_DROP, slot3_1)
		end, SFX_PANEL)

		slot5 = slot0_1.storyTask:getTaskStatus()

		setActive(slot4:Find("get"), slot5 == 1)
		setActive(slot4:Find("got"), slot5 == 2)
	end

	slot4 = slot0_1.storyAward:Find("award_bg")

	updateDrop(slot4:Find("IconTpl"), Drop.Create(slot0_1.storyTask:getConfig("award_display")[1]))
	onButton(slot0_1, slot4, function ()
	end, SFX_PANEL)

	slot5 = slot0_1.storyTask:getTaskStatus()

	setActive(slot4:Find("get"), slot5 == 1)
	setActive(slot4:Find("got"), slot5 == 2)

	if slot5 == 1 then
		slot0_1:emit(BossRushEscapeManorMediator.ON_TASK_SUBMIT, slot0_1.storyTask)
	end
end

slot0_0.addbubbleMsgBoxList = function(slot0, slot1)
	table.insertto(slot0.ActionSequence, slot1)

	if not (#slot0.ActionSequence == 0) then
		return
	end

	slot0:resumeBubble()
end

slot0_0.addbubbleMsgBox = function(slot0, slot1)
	table.insert(slot0.ActionSequence, slot1)

	if not (#slot0.ActionSequence == 0) then
		return
	end

	slot0:resumeBubble()
end

slot0_0.resumeBubble = function(slot0_1)
	local slot1_1
	if #slot0_1.ActionSequence == 0 then
		return
	end

	slot1_1 = nil

	slot1_1 = function()
		local slot0
		slot0 = slot0_1.ActionSequence[1]

		if slot0 then
			slot0(function ()
				table.remove(slot0_1.ActionSequence, 1)
				slot1_1()
			end)
		end
	end

	slot1_1()
end

slot0_0.CleanBubbleMsgbox = function(slot0)
	table.clean(slot0.ActionSequence)
end

slot0_0.willExit = function(slot0)
	if slot0.camEventId then
		pg.CameraFixMgr.GetInstance():disconnect(slot0.camEventId)

		slot0.camEventId = nil
	end
end

return slot0_0
