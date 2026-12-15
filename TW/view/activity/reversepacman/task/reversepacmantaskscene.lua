slot0 = class("ReversePacmanTaskScene", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ReversePacmanTaskUI"
end

slot0.init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBgBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.uiGetAllBtn, function ()
		local slot0
		slot0 = {}

		for slot4, slot5 in ipairs(slot0_1.taskList) do
			if slot5:getTaskStatus() == 1 then
				table.insert(slot0, slot5.id)
			end
		end

		if #slot0 <= 0 then
			return
		end

		slot0_1:emit(ReversePacmanTaskMediator.ON_ACTIVITY_TASK_SUBMIT_ONESTEP, slot0_1.taskActivityID, slot0)
	end, SFX_PANEL)

	slot0_1.itemList = {}
	slot0_1.uiLScroll = GetComponent(slot0_1.uiScroll, "LScrollRect")
	slot0_1.onInitItemHandler = handler(slot0_1, slot0_1.OnInitItem)
	slot0_1.onUpdateItemHandler = handler(slot0_1, slot0_1.OnUpdateItem)
	slot0_1.uiLScroll.onInitItem = slot0_1.onInitItemHandler
	slot0_1.uiLScroll.onUpdateItem = slot0_1.onUpdateItemHandler
end

slot0.didEnter = function(slot0)
	slot0:BlurView()
	slot0:RefreshUI()
end

slot0.willExit = function(slot0)
	slot0:UnBlurView()

	slot0.uiLScroll.onInitItem = nil
	slot0.uiLScroll.onUpdateItem = nil
	slot0.onInitItemHandler = nil
	slot0.onUpdateItemHandler = nil
end

slot0.BlurView = function(slot0)
	slot0:BlurPanel(slot0._tf)
end

slot0.UnBlurView = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

slot0.GetTaskList = function(slot0)
	local slot6
	slot1 = getProxy(TaskProxy)
	slot3 = ReversePacmanTools.GetActivity():getConfig("config_client").taskActivityID
	slot4 = getProxy(ActivityProxy):getActivityById(slot3)
	slot0.taskActivityID = slot3
	slot6 = {}
	slot7 = getProxy(TaskProxy)

	for slot11, slot12 in ipairs(pg.activity_template[slot3].config_data) do
		table.insert(slot6, slot7:getTaskVO(slot12))
	end

	return slot6
end

slot0.RefreshUI = function(slot0)
	slot0.taskList = slot0:GetTaskList()

	slot0:Sort(slot0.taskList)
	slot0.uiLScroll:SetTotalCount(#slot0.taskList)

	if slot0.contextData.taskID then
		slot0:ScrollToTask(slot0.contextData.taskID)

		slot0.contextData.taskID = nil
	end

	setGray(slot0.uiGetAllBtn, not slot0:IsTip())
end

slot0.ScrollToTask = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.taskList) do
		if slot6.id == slot1 then
			slot0.uiLScroll:ScrollTo(math.clamp(slot0.uiLScroll:HeadIndexToValue(slot5 - 1), 0, 1))

			return
		end
	end
end

slot0.OnInitItem = function(slot0, slot1)
	slot0.itemList[slot1] = ReversePacmanTaskItem.New(tf(slot1), slot0)
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.itemList[slot2]

	if slot3 == nil then
		slot0:OnInitItem(slot2)

		slot3 = slot0.itemList[slot2]
	end

	slot3:SetData(slot0.taskList[slot1 + 1])
end

slot0.Sort = function(slot0)
	local slot1_1
	slot1_1 = function(slot0, slot1, slot2_2)
		local slot3
		slot3 = function(slot0)
			for slot4, slot5 in ipairs(slot2_2) do
				if slot0 == slot5 then
					return slot4
				end
			end
		end

		return slot3(slot0) < slot3(slot1)
	end

	table.sort(slot0.taskList, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:getTaskStatus()
		slot3 = slot1:getTaskStatus()

		if slot2 == slot3 then
			return slot0.id < slot1.id
		end

		return slot1_1(slot2, slot3, {
			1,
			0,
			2,
			-1
		})
	end)
end

slot0.IsTip = function(slot0)
	for slot4, slot5 in ipairs(slot0.taskList) do
		if slot5:getTaskStatus() == 1 then
			return true
		end
	end

	return false
end

return slot0
