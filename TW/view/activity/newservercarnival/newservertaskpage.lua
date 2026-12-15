local slot0_0
slot0_0 = class("NewServerTaskPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewServerTaskPage"
end

slot0_0.TYPE_ALL = 1
slot0_0.TYPE_DAILY = 2
slot0_0.TYPE_TARGET = 3
slot0_0.TXT_DESC = 1
slot0_0.TXT_CURRENT_NUM = 2
slot0_0.TXT_TARGET_NUM = 3

slot0_0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	slot0:addListener()
	slot0:onUpdateTask()
end

slot0_0.initData = function(slot0)
	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_TASK)
	slot0.taskGroupList = slot0.activity:getConfig("config_data")
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.page = slot0_0.TYPE_ALL
end

slot0_0.initUI = function(slot0)
	slot0.getAllBtn = slot0._tf:Find("get_all")
	slot1 = slot0._tf
	slot0.extendTpl = slot1:Find("extend_tpl")
	slot0.typeToggles = {
		slot0._tf:Find("types/all"),
		slot0._tf:Find("types/daily"),
		slot0._tf:Find("types/target")
	}
	slot0.content = slot0._tf:Find("view/content")
	slot0.taskGroupItemList = UIItemList.New(slot0.content, slot0.content:Find("tpl"))
end

slot0_0.addListener = function(slot0_1)
	local slot1, slot5, slot4_1
	slot4_1 = function()
		slot0_1:emit(NewServerCarnivalMediator.TASK_SUBMIT_ONESTEP, slot0_1.finishVOList)
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.getAllBtn, slot4_1, slot5)

	slot1 = slot0_1.taskGroupItemList

	slot1:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTaskGroup(slot2, slot1)
		end
	end)

	for slot4_1, slot5 in ipairs(slot0_1.typeToggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				if slot4_1 == slot0_0.TYPE_ALL then
					slot0_1:filterAll()
				elseif slot4_1 == slot0_0.TYPE_DAILY then
					slot0_1:filterDaily()
				elseif slot4_1 == slot0_0.TYPE_TARGET then
					slot0_1:filterTarget()
				end

				slot0_1.page = slot4_1
			end

			slot0_1:updataTaskList()
		end)
	end
end

slot0_0.updateTaskGroup = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot6, slot7, slot5_1
	slot3 = slot0_1.showVOGroup[slot2_1]
	slot4 = slot1_1:Find("info")
	slot5_1 = {}

	for slot9, slot10 in ipairs(slot3) do
		if not slot10:isReceive() then
			table.insert(slot5_1, slot10)
		end
	end

	triggerToggle(slot4, false)

	slot6 = #slot5_1 > 0 and table.remove(slot5_1, 1)
	slot6 = slot6 or slot3[#slot3]

	SetCompomentEnabled(slot4, typeof(Toggle), #slot5_1 > 0)
	slot0_1:updateTaskDisplay(slot4, slot6)
	setActive(slot4:Find("toggle_mark"), #slot5_1 > 0)

	slot7 = slot6:getTaskStatus()
	GetOrAddComponent(slot1_1, typeof(CanvasGroup)).alpha = slot7 == 2 and 0.5 or 1

	setActive(slot4:Find("mask"), slot7 == 2)
	setActive(slot4:Find("bg/receive"), slot7 == 1)
	setActive(slot4:Find("tag/tag_daily"), slot6:getConfig("type") == Task.TYPE_ACTIVITY_ROUTINE)
	setActive(slot4:Find("tag/tag_target"), slot6:getConfig("type") ~= Task.TYPE_ACTIVITY_ROUTINE)
	onToggle(slot0_1, slot4, function (slot0)
		local slot2
		if slot0 then
			slot2 = UIItemList.New(slot1_1:Find("content"), slot0_1.extendTpl)

			slot2:make(function (slot0, slot1, slot2)
				slot1 = slot1 + 1

				if slot0 == UIItemList.EventUpdate then
					slot0_1:updateTaskDisplay(slot2, slot5_1[slot1])
				end
			end)
			slot2:align(#slot5_1)
			scrollTo(slot0_1.content, 0, 1 - (slot2_1 - 1) / (#slot0_1.showVOGroup + #slot5_1 - 4))
		else
			removeAllChildren(slot1_1:Find("content"))
		end
	end)
end

slot0_0.updateTaskDisplay = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot6, slot5_1
	slot3 = slot2_1:getProgress()
	slot4 = slot2_1:getConfig("target_num")

	setSlider(slot1:Find("Slider"), 0, slot4, slot3)

	slot5_1 = slot2_1:getConfig("award_display")[1]
	slot5_1 = {
		type = slot5_1[1],
		id = slot5_1[2],
		count = slot5_1[3]
	}

	updateDrop(slot1:Find("IconTpl"), slot5_1)
	onButton(slot0_1, slot1:Find("IconTpl"), function ()
		slot0_1:emit(BaseUI.ON_DROP, slot5_1)
	end, SFX_PANEL)

	slot6 = slot2_1:getTaskStatus()

	setActive(slot1:Find("go"), slot6 == 0)
	setActive(slot1:Find("get"), slot6 == 1)
	setActive(slot1:Find("got"), slot6 == 2)
	setText(slot1:Find("desc"), setColorStr(slot2_1:getConfig("desc"), slot0_1:getColor(slot0_0.TXT_DESC, slot6)))
	setText(slot1:Find("Slider/Text"), setColorStr(slot3, slot0_1:getColor(slot0_0.TXT_CURRENT_NUM, slot6)) .. setColorStr("/" .. slot4, slot0_1:getColor(slot0_0.TXT_TARGET_NUM, slot6)))
	onButton(slot0_1, slot1:Find("go"), function ()
		slot0_1:emit(NewServerCarnivalMediator.TASK_GO, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("get"), function ()
		slot0_1:emit(NewServerCarnivalMediator.TASK_SUBMIT, slot2_1)
	end, SFX_CONFIRM)
end

slot0_0.getColor = function(slot0, slot1, slot2)
	if slot1 == slot0_0.TXT_DESC then
		return slot2 == 1 and "#63573c" or "#a1976e"
	elseif slot1 == slot0_0.TXT_CURRENT_NUM then
		return slot2 == 1 and "#219215" or "#65D559"
	elseif slot1 == slot0_0.TXT_TARGET_NUM then
		return slot2 == 1 and "#5c4212" or "#ae9363"
	end
end

slot0_0.filterAll = function(slot0_1)
	slot0_1.taskVOGroup = underscore.map(slot0_1.taskGroupList, function (slot0)
		return underscore.map(slot0, function (slot0)
			assert(slot0_1.taskProxy:getTaskVO(slot0), "without this task:" .. slot0)

			return slot0_1.taskProxy:getTaskVO(slot0)
		end)
	end)
	slot0_1.showVOGroup = slot0_1.taskVOGroup
end

slot0_0.filterDaily = function(slot0_1)
	slot0_1.taskVOGroup = underscore.map(slot0_1.taskGroupList, function (slot0)
		return underscore.map(slot0, function (slot0)
			assert(slot0_1.taskProxy:getTaskVO(slot0), "without this task:" .. slot0)

			return slot0_1.taskProxy:getTaskVO(slot0)
		end)
	end)
	slot0_1.showVOGroup = {}

	for slot4, slot5 in ipairs(slot0_1.taskVOGroup) do
		if slot5[1]:getConfig("type") == Task.TYPE_ACTIVITY_ROUTINE then
			table.insert(slot0_1.showVOGroup, slot5)
		end
	end
end

slot0_0.filterTarget = function(slot0_1)
	slot0_1.taskVOGroup = underscore.map(slot0_1.taskGroupList, function (slot0)
		return underscore.map(slot0, function (slot0)
			assert(slot0_1.taskProxy:getTaskVO(slot0), "without this task:" .. slot0)

			return slot0_1.taskProxy:getTaskVO(slot0)
		end)
	end)
	slot0_1.showVOGroup = {}

	for slot4, slot5 in ipairs(slot0_1.taskVOGroup) do
		if slot5[1]:getConfig("type") ~= Task.TYPE_ACTIVITY_ROUTINE then
			table.insert(slot0_1.showVOGroup, slot5)
		end
	end
end

slot0_0.updataTaskList = function(slot0)
	table.sort(slot0.showVOGroup, CompareFuncs({
		function (slot0)
			for slot4, slot5 in ipairs(slot0) do
				if slot5:getTaskStatus() == 1 then
					return 0
				end
			end

			return underscore.all(slot0, function (slot0)
				return slot0:isReceive()
			end) and 2 or 1
		end,
		function (slot0)
			return slot0[1]:getConfig("type") ~= Task.TYPE_ACTIVITY_ROUTINE and 1 or 0
		end,
		function (slot0)
			return slot0[1].id
		end
	}))
	slot0.taskGroupItemList:align(#slot0.showVOGroup)
end

slot0_0.onUpdateTask = function(slot0)
	triggerToggle(slot0.typeToggles[slot0.page], true)
	slot0:updataGetAllBtn()
end

slot0_0.updataGetAllBtn = function(slot0)
	slot0.finishVOList = {}

	for slot4, slot5 in ipairs(slot0.taskVOGroup) do
		for slot9, slot10 in ipairs(slot5) do
			if slot10:getTaskStatus() == 1 then
				table.insert(slot0.finishVOList, slot10)
			end
		end
	end

	setActive(slot0.getAllBtn, #slot0.finishVOList > 0)
end

slot0_0.isTip = function(slot0)
	local slot1
	if slot0.finishVOList then
		return #slot0.finishVOList > 0
	else
		slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_NEWSERVER_TASK)

		if slot1 and not slot1:isEnd() then
			slot2 = getProxy(TaskProxy)

			for slot7, slot8 in ipairs(slot1:getConfig("config_data")) do
				for slot12, slot13 in ipairs(slot8) do
					assert(slot2:getTaskVO(slot13), "without this task:" .. slot13)

					if slot2:getTaskVO(slot13):getTaskStatus() == 1 then
						return true
					end
				end
			end
		end

		return false
	end
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
