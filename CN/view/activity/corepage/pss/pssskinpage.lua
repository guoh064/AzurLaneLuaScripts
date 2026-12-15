local slot0_0
slot0_0 = class("PSSSkinPage", import("view.activity.CorePage.CoreLoginTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
end

slot0_0.UpdateTask = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot8, slot9, slot10, slot11, slot12, slot13, slot6_1, slot7_1
	slot4 = slot2:Find("item")
	slot5 = slot0_1.taskGroup[slot0_1.nday][slot1 + 1]
	slot6_1 = slot0_1.taskProxy:getTaskById(slot5)
	slot6_1 = slot6_1 or slot0_1.taskProxy:getFinishTaskById(slot5)

	assert(slot6_1, "without this task by id: " .. slot5)

	slot7_1 = Drop.Create(slot6_1:getConfig("award_display")[1])

	updateDrop(slot4, slot7_1)
	onButton(slot0_1, slot4, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot7_1)
	end, SFX_PANEL)

	slot8 = slot6_1:getProgress()
	slot9 = slot6_1:getConfig("target_num")

	setText(slot2:Find("description"), slot6_1:getConfig("desc"))
	setText(slot2:Find("progressText"), slot8)
	setText(slot2:Find("progressText_1"), "/" .. slot9)
	setSlider(slot2:Find("progress"), 0, slot9, slot8)

	slot10 = slot2:Find("go_btn")
	slot11 = slot2:Find("get_btn")
	slot12 = slot2:Find("got_btn")

	setText(slot2:Find("go_btn/Text"), i18n("island_word_go"))
	setText(slot2:Find("get_btn/Text"), i18n("handbook_research_final_task_btn_claim"))
	setText(slot2:Find("got_btn/Text"), i18n("handbook_research_final_task_btn_finished"))

	slot13 = slot6_1:getTaskStatus()

	setActive(slot10, slot13 == 0)
	setActive(slot11, slot13 == 1)
	setActive(slot12, slot13 == 2)
	onButton(slot0_1, slot10, function ()
		slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_1)
	end, SFX_PANEL)
	onButton(slot0_1, slot11, function ()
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
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_1)
		end)
	end, SFX_PANEL)
end

return slot0_0
