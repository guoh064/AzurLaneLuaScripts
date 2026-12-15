slot0 = class("DaFengJKSkinPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.getBtn = slot0.bg:Find("available")
	slot0.unavailableTF = slot0.bg:Find("unavailable")
	slot0.phaseTF = slot0.bg:Find("phase")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.itemList = UIItemList.New(slot0.items, slot0.item)
end

slot0.OnDataSetting = function(slot0)
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskList = slot0.activity:getConfig("config_data")[1]
	slot0.submitVO = nil
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.item, false)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6
		slot3 = slot0_1.taskList[slot1 + 1]
		slot4 = slot0_1.taskProxy:getTaskById(slot3)
		slot4 = slot4 or slot0_1.taskProxy:getFinishTaskById(slot3)

		assert(slot4, "without this task by id: " .. slot3)

		if slot0 == UIItemList.EventInit then
			local slot7_2
			slot5 = slot2:Find("item")
			slot6 = slot4:getConfig("award_display")[1]
			slot7_2 = {
				type = slot6[1],
				id = slot6[2],
				count = slot6[3]
			}

			updateDrop(slot5, slot7_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot7_2)
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("got"), slot4:getTaskStatus() == 2)
		end
	end)
	onButton(slot0_1, slot0_1.getBtn, function ()
		if slot0_1.submitVO then
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot0_1.submitVO)
		end
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0)
	local slot8, slot1_1, slot2_1
	slot1_1 = 0
	slot2_1 = 0

	for slot6, slot7 in ipairs(slot0.taskList) do
		slot8 = slot0.taskProxy:getTaskById(slot7)
		slot8 = slot8 or slot0.taskProxy:getFinishTaskById(slot7)

		assert(slot8, "without this task by id: " .. slot7)

		if slot8:getTaskStatus() == 1 then
			slot1_1 = slot1_1 + 1

			if not slot0.submitVO then
				slot0.submitVO = slot8
			end
		end

		if slot8:getTaskStatus() == 2 then
			slot2_1 = slot2_1 + 1
		end
	end

	setActive(slot0.getBtn, slot1_1 > 0)
	setActive(slot0.unavailableTF, slot1_1 <= 0)
	eachChild(slot0.phaseTF, function (slot0)
		setActive(slot0, tonumber(slot0.name) <= slot1_1 + slot2_1)
	end)
	slot0.itemList:align(#slot0.taskList)
end

slot0.OnDestroy = function(slot0)
end

return slot0
