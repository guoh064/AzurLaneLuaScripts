local slot0_0
slot0_0 = class("BlackFridaySalesTaskPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "BlackFridaySalesTaskPage"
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
	for slot5, slot6 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASKS)) do
		if slot6:getConfig("config_client").blackFriday then
			slot0.activity = slot6

			break
		end
	end

	slot0.taskGroupList = slot0.activity:getConfig("config_client").taskGroup
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.page = slot0_0.TYPE_ALL
end

slot0_0.initUI = function(slot0)
	slot0.getAllBtn = slot0._tf:Find("get_all")
	slot0.extendTpl = slot0._tf:Find("extend_tpl")
	slot0.content = slot0._tf:Find("view/content")
	slot0.taskGroupItemList = UIItemList.New(slot0.content, slot0.content:Find("tpl"))

	setActive(slot0.getAllBtn, false)
end

slot0_0.addListener = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.getAllBtn, function ()
		slot0_1:emit(BlackFridaySalesMediator.TASK_SUBMIT_ONESTEP, slot0_1.finishVOList)
	end, SFX_PANEL)

	slot1 = slot0_1.taskGroupItemList

	slot1:make(function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot0_1:updateTaskGroup(slot2, slot1)
		end
	end)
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
		slot0_1:emit(BlackFridaySalesMediator.TASK_GO, slot2_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot1:Find("get"), function ()
		slot0_1:emit(BlackFridaySalesMediator.TASK_SUBMIT, slot2_1)
	end, SFX_CONFIRM)
end

slot0_0.getColor = function(slot0, slot1, slot2)
	if slot1 == slot0_0.TXT_DESC then
		return slot2 == 1 and "#393a3c" or "#ffffff"
	elseif slot1 == slot0_0.TXT_CURRENT_NUM then
		return "#30ec80"
	elseif slot1 == slot0_0.TXT_TARGET_NUM then
		return "#393a3c"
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
			return slot0[1].id
		end
	}))
	slot0.taskGroupItemList:align(#slot0.showVOGroup)
end

slot0_0.onUpdateTask = function(slot0)
	slot0:filterAll()
	slot0:updataTaskList()
	slot0:updataGetAllBtn()
end

slot0_0.updataGetAllBtn = function(slot0)
end

slot0_0.isTip = function(slot0)
	local slot1
	if slot0.finishVOList then
		return #slot0.finishVOList > 0
	else
		slot1 = nil

		for slot6, slot7 in ipairs(getProxy(ActivityProxy):getActivitiesByType(ActivityConst.ACTIVITY_TYPE_TASKS)) do
			if slot7:getConfig("config_client").blackFriday then
				slot1 = slot7

				break
			end
		end

		if slot1 and not slot1:isEnd() then
			slot3 = getProxy(TaskProxy)

			for slot8, slot9 in ipairs(slot1:getConfig("config_client").taskGroup) do
				for slot13, slot14 in ipairs(slot9) do
					assert(slot3:getTaskVO(slot14), "without this task:" .. slot14)

					if slot3:getTaskVO(slot14):getTaskStatus() == 1 then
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
