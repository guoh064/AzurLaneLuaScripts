slot0 = class("USChristmas2024Page", import("view.base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.item = slot0.bg:Find("item")
	slot0.items = slot0.bg:Find("items")
	slot0.uilist = UIItemList.New(slot0.items, slot0.item)
	slot0.awardNum = slot0.bg:Find("awardNum")
	slot0.linkBtn = slot0.bg:Find("linkBtn")

	setActive(slot0.item, false)
end

slot0.OnDataSetting = function(slot0)
	slot0.nday = 0
	slot0.activityTaskProxy = getProxy(ActivityTaskProxy)
	slot0.taskGroup = slot0.activity:getConfig("config_data")
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateTask(slot1, slot2)
		end
	end)
end

slot0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot8, slot9, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot5_1, slot6_1, slot10_1
	slot4 = slot2:Find("item")
	slot5_1 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot6_1 = nil
	slot8 = slot0_1.activityTaskProxy:getFinishTaskById(slot0_1.activity.id)
	slot9 = false

	for slot13, slot14 in ipairs(slot0_1.activityTaskProxy:getTaskById(slot0_1.activity.id)) do
		if slot14.id == slot5_1 then
			slot6_1 = slot14

			break
		end
	end

	if not slot6_1 then
		for slot13, slot14 in ipairs(slot8) do
			if slot14.id == slot5_1 then
				slot6_1 = slot14
				slot9 = true

				break
			end
		end
	end

	assert(slot6_1, "without this task by id: " .. slot5_1)

	slot10_1 = Drop.Create(slot6_1:getConfig("award_display")[1])

	updateDrop(slot4, slot10_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot10_1)
	end, SFX_PANEL)

	slot11 = slot6_1:getProgress()
	slot12 = slot6_1:getConfig("target_num")

	setText(slot2:Find("description"), slot6_1:getConfig("desc"))

	slot13, slot14 = slot0_1:GetProgressColor()

	setText(slot2:Find("progressText"), (slot13 and setColorStr(slot11, slot13) or slot11) .. (slot14 and setColorStr("/" .. slot12, slot14) or "/" .. slot12))
	setSlider(slot2:Find("progress"), 0, slot12, slot11)

	slot15 = slot2:Find("go_btn")
	slot16 = slot2:Find("get_btn")
	slot17 = slot2:Find("got_btn")
	slot18 = slot6_1:getTaskStatus()

	setActive(slot15, not slot9 and slot18 == 0)
	setActive(slot16, not slot9 and slot18 == 1)
	setActive(slot17, slot9)
	onButton(slot0_1, slot15, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot16, function ()
		local slot0, slot3, slot6, slot7_2
		slot0 = {}
		slot3 = getProxy(PlayerProxy):getRawData()
		slot6, slot7_2 = Task.StaticJudgeOverflow(slot3.gold, slot3.oil, LOCK_UR_SHIP and 0 or getProxy(BagProxy):GetLimitCntById(pg.gameset.urpt_chapter_max.description[1]), true, true, slot6_1:getConfig("award_display"))

		if slot6 then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					type = MSGBOX_TYPE_ITEM_BOX,
					content = i18n("award_max_warning"),
					items = slot7_2,
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot0, function ()
			slot0_1:emit(ActivityMediator.ON_ACTIVITY_TASK_SUBMIT, {
				activityId = slot0_1.activity.id,
				id = slot5_1
			})
		end)
	end, SFX_PANEL)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot3
	slot0_1.nday = slot0_1.activity:GetCurrentDay()
	slot1 = 0
	slot3 = getProxy(ActivityProxy):getActivityById(slot0_1.activity:getConfig("config_client").link_act_id)

	if slot3 then
		slot1 = slot3.data1
	end

	setText(slot0_1.awardNum, slot1)
	onButton(slot0_1, slot0_1.linkBtn, function ()
		Application.OpenURL(slot0_1.activity:getConfig("config_client").url)
	end, SFX_PANEL)
	slot0_1.uilist:align(#slot0_1.taskGroup[slot0_1.nday])
end

slot0.OnDestroy = function(slot0)
	eachChild(slot0.items, function (slot0)
		Destroy(slot0)
	end)
end

slot0.GetProgressColor = function(slot0)
	return nil
end

return slot0
