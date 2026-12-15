local slot0_0, slot1_0
slot0_0 = class("WindFogCorridorSkinPageLayer", import("view.base.BaseUI"))
slot1_0 = nil
slot0_0.FinishCount = 6

slot0_0.getUIName = function(slot0)
	return "WindFogCorridorSkinPageUI"
end

slot0_0.init = function(slot0_1)
	slot1_0 = ActivityConst.WIND_FOG_SKIN_PAGE
	slot0_1.activity = getProxy(ActivityProxy):getActivityById(slot1_0)
	slot0_1.story = slot0_1.activity:getConfig("config_client").story
	slot0_1.storyStateDic = {}
	slot0_1.item = slot0_1._tf:Find("task/item")
	slot0_1.items = slot0_1._tf:Find("task/items")
	slot0_1.uilist = UIItemList.New(slot0_1.items, slot0_1.item)

	setActive(slot0_1.item, false)
	onButton(slot0_1, slot0_1._tf:Find("des/itemDes"), function ()
		local slot0
		slot0 = getProxy(ActivityProxy)

		slot0_1:emit(BaseUI.ON_DROP, {
			type = DROP_TYPE_VITEM,
			id = slot0_1.activity:getConfig("config_id"),
			count = slot0:getActivityById(slot1_0).data1
		})
	end)
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot1, slot2)
		end
	end)

	slot0_1.taskProxy = getProxy(TaskProxy)

	slot0_1:OnUpdateFlush()
	slot0_1:UpdateItemView(slot0_1.activity)
	slot0_1:ShowMask(false)

	slot0_1.isPlaying = false

	slot0_1:InitStoryState()
	slot0_1:UpdateStoryView()
	slot0_1:DisplayBigTask()
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdataTaskData()
	slot0.uilist:align(#slot0.taskGroup)
end

slot0_0.UpdataTaskData = function(slot0)
	local slot1, slot2, slot3, slot8, slot9, slot10
	slot0.taskGroup = {}
	slot1 = slot0.activity:getConfig("config_client")
	slot2 = #slot1.group_1
	slot0.allCompleteCount = 0

	for slot6, slot7 in ipairs(slot1.group_1) do
		slot8 = slot0.taskProxy:getTaskById(slot7)
		slot8 = slot8 or slot0.taskProxy:getFinishTaskById(slot7)
		slot9 = slot8:getTaskStatus()

		if slot9 == 0 or slot9 == 1 or slot6 == slot2 then
			table.insert(slot0.taskGroup, slot7)

			slot10 = nil
			slot0.allCompleteCount = slot0.allCompleteCount + (slot6 == slot2 and slot9 == 2 and slot6 or slot6 - 1)

			break
		end
	end

	slot3 = #slot1.group_2

	for slot7, slot8 in ipairs(slot1.group_2) do
		slot9 = slot0.taskProxy:getTaskById(slot8)
		slot9 = slot9 or slot0.taskProxy:getFinishTaskById(slot8)
		slot10 = slot9:getTaskStatus()

		if slot10 == 0 or slot10 == 1 or slot7 == slot3 then
			table.insert(slot0.taskGroup, slot8)

			slot11 = nil
			slot0.allCompleteCount = slot0.allCompleteCount + (slot7 == slot3 and slot10 == 2 and slot7 or slot7 - 1)

			break
		end
	end
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot8, slot9, slot10, slot11, slot13, slot14, slot15, slot16, slot6_1, slot7_1
	slot4 = slot2:Find("item")
	slot5 = slot0_1.taskGroup[slot1 + 1]
	slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
	slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)

	assert(slot6_1, "without this task by id: " .. slot5)

	slot7_1 = Drop.Create(slot6_1:getConfig("award_display")[1])

	updateDrop(slot4, slot7_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)

	slot8 = slot6_1:getProgress()
	slot9 = slot6_1:getConfig("target_num")

	if slot0_0.FinishCount <= slot0_1.allCompleteCount then
		slot8 = slot9
	end

	slot10, slot11 = slot0_1:GetProgressColor()

	setActive(slot2:Find("progressText"), false)
	setText(slot2:Find("description"), slot6_1:getConfig("desc") .. " (" .. (slot10 and setColorStr(slot8, slot10) or slot8) .. (slot11 and setColorStr("/" .. slot9, slot11) or "/" .. slot9) .. ")")
	setSlider(slot2:Find("progress"), 0, slot9, slot8)

	slot13 = slot2:Find("go_btn")
	slot14 = slot2:Find("get_btn")
	slot15 = slot2:Find("got_btn")
	slot16 = slot6_1:getTaskStatus()

	if slot0_0.FinishCount <= slot0_1.allCompleteCount then
		slot16 = 2
	end

	setActive(slot13, slot16 == 0)
	setActive(slot14, slot16 == 1)
	setActive(slot15, slot16 == 2)
	onButton(slot0_1, slot13, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot14, function ()
		local slot0, slot3, slot6, slot7_2
		slot0 = {}
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot6_1:getConfig("award_display"))

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(GhostSkinMediator.ON_TASK_SUBMIT, slot6_1)
		end)
	end, SFX_PANEL)
	setActive(slot2:Find("reddot"), slot0_1.allCompleteCount < slot0_0.FinishCount and slot16 == 1)
end

slot0_0.DisplayBigTask = function(slot0_1)
	local slot1, slot2, slot3, slot4_1
	slot1 = slot0_1.activity:getConfig("config_client").group_3[1]
	slot2 = slot0_1.taskProxy:getTaskById(slot1)
	slot2 = slot2 or slot0_1.taskProxy:getFinishTaskById(slot1)

	assert(slot2, "without this task by id: " .. slot1)

	slot3 = slot0_1._tf:Find("task/taskAll/allTaskItem")
	slot4_1 = Drop.Create(slot2:getConfig("award_display")[1])

	updateDrop(slot3, slot4_1)
	onButton(slot0_1, slot3, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
	setText(slot0_1._tf:Find("task/taskAll/Text"), i18n("windfog_skin_stroy_finish"))
	setActive(slot0_1._tf:Find("task/taskAll/taskallReward"), slot2:getTaskStatus() == 2)
end

slot0_0.GetProgressColor = function(slot0)
	return nil
end

slot0_0.InitStoryState = function(slot0)
	local slot7
	for slot4, slot5 in ipairs(slot0.story) do
		if checkExist(slot0.story, {
			slot4
		}, {
			1
		}) then
			slot6 = false
			slot7 = slot5[1]

			if pg.NewStoryMgr.GetInstance():IsPlayed(slot7) then
				slot6 = true
			end

			slot0.storyStateDic[pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot7)] = slot6
		end
	end
end

slot0_0.UpdateStoryView = function(slot0_1)
	local slot9, slot10, slot11
	for slot5, slot6 in ipairs({
		"1",
		"2",
		"3",
		"4",
		"5",
		"6"
	}) do
		local slot8_1
		slot8_1 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot0_1.story[slot5][1])
		slot9 = slot0_1.storyStateDic[slot8_1]
		slot10 = slot0_1._tf:Find("frame/" .. slot6 .. "/locked")
		slot11 = slot0_1._tf:Find("frame/" .. slot6)

		setActive(slot10, not slot9)

		if slot9 then
			onButton(slot0_1, slot11, function ()
				pg.NewStoryMgr.GetInstance():Play(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot8_1), nil, true)
			end)
		else
			onButton(slot0_1, slot10, function ()
				if getProxy(ActivityProxy):getActivityById(slot1_0).data1 <= 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("activity_1024_memory"))

					return
				end

				pg.m02:sendNotification(GAME.ACTIVITY_UNLOCKSTORY, {
					cmd = 1,
					activity_id = slot0_1.activity.id,
					arg1 = slot8_1
				})
			end)
		end
	end
end

slot0_0.UpdateItemView = function(slot0, slot1)
	setText(slot0._tf:Find("des/count"), tostring(slot1.data1))
end

slot0_0.UpdataStoryState = function(slot0_1, slot1)
	local slot3, slot12, slot13, slot2_1
	slot2_1 = slot1.storyId
	slot0_1.storyStateDic[slot2_1] = true
	slot3 = 0

	for slot7, slot8 in ipairs(slot0_1.story) do
		if pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot8[1]) == slot2_1 then
			slot3 = slot7
		end
	end

	for slot8, slot9 in ipairs({
		"1",
		"2",
		"3",
		"4",
		"5",
		"6"
	}) do
		if slot8 == slot3 then
			local slot10_1, slot11_1
			slot10_1 = slot0_1.storyStateDic[slot2_1]
			slot11_1 = slot0_1._tf
			slot11_1 = slot11_1:Find("frame/" .. slot9 .. "/locked")
			slot12 = slot0_1._tf
			slot12 = slot12:Find("frame/" .. slot9)
			slot13 = slot11_1:GetComponent(typeof(Animation))

			slot13:Play("anim_GhostSkin_unlock_1")
			slot0_1:ShowMask(true)

			slot0_1.isPlaying = true

			onDelayTick(function ()
				local slot0, slot2
				slot0_1.isPlaying = false

				setActive(slot11_1, not slot10_1)

				slot0 = slot0_1

				slot0:ShowMask(false)

				slot0 = pg.NewStoryMgr.GetInstance()
				slot2 = pg.NewStoryMgr.GetInstance()

				slot0:Play(slot2:StoryId2StoryName(slot2_1), function ()
					slot0_1:ShouldRewardAll(false)
				end)
			end, slot13:GetClip("anim_GhostSkin_unlock_1").length)
			onButton(slot0_1, slot12, function ()
				pg.NewStoryMgr.GetInstance():Play(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot2_1), nil, true)
			end)
		end
	end
end

slot0_0.ShouldRewardAll = function(slot0_1, slot1_1)
	local slot3, slot4, slot5, slot9, slot12
	slot3 = function()
		local slot0, slot1
		if not slot1_1 then
			return true
		end

		slot0 = slot0_1.activity:getConfig("config_client").group_3[1]
		slot1 = slot0_1.taskProxy:getTaskById(slot0)
		slot1 = slot1 or slot0_1.taskProxy:getFinishTaskById(slot0)

		assert(slot1, "without this task by id: " .. slot0)

		if slot1:getTaskStatus() == 1 then
			return true
		end

		return false
	end

	if (function ()
		for slot3, slot4 in pairs(slot0_1.storyStateDic) do
			if slot4 == false then
				return false
			end
		end

		return true
	end)() and slot3() then
		local slot6_1, slot13_1
		slot4 = {}
		slot5 = slot0_1.activity:getConfig("config_client").group_3[1]
		slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
		slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)
		slot9 = getProxy(PlayerProxy):getRawData()
		slot12, slot13_1 = Task.StaticJudgeOverflow(slot9.gold, slot9.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot6_1:getConfig("award_display"))

		if slot12 then
			table.insert(slot4, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot13_1,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot4, function ()
			slot0_1:emit(GhostSkinMediator.ON_TASK_SUBMIT, slot6_1)
		end)
	end
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("adaptNode/title/back"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	slot0_1:ShouldRewardAll(true)
end

slot0_0.ShowMask = function(slot0, slot1)
	GetOrAddComponent(slot0._tf:Find("mask"), typeof(CanvasGroup)).blocksRaycasts = slot1
end

slot0_0.onBackPressed = function(slot0)
	if slot0.isPlaying then
		return
	end

	slot0.super.onBackPressed(slot0)
end

slot0_0.IsShowRed = function()
	local slot0, slot2, slot3, slot4, slot10, slot11
	slot0 = getProxy(TaskProxy)
	slot2 = getProxy(ActivityProxy):getActivityById(ActivityConst.WindFogCorridor_SkinStory_MainPage):getConfig("config_client")
	slot3 = 0
	slot4 = false

	for slot8, slot9 in ipairs(slot2.group_1) do
		slot10 = slot0:getTaskById(slot9)
		slot10 = slot10 or slot0:getFinishTaskById(slot9)

		if slot10 then
			slot11 = slot10:getTaskStatus()

			if slot11 == 2 then
				slot3 = slot3 + 1
			elseif slot11 == 1 then
				slot4 = true
			end
		end
	end

	for slot8, slot9 in ipairs(slot2.group_2) do
		slot10 = slot0:getTaskById(slot9)
		slot10 = slot10 or slot0:getFinishTaskById(slot9)

		if slot10 then
			slot11 = slot10:getTaskStatus()

			if slot11 == 2 then
				slot3 = slot3 + 1
			elseif slot11 == 1 then
				slot4 = true
			end
		end
	end

	return slot3 < slot0_0.FinishCount and slot4
end

return slot0_0
