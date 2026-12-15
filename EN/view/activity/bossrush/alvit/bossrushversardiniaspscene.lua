local slot0_0
slot0_0 = class("BossRushVerSardiniaSPScene", import("view.activity.BossRush.BossRushBaseScene"))
slot0_0.DISPLAY = {
	STORY = "Story",
	BATTLE = "Battle"
}

slot0_0.getUIName = function(slot0)
	return "BossRushVerSardiniaSPUI"
end

slot0_0.init = function(slot0_1)
	local slot5, slot4_1
	slot0_1.top = slot0_1._tf:Find("Top")
	slot0_1.seriesNodes = {}
	slot4_1 = "Battle/Nodes"

	eachChild(slot0_1._tf:Find(slot4_1), function (slot0, slot1)
		slot0_1.seriesNodes[slot0.name] = slot0
	end)

	slot0_1.progressText = slot0_1.rtStoryAward:Find("Text")

	for slot4_1 = 1, slot0_1.rtStoryItems.childCount do
		slot5 = slot0_1.rtStoryItems:GetChild(slot4_1 - 1)
		slot5:GetComponent(typeof(LayoutElement)).preferredWidth = slot4_1 == slot0_1.index and slot0_1.EXPAND_WIDTH or slot0_1.CLOSE_WIDTH

		setCanvasGroupAlpha(slot5:Find("close"), slot4_1 == slot0_1.index and 0 or 1)
		setText(slot5:Find("get/Text"), i18n("SardiniaSPCoreActivityUI_unlock"))
		onButton(slot0_1, slot5, function ()
			if slot0_1.blockAnim then
				return
			end

			slot0_1:SelectItem(slot4_1)
		end, SFX_PANEL)
	end

	slot0_1.ActionSequence = {}
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.SetPtActivity = function(slot0, slot1)
	slot0.ptActivity = slot1

	setText(slot0.countPT, slot0.ptActivity.data1)
	setActive(slot0.tipPT, Activity.IsActivityReady(slot0.ptActivity))
end

slot0_0.SetStoryActivity = function(slot0, slot1)
	slot0.storyActivity = slot1
	slot0.storyList = slot1:GetConfigClientSetting("story")
end

slot0_0.SetTasksActivity = function(slot0, slot1)
	slot0.tasksActivity = slot1
end

slot0_0.SelectItem = function(slot0, slot1)
	local slot2, slot3, slot6, slot8, slot9, slot10
	if slot0.index == slot1 then
		return
	end

	slot0.index = slot1
	slot0.blockAnim = true
	slot2 = ipairs
	slot3 = slot0.LTList or {}

	for slot5, slot6 in slot2(slot3) do
		LeanTween.cancel(slot6)
	end

	slot0.LTList = {}

	for slot5 = 1, slot0.rtStoryItems.childCount do
		local slot7_1
		slot6 = slot0.rtStoryItems:GetChild(slot5 - 1)
		slot7_1 = slot6:GetComponent(typeof(LayoutElement))
		slot8 = slot7_1.preferredWidth
		slot9 = slot5 == slot1 and slot0.EXPAND_WIDTH
		slot9 = slot9 or slot0.CLOSE_WIDTH

		if slot8 ~= slot9 then
			slot10 = math.abs(slot9 - slot8) / slot0.DURATION_PARAMETER

			table.insert(slot0.LTList, LeanTween.value(go(slot6), slot8, slot9, slot10):setEase(LeanTweenType.easeOutSine):setOnUpdate(System.Action_float(function (slot0)
				slot7_1.preferredWidth = slot0
			end)).uniqueId)
			table.insert(slot0.LTList, LeanTween.alphaCanvas(slot6:Find("close"):GetComponent(typeof(CanvasGroup)), slot5 == slot1 and 0 or 1, slot10):setEase(LeanTweenType.easeOutSine).uniqueId)
		end
	end

	slot2 = pg.NewStoryMgr.GetInstance()

	if slot0.index ~= 1 and slot0.storyActivity.data1 > 0 and not slot2:IsPlayed(slot0.storyList[slot0.index - 1][1]) then
		slot0:emit(BossRushVerSardiniaSPMediator.ON_ACTIVITY_UNLOCKSTOIRY, slot0.storyActivity.id, slot2:StoryName2StoryId(slot0.storyList[slot0.index - 1][1]))
	else
		slot0:UpdataStoryState()
	end
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnHome, function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("SardiniaSPCoreActivityUI_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnRank, function ()
		slot0_1:emit(BossRushVerSardiniaSPMediator.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnPT, function ()
		slot0_1:emit(BossRushVerSardiniaSPMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0_1.ptActivity.id
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnTask, function ()
		slot0_1:emit(BossRushVerSardiniaSPMediator.GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchToggle:Find("Story"), function ()
		if slot0_1.blockAnim then
			return
		end

		slot0_1:SetDisplayMode(slot0_0.DISPLAY.BATTLE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.switchToggle:Find("Battle"), function ()
		if slot0_1.blockAnim then
			return
		end

		slot0_1:SetDisplayMode(slot0_0.DISPLAY.STORY)
	end, SFX_PANEL)
	slot0_1:SetDisplayMode(slot0_1.contextData.displayMode or slot0_0.DISPLAY.BATTLE)
end

slot0_0.SetDisplayMode = function(slot0, slot1)
	slot0.contextData.displayMode = slot1

	slot0:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	local slot1
	slot1 = slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE

	slot0.switchToggle:Find(slot0.contextData.displayMode):SetAsLastSibling()
	setActive(slot0.rtPageBattle, slot1)
	setActive(slot0.rtPageStory, not slot1)

	if slot1 then
		slot0:UpdateBattle()
	else
		slot0:UpdateStory()
	end

	slot0:UpdateTipDisplay()
end

slot0_0.UpdateBattle = function(slot0_1)
	local slot1, slot2, slot9, slot14, slot16, slot17, slot3_1, slot7_1
	slot1 = slot0_1.activity
	slot2 = slot0_1.contextData.showFlash and underscore.to_array(slot1:GetPassCounts())
	slot2 = slot2 or nil
	slot0_1.contextData.showFlash = nil
	slot3_1 = {}
	slot7_1 = "config_data"

	for slot7_1, slot8 in ipairs(slot1:getConfig(slot7_1)) do
		local slot10_1, slot11_1, slot15_1
		slot9 = slot0_1.seriesNodes[tostring(slot8)]
		slot10_1 = BossRushSeriesData.New({
			id = slot8,
			actId = slot1.id
		})
		slot3_1[slot7_1] = slot10_1
		slot11_1 = slot10_1:IsUnlock(slot1)

		setActive(slot9:Find("lock"), not slot11_1)
		setActive(slot9:Find("finish"), slot1:HasPassSeries(slot10_1.id))

		slot14 = slot9:Find("finish")
		slot15_1 = slot14

		setActive(slot14.GetChild(slot15_1, 0), slot2 and slot0_1.contextData.passCounts and not table.contains(slot0_1.contextData.passCounts, slot10_1.id) and table.contains(slot2, slot10_1.id))

		slot15_1 = true

		if slot10_1:GetType() == BossRushSeriesData.TYPE.SP then
			setActive(slot9:Find("times"), slot11_1)

			slot16 = slot1:GetUsedBonus()[slot7_1]
			slot16 = slot16 or 0
			slot17 = slot10_1:GetMaxBonusCount()
			slot15_1 = slot17 - slot16 > 0

			setText(slot9:Find("times/Text"), i18n("series_enemy_SP_count") .. setColorStr(math.max(0, slot17 - slot16) .. "/" .. slot17, "#f77d24"))
		end

		onButton(slot0_1, slot9, function ()
			local slot0, slot1
			if not slot11_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_unlock", BossRushSeriesData.New({
					id = slot10_1:GetPreSeriesId()
				}):GetName()))

				return
			end

			if not slot15_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_SP_error"))

				return
			end

			slot0 = {}
			slot1 = nil

			if slot7_1 > 1 and slot10_1:IsFleetsEmpty() then
				table.insert(slot0, function (slot0_3)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("SardiniaSPCoreActivityUI_fleetconfirm"),
						onYes = function ()
							slot10_1:CopyFleetsByOther(slot3_1[slot7_1 - 1])
							slot0_3()
						end,
						onNo = slot0_3
					})
				end)
			end

			seriesAsync(slot0, function ()
				slot0_1:emit(BossRushVerSardiniaSPMediator.ON_FLEET_SELECT, slot10_1)
			end)
		end, SFX_PANEL)
	end
end

slot0_0.EXPAND_WIDTH = 628
slot0_0.CLOSE_WIDTH = 136
slot0_0.DURATION_PARAMETER = 1500

slot0_0.UpdateStory = function(slot0)
	if not slot0.index then
		slot0:SelectItem(1)
	else
		slot0:UpdataStoryState()
	end
end

slot0_0.UpdataStoryState = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1, slot5_1_1
	slot2_1 = pg.NewStoryMgr.GetInstance()

	if slot1_1 then
		slot3_1 = slot2_1:StoryId2StoryName(slot1_1)

		if not slot3_1 then
			slot3_1 = nil
		end
	end

	assert(not slot1_1 or slot0_1.storyList[slot0_1.index - 1][1] == slot3_1)
	eachChild(slot0_1.rtStoryItems, function (slot0, slot1)
		local slot2, slot3
		slot1 = slot1 + 1
		slot2, slot3 = nil

		if slot1 == 1 then
			slot2 = false
			slot3 = false
		else
			slot2 = slot0_1.index == slot1 and slot1_1
			slot2 = slot2 or slot2_1:IsPlayed(slot0_1.storyList[slot1 - 1][1])
			slot3 = slot0_1.storyActivity.data1 > 0
		end

		setActive(slot0:Find("got"), slot2)
		setActive(slot0:Find("get"), not slot2 and slot3)
	end)

	slot4 = {}

	if slot0_1.index == 1 then
		local slot5_1
		slot5_1 = slot0_1.activity:GetConfigClientSetting("openStory")

		if not slot2_1:IsPlayed(slot5_1) then
			table.insert(slot4, function (slot0)
				slot2_1:Play(slot5_1, slot0)
			end)
		end
	end

	if slot3_1 and not slot2_1:IsPlayed(slot3_1) then
		table.insert(slot4, function (slot0)
			slot2_1:Play(slot3_1, slot0)
		end)
	end

	slot5_1_1 = slot0_1.activity:GetConfigClientSetting("endStory")

	if not slot2_1:IsPlayed(slot5_1_1) and underscore.all(slot0_1.storyList, function (slot0)
		return slot2_1:IsPlayed(slot0[1]) or slot0[1] == slot3_1
	end) then
		table.insert(slot4, function (slot0)
			slot2_1:Play(slot5_1_1, slot0)
		end)
	end

	slot0_1.blockAnim = false

	seriesAsync(slot4, function ()
		slot0_1:UpdateStoryTask()
	end)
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
				slot0_1:emit(BossRushVerSardiniaSPMediator.ON_PERFORM_COMBAT, slot1)
			else
				slot3_1:Play(slot1_1, slot0)
			end
		end
	}, slot2)
end

slot0_0.UpdateStoryTask = function(slot0_1)
	local slot1, slot3, slot6, slot7, slot5_1
	slot1 = slot0_1.activity:GetConfigClientSetting("tasks")[1]
	slot0_1.storyTask = getProxy(TaskProxy):getTaskVO(slot1) or Task.New({
		submit_time = 1,
		id = slot1
	})
	slot3 = slot0_1.storyTask:getTargetNumber()

	setText(slot0_1.progressText, i18n("SardiniaSPCoreActivityUI_story_reward_count", slot0_1.storyActivity.data1, slot0_1.storyTask:getProgress()))

	slot5_1 = Drop.Create(slot0_1.storyTask:getConfig("award_display")[1])
	slot6 = slot0_1.rtStoryAward:Find("IconTpl")

	updateDrop(slot6, slot5_1)
	onButton(slot0_1, slot6, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot5_1)
	end, SFX_PANEL)

	slot7 = slot0_1.storyTask:getTaskStatus()

	setActive(slot6:Find("get"), slot7 == 1)
	setActive(slot6:Find("got"), slot7 == 2)

	if slot7 == 1 then
		slot0_1:emit(BossRushVerSardiniaSPMediator.ON_TASK_SUBMIT, slot0_1.storyTask)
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

slot0_0.UpdateTipDisplay = function(slot0)
	setActive(slot0.rtToggleTip, slot0.contextData.displayMode == slot0_0.DISPLAY.BATTLE and slot0:IsStoryTip())
	setActive(slot0.btnTask:Find("tip"), Activity.IsActivityReady(slot0.tasksActivity))
end

slot0_0.IsStoryTip = function(slot0)
	local slot2, slot3, slot1_1
	slot1_1 = pg.NewStoryMgr.GetInstance()

	if not slot1_1:IsPlayed(slot0.activity:GetConfigClientSetting("openStory")) then
		return true
	end

	if Activity.IsActivityReady(slot0.storyActivity) then
		return true
	end

	if not slot1_1:IsPlayed(slot0.activity:GetConfigClientSetting("endStory")) and underscore.all(slot0.storyList, function (slot0)
		return slot1_1:IsPlayed(slot0[1])
	end) then
		return true
	end

	slot2 = slot0.activity
	slot3 = slot2
	slot2 = slot2.GetConfigClientSetting(slot3, "tasks")[1]
	slot3 = slot2 and getProxy(TaskProxy):getTaskVO(slot2)

	if slot3 and slot3:getTaskStatus() == 1 then
		return true
	end

	return false
end

slot0_0.willExit = function(slot0)
	slot0.contextData.passCounts = underscore.to_array(slot0.activity:GetPassCounts())
end

return slot0_0
