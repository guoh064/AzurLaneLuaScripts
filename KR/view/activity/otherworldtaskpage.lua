local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0
slot0 = class("OtherWorldTaskPage")
slot1_0 = 3
slot2_0 = 1
slot3_0 = "other_world_task_type_daily"
slot4_0 = "other_world_task_type_main"
slot5_0 = "other_world_task_type_repeat"
slot6_0 = "other_world_task_get_all"
slot7_0 = "other_world_task_go"
slot8_0 = "other_world_task_got"
slot9_0 = "other_world_task_get"
slot10_0 = "other_world_task_tag_main"
slot11_0 = "other_world_task_tag_daily"
slot12_0 = "other_world_task_tag_all"

slot0.Ctor = function(slot0_1, slot1, slot2, slot3, slot4)
	slot0_1.taskPage = slot1
	slot0_1.contextData = slot2
	slot0_1.taskItemTpl = findTF(slot3, "taskItemTpl")
	slot0_1.iconTpl = findTF(slot3, "IconTpl")
	slot0_1._event = slot4

	setText(findTF(slot0_1.taskItemTpl, "btnGo/text"), i18n(slot7_0))
	setText(findTF(slot0_1.taskItemTpl, "btnGot/text"), i18n(slot8_0))
	setText(findTF(slot0_1.taskItemTpl, "btnGet/text"), i18n(slot9_0))
	setText(findTF(slot0_1.taskPage, "leftBtns/btnAll/text"), i18n(slot12_0))
	setText(findTF(slot0_1.taskPage, "leftBtns/btnMain/text"), i18n(slot10_0))
	setText(findTF(slot0_1.taskPage, "leftBtns/btnDaily/text"), i18n(slot11_0))
	setText(findTF(slot0_1.taskPage, "leftBtns/btnAll/text_selected"), i18n(slot12_0))
	setText(findTF(slot0_1.taskPage, "leftBtns/btnMain/text_selected"), i18n(slot10_0))
	setText(findTF(slot0_1.taskPage, "leftBtns/btnDaily/text_selected"), i18n(slot11_0))
	setText(findTF(slot0_1.taskPage, "btnGetAll/text"), i18n(slot6_0))
	setActive(slot0_1.taskItemTpl, false)
	setActive(slot0_1.iconTpl, false)

	slot0_1.enterTaskId = nil
	slot0_1.enterTaskIds = nil

	if slot0_1.contextData.task_id then
		slot0_1.enterTaskId = slot0_1.contextData.task_id or nil
	elseif slot0_1.contextData.task_ids then
		slot0_1.enterTaskIds = slot0_1.contextData.task_ids or nil
	end

	slot0_1.activityId = ActivityConst.OTHER_WORLD_TASK_ID
	slot0_1.hideTask = {}

	if pg.activity_template[slot0_1.activityId] then
		slot0_1.hideTask = pg.activity_template[slot0_1.activityId].config_client.hide_task or {}
	end

	slot0_1.btnGetAll = findTF(slot0_1.taskPage, "btnGetAll")
	slot0_1.taskTagPanel = findTF(slot0_1.taskPage, "taskTagPanel")
	slot0_1.taskListPanel = findTF(slot0_1.taskPage, "taskListPanel")
	slot0_1.scrollRect = findTF(slot0_1.taskPage, "taskListPanel/Content"):GetComponent("LScrollRect")

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateTaskItem(slot0, slot1)
	end

	slot0_1.btnAll = findTF(slot0_1.taskPage, "leftBtns/btnAll")
	slot0_1.btnDaily = findTF(slot0_1.taskPage, "leftBtns/btnDaily")
	slot0_1.btnMain = findTF(slot0_1.taskPage, "leftBtns/btnMain")

	onButton(slot0_1._event, slot0_1.btnAll, function ()
		slot0_1:clearTagBtn()
		setActive(findTF(slot0_1.btnAll, "bg_selected"), true)
		setActive(findTF(slot0_1.btnAll, "text_selected"), true)
		setActive(findTF(slot0_1.btnAll, "text"), false)
		setImageColor(findTF(slot0_1.btnAll, "bg"), Color.New(1, 0.9882352941176471, 0.9098039215686274, 1))
		slot0_1:showTaskByType()
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnDaily, function ()
		slot0_1:clearTagBtn()
		setActive(findTF(slot0_1.btnDaily, "bg_selected"), true)
		setActive(findTF(slot0_1.btnDaily, "text_selected"), true)
		setActive(findTF(slot0_1.btnDaily, "text"), false)
		setImageColor(findTF(slot0_1.btnDaily, "bg"), Color.New(1, 0.9882352941176471, 0.9098039215686274, 1))
		slot0_1:showTaskByType(slot1_0)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnMain, function ()
		slot0_1:clearTagBtn()
		setActive(findTF(slot0_1.btnMain, "bg_selected"), true)
		setActive(findTF(slot0_1.btnMain, "text_selected"), true)
		setActive(findTF(slot0_1.btnMain, "text"), false)
		setImageColor(findTF(slot0_1.btnMain, "bg"), Color.New(1, 0.9882352941176471, 0.9098039215686274, 1))
		slot0_1:showTaskByType(slot2_0)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnGetAll, function ()
		slot0_1._event:emit(OtherWorldTaskMediator.SUBMIT_TASK_ALL, {
			activityId = slot0_1.activityId,
			ids = slot0_1.getAllTasks
		})
	end, SFX_CONFIRM)

	slot0_1.iconTfs = {}
	slot0_1.awards = {}

	slot0_1:updateTask()
	triggerButton(slot0_1.btnAll, true)
end

slot0.showTaskByType = function(slot0, slot1)
	slot0.tagType = slot1
	slot0.showTasks = {}

	if slot1 then
		for slot5, slot6 in ipairs(slot0.allDisplayTask) do
			if slot6:getConfig("priority_type") == slot1 then
				table.insert(slot0.showTasks, slot6)
			end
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

slot0.clearTagBtn = function(slot0)
	setActive(findTF(slot0.btnAll, "bg_selected"), false)
	setActive(findTF(slot0.btnDaily, "bg_selected"), false)
	setActive(findTF(slot0.btnMain, "bg_selected"), false)
	setActive(findTF(slot0.btnMain, "text_selected"), false)
	setActive(findTF(slot0.btnDaily, "text_selected"), false)
	setActive(findTF(slot0.btnAll, "text_selected"), false)
	setActive(findTF(slot0.btnMain, "text"), true)
	setActive(findTF(slot0.btnDaily, "text"), true)
	setActive(findTF(slot0.btnAll, "text"), true)
	setImageColor(findTF(slot0.btnMain, "bg"), Color.New(0.7372549019607844, 0.6352941176470588, 0.5882352941176471, 1))
	setImageColor(findTF(slot0.btnDaily, "bg"), Color.New(0.7372549019607844, 0.6352941176470588, 0.5882352941176471, 1))
	setImageColor(findTF(slot0.btnAll, "bg"), Color.New(0.7372549019607844, 0.6352941176470588, 0.5882352941176471, 1))
end

slot0.onUpdateTaskItem = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot18, slot19, slot20, slot21, slot23, slot25, slot26, slot3_1
	if slot0_1.exitFlag then
		return
	end

	slot1 = slot1 + 1
	slot3_1 = slot0_1.showTasks[slot1]
	slot4 = slot3_1.id
	slot5 = slot3_1:getProgress()
	slot7 = slot3_1:getConfig("ryza_icon")
	slot8 = slot3_1:isOver()
	slot9 = slot3_1:isFinish()
	slot10 = slot3_1:getTarget()
	slot11 = slot3_1:isCircle()
	slot12 = slot3_1:isDaily()
	slot13 = slot3_1:isSubmit()
	slot14 = slot3_1:getConfig("sub_type")
	slot15 = slot3_1:getConfig("type")
	slot16 = slot3_1:getConfig("priority_type")

	setScrollText(findTF(slot2, "desc/text"), slot3_1:getConfig("desc"))

	if PLATFORM_CODE ~= PLATFORM_CH then
		-- Nothing
	end

	if not slot8 then
		setText(findTF(slot2, "progressDesc/text"), setColorStr(slot5, "#51382E") .. " / " .. setColorStr(slot10, "#51382E"))
	else
		setText(findTF(slot2, "progressDesc/text"), "--/--")
	end

	setSlider(findTF(slot2, "progressBar"), 0, 1, slot8 and 1 or slot5 / slot10)

	slot18 = pg.task_data_template[slot4].award_display
	slot19 = findTF(slot2, "awardDisplay/viewport/content")
	slot20 = slot19.childCount

	if slot20 < #slot18 then
		slot21 = #slot18 - slot20

		for slot25 = 1, slot21 do
			slot26 = tf(Instantiate(slot0_1.iconTpl))

			setParent(slot26, slot19)
			setActive(slot26, true)
		end
	end

	for slot24 = 1, slot19.childCount do
		slot25 = slot19:GetChild(slot24 - 1)

		if slot24 <= #slot18 then
			local slot27_1
			slot26 = slot18[slot24]
			slot27_1 = {
				type = slot26[1],
				id = slot26[2],
				count = slot26[3]
			}

			updateDrop(slot25, slot27_1)
			onButton(slot0_1._event, slot25, function ()
				slot0_1._event:emit(BaseUI.ON_DROP, slot27_1)
			end, SFX_PANEL)
			setActive(slot25, true)
		else
			setActive(slot25, false)
		end
	end

	setActive(findTF(slot2, "btnGo"), not slot8 and not slot9 and slot14 ~= 1006)

	slot23 = slot2

	setActive(findTF(slot23, "btnGet"), not slot8 and slot9 and not slot13)
	setActive(findTF(slot2, "btnGot"), slot9)
	setSlider(findTF(slot2, "progressBar"), 0, 1, slot5 / slot10)

	slot21 = nil

	setText(findTF(slot2, "tag/text"), i18n(slot16 == slot1_0 and (slot15 == 16 and slot14 == 20 and slot5_0 or slot3_0) or slot4_0))
	onButton(slot0_1._event, findTF(slot2, "btnGo"), function ()
		slot0_1._event:emit(OtherWorldTaskMediator.TASK_GO, {
			taskVO = slot3_1
		})
	end, SFX_CONFIRM)
	onButton(slot0_1._event, findTF(slot2, "btnGet"), function ()
		local slot0, slot1
		slot0 = slot3_1:getConfig("priority_type")
		slot1 = slot3_1:getConfig("sub_type")

		slot0_1._event:emit(OtherWorldTaskMediator.SUBMIT_TASK, {
			activityId = slot0_1.activityId,
			id = slot3_1.id
		})
	end, SFX_CONFIRM)

	if slot1 == 1 then
		slot0_1.scrollIndex = nil
	end

	if slot0_1.enterTaskId ~= nil and slot0_1.enterTaskId > 0 then
		if slot4 == slot0_1.enterTaskId then
			slot0_1.enterTaskId = nil
			slot0_1.scrollIndex = nil
		end
	elseif slot0_1.enterTaskIds and #slot0_1.enterTaskIds > 0 then
		for slot25, slot26 in ipairs(slot0_1.enterTaskIds) do
			if slot4 == slot26 then
				slot0_1.enterTaskIds = nil
				slot0_1.scrollIndex = nil
			end
		end
	end
end

slot0.updateTask = function(slot0, slot1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot11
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
			slot11 = slot7:getConfig("priority_type")

			if not slot0.displayTask[slot11] then
				slot0.displayTask[slot11] = {}
			end

			table.insert(slot0.displayTask[slot11], slot7)
			table.insert(slot0.allDisplayTask, slot7)

			if slot7:isFinish() and not slot7:isOver() then
				table.insert(slot0.getAllTasks, slot8)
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
		local slot2, slot3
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

		slot2 = slot0:getConfig("priority_type")
		slot3 = slot1:getConfig("priority_type")

		if slot2 == slot2_0 and slot3 == slot1_0 then
			return true
		elseif slot2 == slot1_0 and slot3 == slot2_0 then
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
		slot0:showTaskByType(slot0.tagType)
	end

	if #slot0.getAllTasks > 0 then
		setActive(slot0.btnGetAll, true)
	else
		setActive(slot0.btnGetAll, false)
	end
end

slot0.setActive = function(slot0, slot1)
	setActive(slot0.taskPage, slot1)
end

slot0.dispose = function(slot0)
	local slot5
	slot0.exitFlag = true

	for slot4 = 1, #slot0.allDisplayTask do
		slot5 = slot0.allDisplayTask[slot4]

		if slot5:isNew() then
			slot5:changeNew()
		end
	end
end

return slot0
