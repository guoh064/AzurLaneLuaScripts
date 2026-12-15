slot0 = class("ShioSkinRePage", import(".TemplatePage.SkinTemplatePage"))

slot0.OnInit = function(slot0)
	slot0.bg = slot0._tf:Find("AD")
	slot0.dayTF = slot0.bg:Find("day")
	slot0.item1TF = slot0.bg:Find("item1")
	slot1 = slot0.bg
	slot0.item2TF = slot1:Find("item2")
	slot0.itemTFList = {
		slot0.item1TF,
		slot0.item2TF
	}
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0_1)
	local slot1, slot2, slot7, slot8, slot9, slot10, slot12, slot14, slot15, slot16, slot17, slot18, slot19
	slot0_1.nday = slot0_1.activity.data3
	slot1 = #slot0_1.activity:getConfig("config_data")

	if slot0_1.dayTF then
		setText(slot0_1.dayTF, slot0_1.nday .. " / " .. slot1)
	end

	slot2 = slot0_1.activity:getConfig("config_client").story

	if checkExist(slot2, {
		slot0_1.nday
	}, {
		1
	}) then
		pg.NewStoryMgr.GetInstance():Play(slot2[slot0_1.nday][1])
	end

	for slot6 = 1, 2 do
		local slot11_1, slot13_1
		slot7 = slot0_1.itemTFList[slot6]
		slot8 = slot6
		slot9 = slot7:Find("item")
		slot10 = slot0_1.taskGroup[slot0_1.nday][slot6]
		slot11_1 = slot0_1.taskProxy:getTaskById(slot10)
		slot11_1 = slot11_1 or slot0_1.taskProxy:getFinishTaskById(slot10)

		assert(slot11_1, "without this task by id: " .. slot10)

		slot12 = slot11_1:getConfig("award_display")[1]
		slot13_1 = {
			type = slot12[1],
			id = slot12[2],
			count = slot12[3]
		}

		updateDrop(slot9, slot13_1)
		onButton(slot0_1, slot9, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot13_1)
		end, SFX_PANEL)

		slot14 = slot11_1:getProgress()
		slot15 = slot11_1:getConfig("target_num")

		setText(slot7:Find("description"), slot11_1:getConfig("desc"))
		setText(slot7:Find("progressText"), slot14 .. "/" .. slot15)
		setSlider(slot7:Find("progress"), 0, slot15, slot14)

		slot16 = slot7:Find("go_btn")
		slot17 = slot7:Find("get_btn")
		slot18 = slot7:Find("got_btn")
		slot19 = slot11_1:getTaskStatus()

		setActive(slot16, slot19 == 0)
		setActive(slot17, slot19 == 1)
		setActive(slot18, slot19 == 2)
		onButton(slot0_1, slot16, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_GO, slot11_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot17, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot11_1)
		end, SFX_PANEL)
	end
end

slot0.OnDestroy = function(slot0)
end

return slot0
