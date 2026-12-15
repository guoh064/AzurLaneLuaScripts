local slot0_0, slot1_0
slot0_0 = class("AnniversaryScene", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "AnniversaryUI"
end

slot0_0.setActivity = function(slot0, slot1)
	slot0.activityVO = slot1
	slot0.configData = slot0.activityVO:getConfig("config_data") or {}
	slot0.date = slot0.activityVO.data3
	slot0.currTaskId = slot0.activityVO.data2
end

slot0_0.setTaskList = function(slot0, slot1)
	slot0.taskVOs = slot1
end

slot0_0.getTaskById = function(slot0, slot1)
	local slot2
	slot2 = -1

	for slot6, slot7 in ipairs(slot0.configData) do
		for slot11, slot12 in pairs(slot7) do
			if slot1 == slot12 then
				slot2 = slot6
			end
		end
	end

	if slot2 ~= -1 then
		if slot2 < slot0.date then
			slot3 = Task.New({
				submit_time = 2,
				id = slot1
			})
			slot3.progress = slot3:getConfig("target_num")

			return slot3
		else
			return slot0.taskVOs[slot1]
		end
	end
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("bg/top/back")
	slot0.mainPanel = slot0._tf:Find("bg/main")
	slot0.scrollRect = slot0.mainPanel:Find("scroll_rect")
	slot0.taskGorupContainer = slot0.mainPanel:Find("scroll_rect/content")
	slot0.taskGorupTpl = slot0:getTpl("taskGroup", slot0.taskGorupContainer)
	slot0.offset = Vector2(slot0.taskGorupTpl.rect.width / 2 + 30, slot0.taskGorupTpl.rect.height / 2 + 30)
	slot0.taskGroupDesc = slot0.taskGorupContainer:Find("taskGroup_desc")
	slot0.bottomPanel = slot0._tf:Find("bg/bottom")
	slot0.bottomTaskGroups = slot0.bottomPanel:Find("taskGroups")
	slot0.bottomBTpl = slot0:getTpl("bottom_task_tpl", slot0.bottomTaskGroups)
	slot0.startPosition = slot0.taskGorupContainer.localPosition
	slot0.titles = {}
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	slot0_1:initScrollRect()
end

slot1_0 = 2

slot0_0.getRow = function(slot0, slot1)
	return math.floor(slot1 / slot1_0) * 2 + slot1 % slot1_0
end

slot0_0.initScrollRect = function(slot0_1)
	local slot2, slot11, slot12, slot15, slot1_1
	slot1_1 = slot0_1.configData
	slot2 = slot0_1:getRow(#slot1_1)
	slot0_1.taskGroupTFs = {}

	for slot6 = 0, slot2 - 1 do
		for slot10 = 0, slot1_0 - 1 do
			slot11 = slot0_1.offset.x * slot10
			slot12 = slot0_1.offset.y * slot6 * -1

			if slot6 % 2 == 0 == (slot10 % 2 == 0) then
				slot15 = cloneTplTo(slot0_1.taskGorupTpl, slot0_1.taskGorupContainer)
				slot15.localPosition = Vector2(slot11, slot12)

				table.insert(slot0_1.taskGroupTFs, slot15)
			end
		end
	end

	slot0_1:updateTaskGroups()

	slot0_1.dateIndex = math.max(slot0_1.date, 1)

	slot0_1:addVerticalDrag(slot0_1.scrollRect, function ()
		local slot0
		slot0 = slot0_1.dateIndex + 1

		if slot0 > #slot1_1 then
			return
		end

		slot0_1:moveToTaskGroup(slot0)
	end, function ()
		local slot0
		slot0 = slot0_1.dateIndex - 1

		if slot0 < 1 then
			return
		end

		slot0_1:moveToTaskGroup(slot0)
	end)
	slot0_1:moveToTaskGroup(slot0_1.dateIndex, true)
	slot0_1:initBottomPanel()
end

slot0_0.initBottomPanel = function(slot0)
	slot0.bottomTaskGroupTFs = {}

	for slot4, slot5 in ipairs(slot0.configData) do
		slot0.bottomTaskGroupTFs[slot4] = cloneTplTo(slot0.bottomBTpl, slot0.bottomTaskGroups)

		slot0:updateBottomTaskGroup(slot4)
	end
end

slot0_0.updateBottomTaskGroup = function(slot0_1, slot1)
	local slot2, slot3, slot5
	slot2 = slot0_1.bottomTaskGroupTFs[slot1]
	slot3 = GetSpriteFromAtlas("ui/anniversaryui_atlas", "h_part" .. slot1)
	slot2:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/anniversaryui_atlas", "part" .. slot1)
	slot5 = slot2:Find("Image")
	slot5:GetComponent(typeof(Image)).sprite = slot3

	triggerToggle(slot2, _.all(slot0_1.configData[slot1], function (slot0)
		local slot1, slot2
		slot1 = slot0_1
		slot2 = slot1
		slot1 = slot1.getTaskById(slot2, slot0)

		return slot1 and slot1:isReceive()
	end))
end

slot0_0.updateTaskGroups = function(slot0)
	local slot6
	for slot4, slot5 in ipairs(slot0.configData) do
		slot6 = slot0.taskGroupTFs[slot4]

		if slot6 then
			slot0:updateTaskGroup(slot6, slot4, slot5)
		end
	end
end

slot0_0.updateTaskGroup = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot7, slot8, slot9, slot11, slot12
	slot4 = slot1:Find("mask_lock")
	slot5 = slot1:Find("mask_prev_unfinish")
	slot1:Find("icon"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/anniversaryui_atlas", "lihui" .. slot2)
	slot7 = slot0_1.date < slot2
	slot8 = false
	slot9 = false

	if slot7 then
		slot11 = slot0_1.activityVO.data1 + (slot2 - 1) * 86400
		slot9 = slot11 <= pg.TimeMgr.GetInstance():GetServerTime()

		setText(slot4:Find("Text"), pg.TimeMgr.GetInstance():STimeDescC(slot11, "%m/%d"))
	else
		slot8 = _.all(slot3, function (slot0)
			local slot1, slot2
			slot1 = slot0_1
			slot2 = slot1
			slot1 = slot1.getTaskById(slot2, slot0)

			return slot1 and slot1:isReceive()
		end)
	end

	slot12 = slot7 and not slot9

	setActive(slot4, slot12)
	setActive(slot5, slot7 and slot9)
	setActive(slot1:Find("completed"), slot8)
end

slot0_0.updateTaskGroupDesc = function(slot0_1, slot1)
	local slot3, slot5, slot6, slot7, slot2_1, slot8_1
	slot2_1 = slot0_1.configData[slot1]
	slot3 = slot0_1.taskGroupDesc:Find("main/desc")
	slot5 = nil
	slot3:Find("Image"):GetComponent(typeof(Image)).sprite = (not slot0_1.titles[slot1] or slot0_1.titles[slot1]) and GetSpriteFromAtlas("ui/anniversaryui_atlas", "title" .. slot1)
	slot6 = slot0_1.taskGroupDesc:Find("main/task_list")
	slot7 = slot6:Find("task_tpl")

	setText(slot3, i18n("anniversary_task_title_" .. slot1))

	slot8_1 = function(slot0, slot1_2)
		local slot3, slot2_2, slot5_2
		slot2_2 = slot0_1:getTaskById(slot1_2)
		slot2_2 = slot2_2 or Task.New({
			id = slot1_2
		})

		setText(slot0:Find("name"), slot2_2:getConfig("name"))
		setText(slot0:Find("desc"), slot2_2:getConfig("desc"))
		onButton(slot0_1, slot0:Find("confirm_btn"), function ()
			if slot2_2:isReceive() then
				-- Nothing
			elseif not slot2_2:isFinish() then
				slot0_1:emit(AnniversaryMediator.TO_TASK, slot2_2)
			elseif slot2_2:isFinish() then
				slot0_1:emit(AnniversaryMediator.ON_SUBMIT_TASK, slot1_2)
			end
		end, SFX_PANEL)
		setActive(slot0:Find("confirm_btn/go"), not slot2_2:isFinish())
		setActive(slot0:Find("confirm_btn/finished"), slot2_2:isReceive())
		setActive(slot0:Find("confirm_btn/get"), slot2_2:isFinish() and not slot2_2:isReceive())

		slot3 = slot0:Find("icon")
		slot5_2 = slot2_2:getConfig("award_display")[1]

		updateDrop(slot3, {
			type = slot5_2[1],
			id = slot5_2[2],
			count = slot5_2[3]
		})
		onButton(slot0_1, slot3, function ()
			local slot0
			slot0 = nil

			if slot5_2[1] == DROP_TYPE_RESOURCE then
				slot0 = id2ItemId(slot5_2[2])
			elseif slot5_2[1] == DROP_TYPE_ITEM then
				slot0 = slot5_2[2]
			end

			if slot0 then
				slot0_1:emit(slot0_0.ON_ITEM, slot0)
			end
		end, SFX_PANEL)

		slot0:Find("slider"):GetComponent(typeof(Slider)).value = slot2_2:getProgress() / slot2_2:getConfig("target_num")

		setText(slot0:Find("slider/Text"), slot2_2:getProgress() .. "/" .. slot2_2:getConfig("target_num"))
	end

	slot0_1.ulist = UIItemList.New(slot6, slot7)

	slot0_1.ulist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot8_1(slot2, slot2_1[slot1 + 1])
		end
	end)
	slot0_1.ulist:align(#slot2_1)
end

slot0_0.moveToTaskGroup = function(slot0_1, slot1_1, slot2, slot3)
	local slot4_1
	if slot3 then
		LeanTween.cancel(go(slot0_1.taskGroupDesc))
		LeanTween.cancel(go(slot0_1.taskGorupContainer))
	elseif LeanTween.isTweening(go(slot0_1.taskGroupDesc)) or LeanTween.isTweening(go(slot0_1.taskGorupContainer)) then
		return
	end

	slot4_1 = function()
		slot0_1.dateIndex = slot1_1
	end

	if slot0_1.date < slot1_1 then
		LeanTween.moveLocal(go(slot0_1.taskGorupContainer), Vector3(slot0_1.taskGorupContainer.localPosition.x, slot0_1.startPosition.y + (slot0_1:getRow(slot1_1) - 1) * slot0_1.offset.y, 0), 0.2):setOnComplete(System.Action(slot4_1))

		slot0_1.taskGroupDesc.localScale = Vector3(0, 1, 1)
		slot0_1.overStep = true

		if slot0_1.dateIndex then
			triggerToggle(slot0_1.taskGroupTFs[slot0_1.dateIndex], false)
		end
	else
		if slot2 or slot0_1.overStep then
			slot0_1.taskGroupDesc.localScale = Vector3(0, 1, 1)

			slot0_1:openAnim(slot1_1, slot4_1)
			slot0_1:updateTaskGroupDesc(slot1_1)
		elseif slot0_1.dateIndex then
			slot0_1:closeAnim(slot0_1.dateIndex, function ()
				slot0_1:openAnim(slot1_1, slot4_1)

				slot0_1.dateIndex = slot1_1

				slot0_1:updateTaskGroupDesc(slot0_1.dateIndex)
			end)
		end

		slot0_1.overStep = nil
	end
end

slot0_0.openAnim = function(slot0_1, slot1, slot2)
	local slot3, slot4_1, slot6_1, slot7_1
	slot3 = {}

	assert(slot1, "index can not be nil" .. slot1)

	slot4_1 = slot0_1.taskGroupTFs[slot1]
	slot6_1 = slot0_1.startPosition.y + (slot0_1:getRow(slot1) - 1) * slot0_1.offset.y
	slot7_1 = slot0_1.taskGorupContainer.localPosition.x

	table.insert(slot3, function (slot0)
		LeanTween.moveLocal(go(slot0_1.taskGorupContainer), Vector3(slot7_1, slot6_1, 0), 0.2):setOnComplete(System.Action(slot0))
	end)
	table.insert(slot3, function (slot0)
		local slot1, slot2
		triggerToggle(slot4_1, true)

		slot1 = slot4_1.eulerAngles.x
		slot2 = slot4_1.eulerAngles.z

		LeanTween.rotate(go(slot4_1), Vector3(slot1, 0, slot2), 0.2):setFrom(Vector3(slot1, -180, slot2)):setOnComplete(System.Action(slot0))
	end)
	table.insert(slot3, function (slot0)
		LeanTween.scale(slot0_1.taskGroupDesc, Vector3(1, 1, 1), 0.2):setFrom(Vector3(0, 1, 1)):setOnComplete(System.Action(slot0))

		slot0_1.taskGroupDesc.position = slot4_1.position

		slot0_1.taskGroupDesc:SetAsLastSibling()
		slot4_1:SetAsLastSibling()
	end)
	seriesAsync(slot3, slot2)
end

slot0_0.closeAnim = function(slot0_1, slot1, slot2)
	local slot3, slot4_1
	slot3 = {}
	slot4_1 = slot0_1.taskGroupTFs[slot1]

	table.insert(slot3, function (slot0)
		LeanTween.scale(slot0_1.taskGroupDesc, Vector3(0, 1, 1), 0.2):setFrom(Vector3(1, 1, 1)):setOnComplete(System.Action(slot0))
	end)
	table.insert(slot3, function (slot0)
		local slot1, slot2
		slot1 = slot4_1.eulerAngles.x
		slot2 = slot4_1.eulerAngles.z

		LeanTween.rotate(go(slot4_1), Vector3(slot1, 0, slot2), 0.2):setFrom(Vector3(slot1, -180, slot2)):setOnComplete(System.Action(slot0))
	end)
	table.insert(slot3, function (slot0)
		triggerToggle(slot4_1, false)
		slot0()
	end)
	seriesAsync(slot3, slot2)
end

slot0_0.addVerticalDrag = function(slot0, slot1, slot2_1, slot3_1)
	local slot4, slot5_1, slot6_1, slot7_1
	slot4 = GetOrAddComponent(slot1, "EventTriggerListener")
	slot5_1 = nil
	slot6_1 = 0
	slot7_1 = 50

	slot4:AddBeginDragFunc(function ()
		slot6_1 = 0
		slot5_1 = nil
	end)
	slot4:AddDragFunc(function (slot0, slot1)
		local slot2
		slot2 = slot1.position

		if not slot5_1 then
			slot5_1 = slot2
		end

		slot6_1 = slot2.y - slot5_1.y
	end)
	slot4:AddDragEndFunc(function (slot0, slot1)
		if slot6_1 < -slot7_1 then
			if slot3_1 then
				slot3_1()
			end
		elseif slot7_1 < slot6_1 and slot2_1 then
			slot2_1()
		end
	end)
end

slot0_0.willExit = function(slot0)
end

return slot0_0
