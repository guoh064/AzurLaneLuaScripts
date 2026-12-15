slot0 = class("NewOrleansLoginPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.showItemTpl = slot0.bg:Find("ShowItem")
	slot0.showItemContainer = slot0.bg:Find("ItemShowList")
	slot0.itemList = UIItemList.New(slot0.showItemContainer, slot0.showItemTpl)

	setActive(slot0.showItemTpl, false)

	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)

	setActive(slot0.item, false)

	slot0.stepText = slot0.bg:Find("step_text")
end

slot0.OnDataSetting = function(slot0)
	slot0.linkActivity = getProxy(ActivityProxy):getActivityById(slot0.activity:getConfig("config_client").act_id)
	slot0.nday = 0
	slot0.taskProxy = getProxy(TaskProxy)
	slot0.taskGroup = slot0.linkActivity:getConfig("config_data")
	slot0.config = pg.activity_7_day_sign[slot0.activity:getConfig("config_id")]
	slot0.Day = #slot0.config.front_drops
	slot0.curDay = 0

	return updateActivityTaskStatus(slot0.linkActivity)
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot11, slot12, slot13, slot14
		if slot0 == UIItemList.EventUpdate then
			local slot6_2, slot8_2
			slot4 = slot2:Find("item")
			slot5 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
			slot6_2 = slot0_1.taskProxy:getTaskById(slot5)
			slot6_2 = slot6_2 or slot0_1.taskProxy:getFinishTaskById(slot5)

			assert(slot6_2, "without this task by id: " .. slot5)

			slot7 = slot6_2:getConfig("award_display")[1]
			slot8_2 = {
				type = slot7[1],
				id = slot7[2],
				count = slot7[3]
			}

			updateDrop(slot4, slot8_2)
			onButton(slot0_1, slot4, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot8_2)
			end, SFX_PANEL)

			slot9 = slot6_2:getProgress()
			slot10 = slot6_2:getConfig("target_num")

			setText(slot2:Find("description"), slot6_2:getConfig("desc"))
			setText(slot2:Find("progressText"), slot9 .. "/" .. slot10)
			setSlider(slot2:Find("progress"), 0, slot10, slot9)

			slot11 = slot2:Find("go_btn")
			slot12 = slot2:Find("get_btn")
			slot13 = slot2:Find("got_btn")
			slot14 = slot6_2:getTaskStatus()

			setActive(slot11, slot14 == 0)
			setActive(slot12, slot14 == 1)
			setActive(slot13, slot14 == 2)
			onButton(slot0_1, slot11, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot12, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_2)
			end, SFX_PANEL)
		end
	end)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			local slot4_2
			slot3 = slot0_1.config.front_drops[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)

			return
		end

		if slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("icon_mask"), slot1 < slot0_1.curDay)
		end
	end)
end

slot0.OnUpdateFlush = function(slot0)
	local slot1
	slot0.nday = slot0.linkActivity.data3
	slot1 = slot0.linkActivity:getConfig("config_client").story

	if checkExist(slot1, {
		slot0.nday
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot1[slot0.nday][1])
	end

	if slot0.stepText then
		setText(slot0.stepText, tostring(slot0.nday))
	end

	slot0.uilist:align(#slot0.taskGroup[slot0.nday])

	slot0.curDay = slot0.activity.data1

	slot0.itemList:align(slot0.Day)
end

slot0.OnDestroy = function(slot0)
end

return slot0
