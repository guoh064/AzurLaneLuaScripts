local slot0_0
slot0_0 = class("BossRushVerZenkerScene", import("view.activity.BossRush.BossRushBaseScene"))
slot0_0.DISPLAY = {
	STORY = "Story",
	BATTLE = "Battle"
}

slot0_0.getUIName = function(slot0)
	return "BossRushVerZenkerUI"
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.top = slot1:Find("Top")
	slot1 = slot0_1.top
	slot0_1.ptBtn = slot1:Find("right/pt")
	slot2 = slot0_1.ptBtn

	setText(slot2:Find("Text"), i18n("zengke_series_pt"))

	slot2 = slot0_1.ptBtn

	setText(slot2:Find("Text/en"), i18n("zengke_series_pt_small"))

	slot1 = slot0_1.ptBtn
	slot0_1.ptText = slot1:Find("value/Text")
	slot1 = slot0_1.ptBtn
	slot0_1.ptTip = slot1:Find("tip")
	slot1 = slot0_1.top
	slot0_1.rankBtn = slot1:Find("right/rank")
	slot2 = slot0_1.rankBtn

	setText(slot2:Find("Text"), i18n("zengke_series_rank"))

	slot2 = slot0_1.rankBtn

	setText(slot2:Find("Text/en"), i18n("zengke_series_rank_small"))

	slot1 = slot0_1.top
	slot0_1.taskBtn = slot1:Find("right/task")
	slot2 = slot0_1.taskBtn

	setText(slot2:Find("Text"), i18n("zengke_series_task"))

	slot2 = slot0_1.taskBtn

	setText(slot2:Find("Text/en"), i18n("zengke_series_task_small"))

	slot1 = slot0_1.taskBtn
	slot0_1.taskTip = slot1:Find("tip")
	slot0_1.seriesNodes = {}
	slot2 = slot0_1._tf

	eachChild(slot2:Find("Battle/Nodes"), function (slot0, slot1)
		slot0_1.seriesNodes[slot0.name] = slot0
	end)

	slot0_1.nodes = {}
	slot2 = slot0_1._tf

	eachChild(slot2:Find("Story/Nodes"), function (slot0, slot1)
		slot0_1.nodes[slot0.name] = slot0
	end)

	slot1 = slot0_1.top
	slot0_1.storyAward = slot1:Find("bottom/Award")
	slot1 = slot0_1.storyAward
	slot0_1.progressText = slot1:Find("desc")
	slot1 = slot0_1.top
	slot0_1.switchToggle = slot1:Find("bottom/switch_toggle")
	slot0_1.ActionSequence = {}

	slot0_1:UpdateRatioScale()

	slot1 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot1:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateRatioScale()
	end)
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
			helps = i18n("zengke_series_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1:emit(BossRushVerZenkerMediator.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ptBtn, function ()
		slot0_1:emit(BossRushVerZenkerMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0_1.ptActivity.id
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(BossRushVerZenkerMediator.GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.switchToggle:Find("Story"), function (slot0)
		if slot0 then
			if slot0_1.blockAnim then
				slot0_1.blockAnim = false
			else
				quickPlayAnimation(slot0_1._tf, "anim_BRVZ_change")
			end

			slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)
		end
	end, SFX_PANEL)

	slot5 = SFX_PANEL

	onToggle(slot0_1, slot0_1.switchToggle:Find("Battle"), function (slot0)
		if slot0 then
			if slot0_1.blockAnim then
				slot0_1.blockAnim = false
			else
				quickPlayAnimation(slot0_1._tf, "anim_BRVZ_change")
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
	local slot1, slot2, slot3
	if slot0.contextData.displayMode ~= slot0_0.DISPLAY.STORY then
		slot1 = slot0.activity:getConfig("config_client").levelbg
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
	else
		slot2 = nil
		slot3 = pg.NewStoryMgr.GetInstance()

		for slot7, slot8 in ipairs(slot0.activity:getConfig("config_client").storybg) do
			if slot8[1] == "default" or slot3:IsPlayed(slot8[1]) then
				slot2 = slot8[2]
			else
				break
			end
		end

		return slot2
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
	setText(slot0_1.ptText, slot0_1.ptActivity.data1)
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
	local slot1, slot7, slot10, slot11, slot12, slot14, slot15
	slot1 = slot0_1.activity

	for slot5, slot6 in ipairs(slot1:GetActiveSeriesIds()) do
		local slot8_1, slot9_1, slot13_1
		slot7 = slot0_1.seriesNodes[tostring(slot6)]
		slot8_1 = BossRushSeriesData.New({
			id = slot6,
			actId = slot1.id
		})
		slot9_1 = slot8_1:IsUnlock(slot1)

		setActive(slot7, slot9_1)

		slot10 = slot8_1:GetType()

		setActive(slot7:Find("blue"), slot10 == BossRushSeriesData.TYPE.NORMAL)
		setActive(slot7:Find("red"), slot10 ~= BossRushSeriesData.TYPE.NORMAL)

		slot11 = nil
		slot11 = (slot10 ~= BossRushSeriesData.TYPE.NORMAL or slot7:Find("blue")) and slot7:Find("red")

		setText(slot11:Find("Text"), slot8_1:GetName())

		slot13_1 = slot11:Find("diff/Text")

		setText(slot13_1, switch(slot6, {
			[3001] = function ()
				return i18n("zengke_series_easy")
			end,
			[3002] = function ()
				return i18n("zengke_series_normal")
			end,
			[3003] = function ()
				return i18n("zengke_series_hard")
			end,
			[3004] = function ()
				return i18n("zengke_series_sp")
			end,
			[3005] = function ()
				return i18n("zengke_series_ex")
			end
		}))

		slot12 = slot10 == BossRushSeriesData.TYPE.SP

		setActive(slot7:Find("times"), slot12)

		slot13_1 = true

		if slot12 then
			slot14 = slot1:GetUsedBonus()[slot5]
			slot14 = slot14 or 0
			slot15 = slot8_1:GetMaxBonusCount()
			slot13_1 = slot15 - slot14 > 0

			setText(slot7:Find("times/Text"), i18n("series_enemy_SP_count") .. setColorStr(math.max(0, slot15 - slot14) .. "/" .. slot15, slot13_1 and "#6EE868" or "#7f7f7f"))
		end

		onButton(slot0_1, slot7, function ()
			if not slot9_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_unlock", BossRushSeriesData.New({
					id = slot8_1:GetPreSeriesId()
				}):GetName()))

				return
			end

			if not slot13_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_SP_error"))

				return
			end

			slot0_1:emit(BossRushVerZenkerMediator.ON_FLEET_SELECT, slot8_1)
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

	setText(slot0_1.progressText, i18n("zengke_story_reward_count") .. slot2 .. "/" .. slot3)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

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
				slot0_1:emit(BossRushVerZenkerMediator.ON_PERFORM_COMBAT, slot1)
			else
				slot3_1:Play(slot1_1, slot0)
			end
		end
	}, slot2)
end

slot0_0.UpdateStoryTask = function(slot0_1)
	local slot1, slot4, slot5, slot3_1
	slot1 = slot0_1.activity:getConfig("config_client").tasks[1]
	slot0_1.storyTask = getProxy(TaskProxy):getTaskVO(slot1) or Task.New({
		submit_time = 1,
		id = slot1
	})

	setActive(slot0_1.switchToggle:Find("Story/new"), slot0_1.storyTask and slot0_1.storyTask:getTaskStatus() ~= 2)
	setActive(slot0_1.taskTip, Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.ZENGKEHAIJUNSHANGJIANG_TASK_ACT_ID)))

	slot3_1 = Drop.Create(slot0_1.storyTask:getConfig("award_display")[1])
	slot4 = slot0_1.storyAward:Find("award_bg")

	updateDrop(slot4:Find("IconTpl"), slot3_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot3_1)
	end, SFX_PANEL)

	slot5 = slot0_1.storyTask:getTaskStatus()

	setActive(slot4:Find("get"), slot5 == 1)
	setActive(slot4:Find("got"), slot5 == 2)

	if slot5 == 1 then
		slot0_1:emit(BossRushVerZenkerMediator.ON_TASK_SUBMIT, slot0_1.storyTask)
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
