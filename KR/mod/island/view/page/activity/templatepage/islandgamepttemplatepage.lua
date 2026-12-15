local slot0_0
slot0_0 = class("IslandGamePtTemplatePage", import("Mod.Island.View.page.activity.IslandBaseActivityPage"))

slot0_0.OnDataSetting = function(slot0)
	slot0.config = pg.island_activity_pt_page[slot0.activity:getIslandConfig("config_id")]
	slot0.targetActivity = getProxy(ActivityProxy):getActivityById(slot0.config.activity_id)

	slot0:BuildAllTask()
end

slot0_0.BuildAllTask = function(slot0_1)
	slot0_1.taskList = {}

	_.each(slot0_1.config.task_id, function (slot0)
		table.insert(slot0_1.taskList, getProxy(IslandProxy):GetIsland():GetTaskAgency():GetTask(slot0) or IslandTask.BuildFakeTask(slot0))
	end)
end

slot0_0.GetFirstUncompletedTaskIndex = function(slot0)
	for slot4, slot5 in ipairs(slot0.taskList) do
		if not getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot5.id) then
			return slot4
		end
	end

	return 1
end

slot0_0.GetAllAvailableTaskIds = function(slot0)
	local slot1_1
	slot1_1 = {}

	_.each(slot0.taskList, function (slot0)
		if slot0:IsFinish() and not getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot0.id) then
			table.insert(slot1_1, slot0.id)
		end
	end)

	return slot1_1
end

slot0_0.OnFirstFlush = function(slot0_1)
	PlayerPrefs.SetInt(slot0_0.GetTipKey(slot0_1.activity.id), 1)
	setText(slot0_1.importGot:Find("Text"), i18n("island_activity_pt_got_all"))
	setText(slot0_1.scoreTipText, i18n("island_activity_pt_point"))
	setText(slot0_1.getText, i18n("island_activity_pt_get_oneclick"))
	onButton(slot0_1, slot0_1.getButton, function ()
		local slot0
		slot0 = slot0_1:GetAllAvailableTaskIds()

		if #slot0 == 0 then
			return
		end

		slot0_1:emit(IslandMediator.ON_SUBMIT_TASK_ONE_STEP, slot0, function ()
			slot0_1:OnUpdateFlush()
		end)
	end, SFX_PANEL)
	_.each(slot0_1.config.btn_param, function (slot0_2)
		local slot1
		slot1 = slot0_1[slot0_2[1]]

		if not slot1 then
			errorMsg("不存在节点或ItemList未绑定节点" .. slot0_2[1])

			return
		end

		setText(slot1:Find("Text"), i18n(slot0_2[2]))
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(IslandMediator.OPEN_PAGE, slot0_2[3][1], slot0_2[3][2])
		end, SFX_PANEL)
		slot0_1:CheckBtnSkip(slot1, slot0_2[4] or {})
	end)

	slot0_1.scrollCom = slot0_1.taskRoot:GetComponent("LScrollRect")

	slot0_1.scrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateTaskList(slot0, tf(slot1))
	end

	slot0_1.scrollCom:SetTotalCount(#slot0_1.config.task_id)
end

slot0_0.CheckBtnSkip = function(slot0, slot1_1, slot2)
	local slot3_1, slot4_1
	slot3_1 = slot2[1]
	slot4_1 = slot2[2]

	if not slot3_1 then
		return true
	end

	return switch(slot3_1, {
		function ()
			local slot1
			slot1 = getProxy(ActivityProxy):getActivityById(slot4_1[1])

			setActive(slot1_1, slot1 and not slot1:isEnd())
		end
	}, function ()
		assert(false, "未定义的按钮拦截type: ", slot3_1)
	end)
end

slot0_0.GetShowPTCount = function(slot0_1, slot1)
	return switch(slot1, {
		function ()
			return slot0_1.targetActivity.data1
		end,
		function ()
			return slot0_1.targetActivity.data2
		end
	})
end

slot0_0.OnUpdateFlush = function(slot0_1)
	local slot2, slot1_1
	slot0_1.targetActivity = getProxy(ActivityProxy):getActivityById(slot0_1.config.activity_id)

	setText(slot0_1.scoreText, slot0_1:GetShowPTCount(slot0_1.config.point_type))

	slot1_1 = slot0_1:GetFirstUncompletedTaskIndex()

	onNextTick(function ()
		slot0_1.scrollCom:ScrollTo(slot0_1.scrollCom:HeadIndexToValue(slot1_1 - 1))
	end)

	slot2 = #slot0_1:GetAllAvailableTaskIds() > 0

	setActive(slot0_1.getButton:Find("red"), slot2)
	setGray(slot0_1.getButton, not slot2, true)
	slot0_1:UpdateImport()
end

slot0_0.UpdateTaskList = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot9, slot3_1, slot8_1
	slot1 = slot1 + 1
	slot3_1 = slot0_1.config.task_id[slot1]
	slot4 = slot0_1.taskList[slot1]
	slot5 = getProxy(IslandProxy):GetIsland():GetTaskAgency():IsFinishTask(slot3_1)
	slot6 = slot4:GetTargetList()[1]
	slot7 = slot4:IsFinish()
	slot7 = slot7 and not slot5

	setText(slot2:Find("bg/name"), slot4:GetName())
	setText(slot2:Find("bg/count"), slot6:GetProgress() .. "/" .. slot6:GetTargetNum())
	setText(slot2:Find("bg/desc"), slot6:GetName())

	slot8_1 = slot4:GetAwards()
	slot9 = slot2:Find("bg/items")

	UIItemList.StaticAlign(slot9, slot9:Find("IslandItemTpl"), #slot8_1, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot8_1[slot1 + 1]

			updateCustomDrop(slot2, slot3_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(IslandMediator.SHOW_MSG_BOX, {
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot3_2
				})
			end, SFX_PANEL)
		end
	end)
	setActive(slot2:Find("got"), slot5)
	setActive(slot2:Find("get"), slot7)
	setActive(slot2:Find("red"), slot7)
	onButton(slot0_1, slot2:Find("get"), function ()
		slot0_1:emit(IslandMediator.ON_SUBMIT_TASK, slot3_1, function ()
			slot0_1:OnUpdateFlush()
		end)
	end, SFX_PANEL)
end

slot0_0.GetAtlasName = function(slot0)
	assert(false, "override")
end

slot0_0.GetShowImportInfo = function(slot0)
	local slot2
	slot1 = getProxy(IslandProxy):GetIsland():GetTaskAgency()
	slot2 = slot0.config.import

	for slot6, slot7 in ipairs(slot2) do
		if not slot1:IsFinishTask(slot7[1]) then
			return slot6, false
		end
	end

	return #slot2, true
end

slot0_0.UpdateImport = function(slot0_1)
	local slot1, slot2, slot3, slot4_1
	slot1, slot2 = slot0_1:GetShowImportInfo()

	setActive(slot0_1.importGot, slot2)
	setImageAlpha(slot0_1.importIcon, slot2 and 0.6 or 1)

	slot3 = slot0_1.config.import[slot1]

	GetImageSpriteFromAtlasAsync(slot0_1:GetAtlasName(), slot1, slot0_1.importIcon, true)
	setText(slot0_1.goTipText, i18n(slot3[2]))

	slot4_1 = IslandTask.GetAwardsStatic(slot3[1])

	onButton(slot0_1, slot0_1.viewButton, function ()
		if not slot4_1[1] then
			return
		end

		slot0_1:emit(IslandMediator.SHOW_MSG_BOX, {
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot4_1[1]
		})
	end, SFX_PANEL)
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollCom)
	bindComponent(slot0, slot0._tf, true)
end

slot0_0.GetTipKey = function(slot0)
	return "island_game_pt_template_page_tip_" .. slot0 .. "_" .. getProxy(PlayerProxy):getData().id
end

slot0_0.ShouldFirstTip = function(slot0)
	return PlayerPrefs.GetInt(slot0_0.GetTipKey(slot0), 0) == 0
end

return slot0_0
