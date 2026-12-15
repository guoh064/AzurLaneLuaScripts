slot0 = class("LevelOpenActPage", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot1 = slot1:Find("AD/task_list/content")
	slot0_1.uiList = UIItemList.New(slot1, slot1:Find("tpl"))
	slot2 = slot0_1.uiList

	slot2:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot2, slot0_1.taskVOs[slot1 + 1])
		end
	end)
end

slot0.OnDataSetting = function(slot0)
	local slot1
	slot1 = slot0.activity

	if not getProxy(TaskProxy):getTaskVO(slot1:getConfig("config_data")[1][1]) then
		pg.m02:sendNotification(GAME.ACTIVITY_OPERATION, {
			cmd = 1,
			activity_id = slot1.id
		})

		return true
	else
		return false
	end
end

slot0.OnUpdateFlush = function(slot0)
	local slot1_1
	slot1_1 = getProxy(TaskProxy)
	slot0.taskVOs = underscore.map(slot0.activity:getConfig("config_data")[1], function (slot0)
		return slot1_1:getTaskVO(slot0)
	end)

	table.sort(slot0.taskVOs, CompareFuncs({
		function (slot0)
			if slot0:isReceive() then
				return 2
			elseif slot0:isFinish() then
				return 0
			else
				return 1
			end
		end
	}))
	slot0.uiList:align(#slot0.taskVOs)
end

slot0.UpdateTask = function(slot0_1, slot1, slot2_1)
	local slot4, slot5, slot7, slot3_1, slot6_1
	slot3_1 = slot2_1:getTaskStatus()

	setImageAlpha(slot1:Find("bg"), slot3_1 == 2 and 0.5 or 1)
	eachChild(slot1:Find("status"), function (slot0)
		setActive(slot0, slot0:GetSiblingIndex() == slot3_1)
	end)

	slot4 = slot1:Find("canvas")

	setCanvasGroupAlpha(slot4, slot3_1 == 2 and 0.2 or 1)

	slot5 = slot2_1:getConfig("desc")

	if slot3_1 == 2 then
		setSlider(slot4:Find("progress"), 0, 1, 1)
	else
		slot6_1 = slot2_1:getProgress()
		slot7 = slot2_1:getConfig("target_num")
		slot5 = slot5 .. " " .. setColorStr("(" .. slot6_1 .. "/" .. slot7 .. ")", COLOR_RED)

		setSlider(slot4:Find("progress"), 0, slot7, slot6_1)
	end

	setText(slot1:Find("canvas/Text"), slot5)

	slot6_1 = underscore.to_array(slot2_1:getConfig("award_display"))

	while #slot6_1 > 3 do
		table.remove(slot6_1)
	end

	slot7 = UIItemList.New(slot4:Find("items"), slot4:Find("items/IconTpl"))

	slot7:make(function (slot0, slot1, slot2)
		local slot3
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot6_1[slot1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot7:align(#slot6_1)

	if slot3_1 == 2 then
		removeOnButton(slot1)
	elseif slot3_1 == 1 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot2_1)
		end, SFX_PANEL)
	elseif slot3_1 == 0 then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_GO, slot2_1)
		end, SFX_PANEL)
	else
		assert(false, "task status error:" .. slot2_1.id)
	end
end

return slot0
