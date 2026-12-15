local slot0_0
slot0_0 = class("BossRushVeritasAcademyScene", import("view.activity.BossRush.BossRushBaseScene"))
slot0_0.DISPLAY = {
	STORY = "Story",
	BATTLE = "Battle"
}
slot0_0.STORY_ICON2_NODE_IDS = {
	[204.0] = true,
	[202.0] = true,
	[203.0] = true
}

slot0_0.getUIName = function(slot0)
	return "BossRushVeritasAcademyUI"
end

slot0_0.GetAtalsName = function(slot0)
	return "ui/" .. slot0:getUIName() .. "_atlas"
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.SetPtActivity = function(slot0, slot1)
	slot0.ptActivity = slot1
	slot0.ptData = ActivityPtData.New(slot0.ptActivity)
end

slot0_0.init = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.top = slot1:Find("Top")
	slot1 = slot0_1.top
	slot0_1.ptBtn = slot1:Find("right/pt")
	slot1 = slot0_1.ptBtn
	slot0_1.ptTip = slot1:Find("tip")
	slot1 = slot0_1.top
	slot0_1.rankBtn = slot1:Find("right/rank")
	slot1 = slot0_1.top
	slot0_1.taskBtn = slot1:Find("right/task")
	slot1 = slot0_1.taskBtn
	slot0_1.taskTip = slot1:Find("tip")
	slot1 = slot0_1.top
	slot0_1.rightPanel = slot1:Find("right")
	slot1 = slot0_1.top
	slot0_1.storyAward = slot1:Find("bottom/Award")
	slot1 = slot0_1.storyAward
	slot0_1.progressText = slot1:Find("desc")
	slot0_1.seriesNodes = {}
	slot2 = slot0_1._tf

	eachChild(slot2:Find("Battle/Nodes"), function (slot0, slot1)
		slot0_1.seriesNodes[slot0.name] = slot0
	end)

	slot0_1.nodes = {}
	slot1 = slot0_1._tf
	slot1 = slot1:Find("Story/View")
	slot0_1.storyScrollRect = slot1:GetComponent(typeof(ScrollRect))
	slot2 = slot0_1._tf

	eachChild(slot2:Find("Story/View/Nodes"), function (slot0, slot1)
		setActive(slot0, false)
		eachChild(slot0, function (slot0, slot1)
			slot0_1.nodes[slot0.name] = slot0
		end)
	end)

	slot1 = slot0_1.top
	slot0_1.switchToggle = slot1:Find("bottom/switch_toggle")
	slot0_1.ActionSequence = {}

	slot0_1:UpdateRatioScale()

	slot1 = pg.CameraFixMgr.GetInstance()
	slot0_1.camEventId = slot1:bind(pg.CameraFixMgr.ASPECT_RATIO_UPDATE, function (slot0, slot1)
		slot0_1:UpdateRatioScale()
	end)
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
			helps = i18n("zhenli_series_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1:emit(BossRushVeritasAcademyMediator.ON_PT_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ptBtn, function ()
		slot0_1:emit(BossRushVeritasAcademyMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0_1.ptActivity.id
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(BossRushVeritasAcademyMediator.GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.switchToggle:Find("Story"), function (slot0)
		if slot0 then
			slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)
		end
	end, SFX_PANEL)

	slot5 = SFX_PANEL

	onToggle(slot0_1, slot0_1.switchToggle:Find("Battle"), function (slot0)
		if slot0 then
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

	triggerToggle(slot0_1.switchToggle:Find(slot0_1.contextData.displayMode or slot0_0.DISPLAY.BATTLE), true)
end

slot0_0.getBGM = function(slot0)
	return slot0.contextData.displayMode == slot0_0.DISPLAY.STORY and "story-richang-afterschool" or "story-enzecheng-theme"
end

slot0_0.getBG = function(slot0)
	return slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE and "bg1" or "bg2"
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
	setActive(slot0_1.rightPanel, slot1)

	if slot1 then
		slot0_1:UpdateBattle()
	else
		slot0_1:UpdateStory()
	end

	slot0_1:UpdateStoryTask()
	slot0_1:CheckStoryTask()

	slot2_1 = slot0_1:getBG()

	eachChild(slot0_1._tf:Find("Mask"), function (slot0, slot1)
		setActive(slot0, slot0.name == slot2_1)
	end)
	slot0_1:PlayBGM()
	setText(slot0_1.ptBtn:Find("value/Text"), slot0_1.ptActivity.data1)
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
	local slot1, slot8, slot11, slot15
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

		slot11 = slot8:Find("main")

		setText(slot11:Find("Text"), slot9_1:GetName())

		if slot9_1:GetType() == BossRushSeriesData.TYPE.SP and not IsNil(slot11:Find("times")) then
			slot15 = slot9_1:GetMaxBonusCount()

			setText(slot11:Find("times/Text"), i18n("series_enemy_SP_count") .. math.max(0, slot15 - (slot1:GetUsedBonus()[slot6] or 0)) .. "/" .. slot15)
		end

		onButton(slot0_1, slot8, function ()
			if not slot10_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_unlock", BossRushSeriesData.New({
					id = slot9_1:GetPreSeriesId()
				}):GetName()))

				return
			end

			slot0_1:emit(BossRushVeritasAcademyMediator.ON_FLEET_SELECT, slot9_1)
		end, SFX_PANEL)
	end
end

slot0_0.UpdateStoryIcon = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6
	slot3 = slot2:Find("main/icon")
	slot4 = slot3:Find("story")
	slot5 = slot3:Find("battle")

	if slot0_0.STORY_ICON2_NODE_IDS[slot1.id] then
		setActive(slot4, true)
		setActive(slot5, false)
		GetImageSpriteFromAtlasAsync(slot0:GetAtalsName(), "icon_story_2", slot4)

		return
	end

	slot6 = slot1:GetType()

	setActive(slot4, slot6 == BossRushStoryNode.NODE_TYPE.NORMAL)
	setActive(slot5, slot6 == BossRushStoryNode.NODE_TYPE.BATTLE)
end

slot0_0.UpdateStory = function(slot0_1)
	local slot1, slot2, slot3, slot9
	slot1 = pg.NewStoryMgr.GetInstance()
	slot2 = 0
	slot3 = 0

	for slot7, slot8_1 in pairs(slot0_1.storyNodesDict) do
		local slot10_1, slot11_1, slot12_1
		slot9 = slot0_1.nodes[tostring(slot8_1.id)]
		slot10_1 = slot8_1:IsActive(slot0_1.activity, slot0_1.ptActivity)

		setActive(slot9, slot10_1)

		if slot10_1 then
			setActive(slot9.parent, true)
		end

		setText(slot9:Find("main/Text"), slot8_1:GetName())

		slot11_1 = slot8_1:IsReaded()
		slot12_1 = slot8_1:IsLockBranchType(slot0_1.activity, slot0_1.ptActivity)
		slot2 = slot2 + (slot11_1 and 1 or 0)
		slot3 = slot3 + 1

		setActive(slot9:Find("main/bg/normal"), not slot11_1 and not slot12_1)
		setActive(slot9:Find("main/bg/finished"), slot11_1)
		setActive(slot9:Find("main/bg/lock"), slot12_1)
		setActive(slot9:Find("main/icon"), not slot12_1)
		slot0_1:UpdateStoryIcon(slot8_1, slot9)
		eachChild(slot9:Find("line"), function (slot0, slot1)
			eachChild(slot0, function (slot0, slot1)
				setImageColor(slot0, Color.NewHex(slot11_1 and "#0056b9" or "#45556f"))
				setImageAlpha(slot0, slot12_1 and 0.5 or 1)
			end)
		end)
		onButton(slot0_1, slot9, function ()
			if not slot10_1 then
				return
			end

			slot0_1:PlayStory(slot8_1:GetStory(), function ()
				slot0_1:UpdateView()
			end, slot8_1, true)
		end)
	end

	setText(slot0_1.progressText, i18n("guaitan_story_reward_count"))
	setText(findTF(slot0_1.progressText, "progress"), setColorStr(slot2, "#ffffff") .. "/" .. slot3)
	slot0_1:UpdateStoryTask()
	scrollTo(slot0_1.storyScrollRect, 1, 0)
end

slot0_0.PlayStory = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot5_1
	if not slot1_1 then
		return existCall(slot2)
	end

	slot5_1 = pg.NewStoryMgr.GetInstance()

	seriesAsync({
		function (slot0_2)
			local slot1, slot2
			slot1 = tonumber(slot1_1)

			if slot1 and slot1 > 0 then
				slot0_1:emit(BossRushVeritasAcademyMediator.ON_PERFORM_COMBAT, slot1)
			else
				slot2 = slot5_1

				slot2:Play(slot1_1, function (slot0, slot1)
					if slot3_1 and slot1 then
						BossRushStoryNode.SetLocalBranchFlag(slot0_1.activity.id, slot3_1.id, slot1)
					end

					slot0_2()
				end, slot4_1)
			end
		end
	}, slot2)
end

slot0_0.UpdateStoryTask = function(slot0)
	local slot1, slot4, slot5
	slot1 = slot0.activity:getConfig("config_client").tasks[1]
	slot0.storyTask = getProxy(TaskProxy):getTaskVO(slot1) or Task.New({
		submit_time = 1,
		id = slot1
	})

	setActive(slot0.switchToggle:Find("Story/tip"), slot0.storyTask and slot0.storyTask:getTaskStatus() ~= 2)
	setActive(slot0.taskTip, Activity.IsActivityReady(getProxy(ActivityProxy):getActivityById(ActivityConst.VERITASACADEMY_BOSS_RUSH_TASK_ACT_ID)))

	slot4 = slot0.storyAward:Find("award_bg")

	updateDrop(slot4:Find("IconTpl"), Drop.Create(slot0.storyTask:getConfig("award_display")[1]))

	slot5 = slot0.storyTask:getTaskStatus()

	setActive(slot4:Find("get"), slot5 == 1)
	setActive(slot4:Find("got"), slot5 == 2)
end

slot0_0.CheckStoryTask = function(slot0)
	if slot0.storyTask:getTaskStatus() == 1 then
		slot0:emit(BossRushVeritasAcademyMediator.ON_TASK_SUBMIT, slot0.storyTask)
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
