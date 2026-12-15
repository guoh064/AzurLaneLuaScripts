local slot0, slot1_0, slot2_0
slot0 = class("IslandTaskPage")
slot1_0 = {
	5,
	6,
	7,
	8
}
slot2_0 = 4

slot0.Ctor = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot8, slot10, slot11, slot9_1
	slot0_1.taskPage = slot1
	slot0_1.contextData = slot2
	slot0_1.taskItemTpl = findTF(slot3, "taskItemTpl")

	setActive(slot0_1.taskItemTpl, false)

	slot0_1.IconTpl = findTF(slot3, "IconTpl")

	setActive(slot0_1.IconTpl, false)

	slot0_1._event = slot4
	slot0_1.enterTaskId = nil
	slot0_1.enterTaskIds = nil

	if slot0_1.contextData.task_id then
		slot0_1.enterTaskId = slot0_1.contextData.task_id or nil
	elseif slot0_1.contextData.task_ids then
		slot0_1.enterTaskIds = slot0_1.contextData.task_ids or nil
	end

	slot0_1.activityId = ActivityConst.ISLAND_TASK_ID
	slot0_1.hideTask = pg.activity_template[slot0_1.activityId].config_client.hide_task or {}
	slot0_1.leanTweens = {}
	slot0_1.exitFlag = false
	slot0_1.btnGetAll = findTF(slot0_1.taskPage, "btnGetAll")
	slot0_1.taskTagPanel = findTF(slot0_1.taskPage, "taskTagPanel")
	slot0_1.taskListPanel = findTF(slot0_1.taskPage, "taskListPanel")
	slot0_1.scrollRect = findTF(slot0_1.taskPage, "taskListPanel/Content"):GetComponent("LScrollRect")
	slot0_1.taskDetailPanel = findTF(slot0_1.taskPage, "taskDetailPanel")
	slot0_1.detailTag = findTF(slot0_1.taskDetailPanel, "tag")
	slot0_1.detailTitleText = findTF(slot0_1.taskDetailPanel, "title/text")
	slot0_1.detailIcon = findTF(slot0_1.taskDetailPanel, "icon/image")
	slot0_1.detailDescText = findTF(slot0_1.taskDetailPanel, "desc/text")
	slot0_1.detaiProgressText = findTF(slot0_1.taskDetailPanel, "progress/text")
	slot0_1.detailAwardContent = findTF(slot0_1.taskDetailPanel, "awardDisplay/viewport/content")
	slot0_1.detailBtnGo = findTF(slot0_1.taskDetailPanel, "btnGo")
	slot0_1.detailBtnGet = findTF(slot0_1.taskDetailPanel, "btnGet")
	slot0_1.detailBtnSubmit = findTF(slot0_1.taskDetailPanel, "btnSubmit")
	slot0_1.detailBtnDetail = findTF(slot0_1.taskDetailPanel, "btnDetail")
	slot0_1.detailActive = findTF(slot0_1.taskDetailPanel, "active")

	for slot8 = 1, slot2_0 do
		slot9_1 = findTF(slot0_1.taskTagPanel, "btn" .. slot8)

		if slot8 <= #slot1_0 then
			slot10 = slot1_0[slot8]

			setText(findTF(slot9_1, "off/text"), i18n(IslandTaskScene.add_tages[slot10]))
			setText(findTF(slot9_1, "on/text"), i18n(IslandTaskScene.add_tages[slot10]))
		else
			setActive(slot9_1, false)
		end
	end

	setText(findTF(slot0_1.taskDetailPanel, "desc/title"), i18n(IslandTaskScene.ryza_task_detail_content))

	slot8 = IslandTaskScene.ryza_task_detail_award

	setText(findTF(slot0_1.taskDetailPanel, "awardText/txt"), i18n(slot8))

	slot0_1.btnTags = {}

	for slot8 = 1, slot2_0 do
		slot9_1 = slot8
		slot10 = slot1_0[slot8]
		slot11 = findTF(slot0_1.taskTagPanel, "btn" .. slot9_1)

		onButton(slot0_1._event, slot11, function ()
			if slot0_1.clickIndex then
				setActive(findTF(slot0_1.btnTags[slot0_1.clickIndex], "on"), false)

				if slot0_1.clickIndex == slot9_1 then
					slot0_1.clickIndex = nil
				else
					slot0_1.clickIndex = slot9_1

					setActive(findTF(slot0_1.btnTags[slot0_1.clickIndex], "on"), true)
				end
			else
				slot0_1.clickIndex = slot9_1

				setActive(findTF(slot0_1.btnTags[slot0_1.clickIndex], "on"), true)
			end

			slot0_1.tagId = slot0_1.clickIndex and slot1_0[slot0_1.clickIndex] or nil

			slot0_1:onClickTag(slot9_1)
		end)
		table.insert(slot0_1.btnTags, slot11)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateTaskItem(slot0, slot1)
	end

	slot0_1.iconTfs = {}
	slot0_1.awards = {}

	onButton(slot0_1._event, slot0_1.btnGetAll, function ()
		slot0_1._event:emit(IslandTaskMediator.SUBMIT_TASK_ALL, {
			activityId = slot0_1.activityId,
			ids = slot0_1.getAllTasks
		})
	end, SOUND_BACK)
	onButton(slot0_1._event, slot0_1.detailBtnGo, function ()
		slot0_1._event:emit(IslandTaskMediator.TASK_GO, {
			taskVO = Task.New(slot0_1.selectTask)
		})
	end, SOUND_BACK)
	onButton(slot0_1._event, slot0_1.detailBtnSubmit, function ()
		local slot0
		slot0 = slot0_1.selectTask:getConfig("type")

		if slot0_1.selectTask:getConfig("sub_type") == 1006 then
			slot0_1._event:emit(IslandTaskScene.OPEN_SUBMIT, slot0_1.selectTask)
		else
			slot0_1._event:emit(IslandTaskMediator.SUBMIT_TASK, {
				activityId = slot0_1.activityId,
				id = slot0_1.selectTask.id
			})
		end
	end, SOUND_BACK)
	onButton(slot0_1._event, slot0_1.detailBtnGet, function ()
		local slot0
		slot0 = slot0_1.selectTask:getConfig("type")

		if slot0_1.selectTask:getConfig("sub_type") == 1006 then
			slot0_1._event:emit(IslandTaskScene.OPEN_SUBMIT, slot0_1.selectTask)
		else
			slot0_1._event:emit(IslandTaskMediator.SUBMIT_TASK, {
				activityId = slot0_1.activityId,
				id = slot0_1.selectTask.id
			})
		end
	end, SOUND_BACK)
	onButton(slot0_1._event, slot0_1.detailBtnDetail, function ()
		local slot0
		if slot0_1.selectTask then
			slot0 = tonumber(slot0_1.selectTask:getConfig("target_id_2"))

			if slot0 and slot0 > 0 then
				slot0_1._event:emit(IslandTaskMediator.SHOW_DETAIL, AtelierMaterial.New({
					configId = slot0,
					count = slot0_1.selectTask:getConfig("target_num")
				}))
			end
		end
	end, SOUND_BACK)
	slot0_1:updateTask()
	slot0_1:onClickTag()
end

slot0.onUpdateTaskItem = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot15, slot3_1, slot4_1, slot7_1
	if slot0_1.exitFlag then
		return
	end

	slot0_1.leanTweens[slot2_1] = slot2_1

	table.insert(slot0_1.leanTweens, slot2_1)

	slot3_1 = GetComponent(slot2_1, typeof(CanvasGroup))
	slot3_1.alpha = 0

	LeanTween.value(slot2_1, 0, 1, 0.3):setEase(LeanTweenType.linear):setOnUpdate(System.Action_float(function (slot0)
		slot3_1.alpha = slot0
	end)):setOnComplete(System.Action(function ()
		slot0_1.leanTweens[slot2_1] = nil
	end))

	slot1_1 = slot1_1 + 1
	slot4_1 = slot0_1.showTasks[slot1_1]
	slot5 = slot4_1.id
	slot6 = slot4_1:getProgress()
	slot7_1 = slot4_1:getConfig("name")
	slot8 = slot4_1:getConfig("ryza_icon")
	slot9 = slot4_1:isOver()
	slot10 = slot4_1:isFinish()
	slot11 = slot4_1:isCircle()
	slot12 = slot4_1:isDaily()

	setActive(findTF(slot2_1, "selected"), slot0_1.selectIndex == slot1_1)
	setActive(findTF(slot2_1, "typeNew"), slot4_1:isNew())
	setActive(findTF(slot2_1, "typeCircle"), slot4_1:isCircle() or slot4_1:isDaily())
	setActive(findTF(slot2_1, "finish"), slot9)
	setActive(findTF(slot2_1, "mask"), slot9)

	slot15 = slot2_1

	setActive(findTF(slot15, "complete"), not slot9 and slot10 and not slot11)
	setText(findTF(slot2_1, "desc/text"), setColorStr(shortenString(slot7_1, 10), "#9D6B59"))

	if not slot8 or slot8 == 0 then
		slot8 = "attack"
	end

	setImageSprite(findTF(slot2_1, "icon/image"), LoadSprite(IslandTaskScene.icon_atlas, slot8))
	onButton(slot0_1._event, tf(slot2_1), function ()
		if slot0_1.selectItem then
			setActive(findTF(slot0_1.selectItem, "selected"), false)
			setText(findTF(slot0_1.selectItem, "desc/text"), setColorStr(shortenString(slot0_1.selectTask:getConfig("name"), 10), "#9D6B59"))
		end

		setActive(findTF(slot2_1, "selected"), true)
		setText(findTF(slot2_1, "desc/text"), setColorStr(shortenString(slot7_1, 10), "#5C3E24"))

		slot0_1.selectIndex = slot1_1
		slot0_1.selectItem = slot2_1
		slot0_1.selectTask = slot4_1

		slot0_1:updateDetail()
	end)

	if slot1_1 == 1 then
		triggerButton(slot2_1)

		slot0_1.scrollIndex = nil
	end

	if slot0_1.enterTaskId ~= nil and slot0_1.enterTaskId > 0 then
		if slot5 == slot0_1.enterTaskId then
			triggerButton(slot2_1)

			slot0_1.enterTaskId = nil
			slot0_1.scrollIndex = nil
		end
	elseif slot0_1.enterTaskIds and #slot0_1.enterTaskIds > 0 then
		for slot16, slot17 in ipairs(slot0_1.enterTaskIds) do
			if slot5 == slot17 then
				triggerButton(slot2_1)

				slot0_1.enterTaskIds = nil
				slot0_1.scrollIndex = nil
			end
		end
	end
end

slot0.updateTask = function(slot0, slot1)
	local slot2, slot3, slot5, slot7, slot8, slot10, slot11
	slot0.displayTask = {}
	slot0.allDisplayTask = {}
	slot2 = getProxy(ActivityTaskProxy):getTaskById(slot0.activityId)
	slot0.getAllTasks = {}

	for slot6 = 1, #slot2 do
		slot7 = slot2[slot6]
		slot8 = slot7.id

		if not table.contains(slot0.hideTask, slot8) then
			slot9 = slot7:getProgress()
			slot10 = slot7:getTarget()
			slot11 = slot7:getConfig("ryza_type")

			if not slot11 or slot11 <= 0 then
				slot11 = 999
			end

			slot12 = slot7:getConfig("type")
			slot13 = slot7:getConfig("sub_type")

			if slot11 > 0 then
				if not slot0.displayTask[slot11] then
					slot0.displayTask[slot11] = {}
				end

				table.insert(slot0.displayTask[slot11], slot7)
				table.insert(slot0.allDisplayTask, slot7)

				if slot7:isFinish() and not slot7:isOver() then
					if slot13 ~= 1006 then
						table.insert(slot0.getAllTasks, slot8)
					end
				end
			end
		end
	end

	slot3 = getProxy(ActivityProxy):getActivityById(slot0.activityId)
	slot4 = {}

	if slot3 then
		slot4 = slot3.data1_list
	end

	if slot4 and #slot4 > 0 then
		for slot8 = 1, #slot4 do
			slot10 = ActivityTask.New(slot0.activityId, {
				progress = 0,
				id = slot4[slot8]
			})

			slot10:setOver()

			slot11 = slot10:getConfig("ryza_type")

			if slot11 > 0 then
				if not slot0.displayTask[slot11] then
					slot0.displayTask[slot11] = {}
				end

				table.insert(slot0.displayTask[slot11], slot10)
				table.insert(slot0.allDisplayTask, slot10)
			end
		end
	end

	slot5 = function(slot0, slot1)
		if slot0:isOver() and not slot1:isOver() then
			return false
		elseif not slot0:isOver() and slot1:isOver() then
			return true
		end

		if slot0:isFinish() and not slot1:isFinish() then
			return true
		elseif not slot0:isFinish() and slot1:isFinish() then
			return false
		end

		if slot0:isNew() and not slot1:isNew() then
			return true
		elseif not slot0:isNew() and slot1:isNew() then
			return false
		end

		if slot1.id < slot0.id then
			return false
		elseif slot0.id < slot1.id then
			return true
		end
	end

	for slot9, slot10 in pairs(slot0.displayTask) do
		table.sort(slot10, slot5)
	end

	table.sort(slot0.allDisplayTask, slot5)

	if slot1 then
		slot0:onClickTag()
	end

	if #slot0.getAllTasks > 0 then
		setActive(slot0.btnGetAll, true)
	else
		setActive(slot0.btnGetAll, false)
	end
end

slot0.updateDetail = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot15, slot17, slot18_1
	slot1 = slot0_1.showTasks[slot0_1.selectIndex]
	slot3 = slot1:getProgress()
	slot4 = slot1.target
	slot5 = pg.task_data_template[slot1.id]
	slot6 = slot1:isFinish()
	slot7 = slot1:isOver()
	slot8 = slot1:isCircle()
	slot9 = slot1:isSubmit()
	slot0_1.awards = slot5.award_display
	slot10 = slot5.desc
	slot11 = slot5.ryza_icon
	slot12 = slot1:getConfig("sub_type")

	if not slot11 or slot11 == 0 then
		slot11 = "attack"
	end

	if not slot9 and slot4 < slot3 then
		slot3 = slot4
	end

	setText(slot0_1.detailDescText, slot10)

	if not slot7 then
		setText(slot0_1.detaiProgressText, setColorStr(slot3, "#C2695B") .. " / " .. setColorStr(slot4, "#9D6B59"))
	else
		setText(slot0_1.detaiProgressText, "--/--")
	end

	setText(slot0_1.detailTitleText, shortenString(slot5.name, 11))
	setActive(slot0_1.detailBtnDetail, slot12 == 1006 and not slot6 and not slot7)

	slot15 = not slot7 and not slot6 and slot12 ~= 1006

	setActive(slot0_1.detailBtnGo, slot15)

	slot15 = not slot7 and slot6 and not slot9

	setActive(slot0_1.detailBtnGet, slot15)
	setActive(slot0_1.detailBtnSubmit, not slot7 and slot6 and slot9)
	setActive(slot0_1.detailActive, not slot7 and not slot6 and not slot8)
	setImageSprite(slot0_1.detailIcon, LoadSprite(IslandTaskScene.icon_atlas, slot11))

	if #slot0_1.iconTfs < #slot0_1.awards then
		slot13 = #slot0_1.awards - #slot0_1.iconTfs

		for slot17 = 1, slot13 do
			slot18_1 = tf(Instantiate(slot0_1.IconTpl))

			setParent(slot18_1, slot0_1.detailAwardContent)
			setActive(slot18_1, true)
			table.insert(slot0_1.iconTfs, slot18_1)
		end
	end

	for slot16 = 1, #slot0_1.iconTfs do
		if slot16 <= #slot0_1.awards then
			slot17 = slot0_1.awards[slot16]
			slot18_1 = {
				type = slot17[1],
				id = slot17[2],
				count = slot17[3]
			}

			updateDrop(slot0_1.iconTfs[slot16], slot18_1)
			onButton(slot0_1._event, slot0_1.iconTfs[slot16], function ()
				slot0_1._event:emit(BaseUI.ON_DROP, slot18_1)
			end, SFX_PANEL)
			setActive(slot0_1.iconTfs[slot16], true)
		else
			setActive(slot0_1.iconTfs[slot16], false)
		end
	end
end

slot0.onClickTag = function(slot0, slot1)
	if slot0.tagId and slot0.tagId > 0 then
		if slot0.displayTask[slot0.tagId] and #slot0.displayTask[slot0.tagId] > 0 then
			slot0.showTasks = slot0.displayTask[slot0.tagId]
		else
			triggerButton(slot0.btnTags[slot1])

			return
		end
	else
		slot0.showTasks = slot0.allDisplayTask
	end

	if slot0.enterTaskId and slot0.enterTaskId > 0 then
		for slot5 = 1, #slot0.showTasks do
			if slot0.showTasks[slot5].id == slot0.enterTaskId then
				slot0.scrollIndex = slot5
			end
		end
	end

	slot0.scrollRect:SetTotalCount(#slot0.showTasks, 0)

	if slot0.scrollIndex ~= nil then
		slot0.scrollRect:ScrollTo(slot0.scrollRect:HeadIndexToValue(slot0.scrollIndex - 1))
	end
end

slot0.setActive = function(slot0, slot1)
	setActive(slot0.taskPage, slot1)
end

slot0.dispose = function(slot0)
	local slot5
	slot0.exitFlag = true

	if slot0.leanTweens and #slot0.leanTweens > 0 then
		for slot4, slot5 in pairs(slot0.leanTweens) do
			if LeanTween.isTweening(slot5) then
				LeanTween.cancel(slot5)
			end
		end

		slot0.leanTweens = {}
	end

	for slot4 = 1, #slot0.allDisplayTask do
		slot5 = slot0.allDisplayTask[slot4]

		if slot5:isNew() then
			slot5:changeNew()
		end
	end
end

return slot0
