local slot0_0
slot0_0 = class("BossRushAlvitScene", import("view.activity.BossRush.BossRushBaseScene"))
slot0_0.DISPLAY = {
	STORY = 2,
	BATTLE = 1
}

slot0_0.getUIName = function(slot0)
	return "BossRushAlvitUI"
end

slot0_0.init = function(slot0)
	local slot1, slot6
	slot0.top = slot0._tf:Find("Top")
	slot0.ptBtn = slot0.top:Find("right/pt")
	slot0.ptText = slot0.ptBtn:Find("value/Text")
	slot0.ptTip = slot0.ptBtn:Find("tip")
	slot0.rankBtn = slot0.top:Find("right/rank")
	slot0.taskBtn = slot0.top:Find("right/task")
	slot0.taskTip = slot0.taskBtn:Find("tip")
	slot0.seriesNodes = {}
	slot1 = slot0._tf:Find("Battle/Nodes")

	for slot5 = 1, slot1.childCount do
		slot6 = slot1:GetChild(slot5 - 1)

		if isActive(slot6) then
			table.insert(slot0.seriesNodes, slot6)
		end
	end

	slot0.nodes = {}
	slot5 = "Story/Nodes"

	for slot5 = 1, slot0._tf:Find(slot5).childCount do
		slot6 = slot0._tf:Find("Story/Nodes"):GetChild(slot5 - 1)
		slot0.nodes[slot6.name] = slot6
	end

	slot0.progressText = slot0._tf:Find("Story/Desc/Text")
	slot0.storyAward = slot0._tf:Find("Story/Award")
	slot0.ActionSequence = {}
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.SetPtActivity = function(slot0, slot1)
	slot0.ptActivity = slot1
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.top:Find("top/back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.top:Find("top/home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1:emit(BossRushAlvitMediator.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ptBtn, function ()
		slot0_1:emit(BossRushAlvitMediator.GO_SUBLAYER, Context.New({
			mediator = ChildishnessSchoolPtMediator,
			viewComponent = ChildishnessSchoolPtPage
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(BossRushAlvitMediator.GO_SUBLAYER, Context.New({
			mediator = ChildishnessSchoolTaskMediator,
			viewComponent = ChildishnessSchoolTaskPage
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Battle/Story"), function ()
		slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Story/Battle"), function ()
		slot0_1:SetDisplayMode(slot0_0.DISPLAY.BATTLE)
	end, SFX_PANEL)

	slot0_1.storyNodesDict = {}

	_.each(slot0_1.activity:getConfig("config_client").storys or {}, function (slot0)
		slot0_1.storyNodesDict[slot0] = BossRushStoryNode.New({
			id = slot0
		})
	end)
	slot0_1:UpdateStoryTask()

	slot0_1.contextData.displayMode = nil

	slot0_1:SetDisplayMode(slot0_1.contextData.displayMode or BossRushAlvitScene.DISPLAY.BATTLE)
end

slot0_0.getBGM = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = pg.voice_bgm[slot0.__cname]

	if not slot1 then
		return nil
	end

	slot2 = slot1.bgm
	slot3 = "story-richang-11"
	slot4 = slot0.contextData.displayMode

	if slot4 == slot0_0.DISPLAY.BATTLE then
		return slot2
	elseif slot4 == slot0_0.DISPLAY.STORY then
		return slot3
	end
end

slot0_0.SetDisplayMode = function(slot0, slot1)
	if slot1 == slot0.contextData.displayMode then
		return
	end

	slot0.contextData.displayMode = slot1

	slot0:PlayBGM()
	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0_1)
	local slot1, slot2_1
	slot1 = slot0_1.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	setActive(slot0_1._tf:Find("Battle"), slot1)
	setActive(slot0_1._tf:Find("Story"), not slot1)
	slot0_1:UpdateBattle()

	if not slot1 then
		slot0_1:UpdateStory()
	end

	slot0_1:UpdateTaskTip()

	slot2_1 = slot0_1.contextData.displayMode

	slot0_1:addbubbleMsgBoxList({
		function (slot0)
			local slot1
			slot1 = nil

			if slot2_1 == slot0_0.DISPLAY.BATTLE then
				slot1 = slot0_1.activity:getConfig("config_client").openActivityStory
			elseif slot2_1 == slot0_0.DISPLAY.STORY then
				slot1 = slot0_1.activity:getConfig("config_client").openStory
			end

			slot0_1:PlayStory(slot1, slot0)
		end,
		function (slot0_2)
			if underscore.all(underscore.values(slot0_1.storyNodesDict), function (slot0)
				return slot0:IsReaded()
			end) and slot0_1.storyTask and slot0_1.storyTask:getTaskStatus() == 2 then
				slot0_1:PlayStory(slot0_1.activity:getConfig("config_client").endStory, function (slot0)
					slot0_2()

					if slot0 then
						slot0_1:UpdateView()
					end
				end)

				return
			end

			slot0_2()
		end
	})
end

slot0_0.UpdateBattle = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.activity
	slot2_1 = slot1_1:GetActiveSeriesIds()

	table.Foreach(slot0_1.seriesNodes, function (slot0, slot1)
		local slot8, slot3_2, slot4_2, slot6_2, slot7_2
		slot3_2 = BossRushSeriesData.New({
			id = slot2_1[slot0],
			actId = slot1_1.id
		})
		slot4_2 = slot3_2:IsUnlock(slot1_1)

		setActive(slot1, slot4_2)

		slot6_2 = true

		if slot3_2:GetType() == BossRushSeriesData.TYPE.SP then
			slot7_2 = slot1_1:GetUsedBonus()[slot0]
			slot7_2 = slot7_2 or 0
			slot8 = slot3_2:GetMaxBonusCount()

			setText(slot1:Find("count/Text"), i18n("series_enemy_SP_count") .. math.max(0, slot8 - slot7_2) .. "/" .. slot8)

			slot6_2 = slot8 - slot7_2 > 0
		end

		slot7_2 = function()
			if not slot4_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_unlock", BossRushSeriesData.New({
					id = slot3_2:GetPreSeriesId()
				}):GetName()))

				return
			end

			if not slot6_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_SP_error"))

				return
			end

			slot0_1:emit(BossRushAlvitMediator.ON_FLEET_SELECT, slot3_2)
		end

		onButton(slot0_1, slot1:Find("icon"), function ()
			slot7_2()
		end, SFX_PANEL)
		onButton(slot0_1, slot1:Find("text"), function ()
			slot7_2()
		end, SFX_PANEL)
	end)
	setText(slot0_1.ptText, slot0_1.ptActivity.data1)
	slot0_1:UpdateTpTip()
	setActive(slot0_1._tf:Find("Battle/Story/new"), slot0_1.storyTask and slot0_1.storyTask:getTaskStatus() ~= 2)
end

slot0_0.UpdateTpTip = function(slot0)
	setActive(slot0.ptTip, Activity.IsActivityReady(slot0.ptActivity))
end

slot0_0.UpdateStory = function(slot0_1)
	local slot1, slot4, slot6, slot2_1, slot3_1
	slot1 = pg.NewStoryMgr.GetInstance()
	slot2_1 = 0
	slot3_1 = 0

	table.Foreach(slot0_1.storyNodesDict, function (slot0, slot1_2)
		local slot2, slot3, slot5, slot4_2, slot6_2
		slot2 = slot0_1.nodes[tostring(slot1_2.id)]
		slot3 = isActive(slot2)
		slot4_2 = slot1_2:IsActive(slot0_1.activity, slot0_1.ptActivity)

		if slot4_2 then
			if not slot3 then
				setActive(slot2, true)
			end

			setActive(slot2, true)

			if not slot3 then
				slot2:GetComponent(typeof(Animation)):Play("anim_kinder_bossrush_story_tip")
			end
		else
			setActive(slot2, false)
		end

		setText(slot2:Find("main/Text"), slot1_2:GetName())

		slot5 = slot1_2:GetType()

		if slot5 == BossRushStoryNode.NODE_TYPE.NORMAL then
			setActive(slot2:Find("tags/story"), true)
			setActive(slot2:Find("tags/battle"), false)
		elseif slot5 == BossRushStoryNode.NODE_TYPE.EVENT then
			-- Nothing
		elseif slot5 == BossRushStoryNode.NODE_TYPE.BATTLE then
			setActive(slot2:Find("tags/story"), false)
			setActive(slot2:Find("tags/battle"), true)
		end

		slot6_2 = slot1_2:IsReaded()
		slot2_1 = slot2_1 + (slot6_2 and 1 or 0)
		slot3_1 = slot3_1 + 1

		setActive(slot2:Find("main"), not slot6_2)
		setActive(slot2:Find("finish"), slot6_2)
		setActive(slot2:Find("finish_tag"), slot6_2)
		onButton(slot0_1, slot2, function ()
			if not slot4_2 or slot6_2 then
				return
			end

			slot0_1:PlayStory(slot1_2:GetStory(), function ()
				slot0_1:UpdateView()
			end)
		end)
	end)
	setText(slot0_1.progressText, slot2_1 .. "/" .. slot3_1)
	setActive(slot0_1.storyAward, tobool(slot0_1.storyTask))

	if slot0_1.storyTask then
		local slot5_1
		slot4 = slot0_1.storyTask:getConfig("award_display")
		slot5_1 = Drop.New({
			type = slot4[1][1],
			id = slot4[1][2],
			count = slot4[1][3]
		})

		updateDrop(slot0_1.storyAward:GetChild(0), slot5_1)

		slot6 = slot0_1.storyTask:getTaskStatus()

		setActive(slot0_1.storyAward:Find("get"), slot6 == 1)
		setActive(slot0_1.storyAward:Find("got"), slot6 == 2)

		if slot6 == 1 then
			slot0_1:emit(BossRushAlvitMediator.ON_TASK_SUBMIT, slot0_1.storyTask)
		end

		onButton(slot0_1, slot0_1.storyAward, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot5_1)
		end)
	end
end

slot0_0.PlayStory = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	if not slot1_1 then
		return existCall(slot2_1)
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
				slot0_1:emit(BossRushAlvitMediator.ON_PERFORM_COMBAT, slot1)
			else
				slot3_1:Play(slot1_1, slot0)
			end
		end,
		function (slot0, ...)
			existCall(slot2_1, ...)
		end
	})
end

slot0_0.UpdateStoryTask = function(slot0)
	local slot1
	slot1 = slot0.activity:getConfig("config_client").tasks[1]
	slot0.storyTask = getProxy(TaskProxy):getTaskVO(slot1) or Task.New({
		submit_time = 1,
		id = slot1
	})
end

slot0_0.UpdateTaskTip = function(slot0)
	setActive(slot0.taskTip, Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.ALVIT_TASK_ACT_ID)))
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

slot0_0.onBackPressed = function(slot0)
	slot0:emit(BossRushAlvitMediator.GO_SCENE, SCENE.KINDERGARTEN, {
		isBack = true
	})
end

slot0_0.CleanBubbleMsgbox = function(slot0)
	table.clean(slot0.ActionSequence)
end

return slot0_0
