slot0 = class("MikasaRepairePage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0)
	slot0.layer = slot0._tf:Find("layer")
end

slot0.OnFirstFlush = function(slot0)
end

slot0.OnUpdateFlush = function(slot0)
	slot0:update_task_list_mikasa_museum(slot0.activity, slot0.layer, 1)
end

slot0.update_task_list_mikasa_museum = function(slot0_1, slot1, slot2, slot3)
	local slot5, slot7, slot8, slot10, slot11, slot12, slot14, slot20, slot22, slot23, slot4_1, slot6_1, slot13_1, slot15_1
	slot4_1 = getProxy(TaskProxy)
	slot5 = slot1:getConfig("config_data")
	slot6_1 = getProxy(ActivityProxy)
	slot7 = slot2:Find("AD")
	slot8 = slot2:Find("item")

	onButton(slot0_1, slot8:Find("helpBtn"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.word_museum_help.tip
		})
	end, SFX_PANEL)

	slot10, slot11, slot12 = nil
	slot13_1 = {}
	slot14, slot15_1 = nil

	for slot19_1 = 1, 4 do
		slot23 = slot19_1
		slot10 = slot8:Find("Panel/layout_layer/repair_panel" .. slot23 .. "/Panel")
		slot12 = slot10:Find("btn_repair")
		slot13_1[slot19_1] = nil

		for slot23 = 1, 4 do
			slot11 = slot10:Find("repair" .. slot23)
			slot14 = slot5[(slot19_1 - 1) * 4 + slot23]

			print(tostring(slot14))
			slot0_1:set_mikasa_btn(slot14, slot11, slot23 == 1 and 0 or slot5[(slot19_1 - 1) * 4 + slot23 - 1], slot23 >= 4)

			if not slot13_1[slot19_1] then
				slot13_1[slot19_1] = slot4_1:getTaskById(slot14) and slot14 or nil
			end
		end

		slot14 = slot5[(slot19_1 - 1) * 4 + 1]
		slot15_1 = slot4_1:getTaskById(slot14) or slot4_1:getFinishTaskById(slot14)

		setActive(slot10:Find("line1/unselected"), not slot15_1:isReceive())
		setActive(slot10:Find("line1/selected"), slot15_1:isReceive())

		slot14 = slot5[(slot19_1 - 1) * 4 + 2]
		slot15_1 = slot4_1:getTaskById(slot14) or slot4_1:getFinishTaskById(slot14)

		setActive(slot10:Find("line2/unselected"), not slot15_1:isReceive())
		setActive(slot10:Find("line2/selected"), slot15_1:isReceive())

		slot14 = slot5[(slot19_1 - 1) * 4 + 3]
		slot15_1 = slot4_1:getTaskById(slot14) or slot4_1:getFinishTaskById(slot14)

		setActive(slot10:Find("to_award/unselected"), not slot15_1:isReceive())
		setActive(slot10:Find("to_award/selected"), slot15_1:isReceive())

		slot14 = slot5[slot19_1 * 4]
		slot15_1 = slot4_1:getTaskById(slot14) or slot4_1:getFinishTaskById(slot14)
		slot12:GetComponent(typeof(Image)).enabled = not slot15_1:isFinish()

		setActive(slot12:Find("get"), slot15_1:isFinish() and not slot15_1:isReceive())
		setActive(slot12:Find("got"), slot15_1:isReceive())
		onButton(slot0_1, slot12, function ()
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot4_1:getTaskById(slot13_1[slot19_1]))
		end, SFX_PANEL)
		setActive(slot10:Find("gear"), not slot15_1:isFinish())

		if not slot15_1:isFinish() then
			slot20 = slot4_1:getTaskById(slot13_1[slot19_1])

			setText(slot10:Find("gear/test_bg/Text"), slot6_1:getVirtualItemNumber(tonumber(slot20:getConfig("target_id"))) .. "/" .. slot20:getConfig("target_num"))
		end

		slot14 = slot13_1[slot19_1]

		if slot14 then
			slot22 = slot14

			if not slot4_1:getTaskById(slot22) then
				slot22 = slot14

				if not slot4_1:getFinishTaskById(slot22) then
					slot15_1 = nil
				end
			end
		end

		setButtonEnabled(slot12, slot15_1 and slot15_1:isFinish())

		slot22 = slot12

		setActive(slot12.Find(slot22, "mask"), slot15_1 and slot15_1:isFinish())
	end

	slot12 = slot8:Find("btn_main")
	slot14 = slot5[#slot5]
	slot15_1 = slot4_1:getTaskById(slot14) or slot4_1:getFinishTaskById(slot14)
	slot12:GetComponent(typeof(Image)).enabled = not slot15_1:isFinish()

	setActive(slot12:Find("get"), slot15_1:isFinish() and not slot15_1:isReceive())
	setActive(slot12:Find("got"), slot15_1:isReceive())
	onButton(slot0_1, slot12, function ()
		local slot0, slot1
		if not slot15_1:isFinish() then
			slot0 = slot6_1:getActivityById(ActivityConst.MIKASA_DAILY_TASK_ACTIVITY)
			slot1 = pg.TimeMgr.GetInstance()

			if _.all(_.flatten({
				slot0:getConfig("config_data")[math.clamp(slot1:DiffDay(slot0.data1, slot1:GetServerTime()) + 1, 1, #slot0:getConfig("config_data"))]
			}), function (slot0)
				return slot4_1:getFinishTaskById(slot0) ~= nil
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("word_museum_1"))
			else
				slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
					page = "activity"
				})
			end
		else
			slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot15_1)
		end
	end, SFX_PANEL)
	setButtonEnabled(slot12, not slot15_1:isReceive())
	slot0_1:set_mikasa_btn(slot14, slot8:Find("repair_main"), 0, true, slot1:getConfig("config_client").story)

	for slot19 = 1, 4 do
		setActive(slot8:Find("repair_phase/point" .. slot19), slot19 <= slot15_1:getProgress())

		if slot19 > 1 then
			setActive(slot8:Find("repair_phase/line" .. slot19 - 1), slot19 <= slot15_1:getProgress())
		end
	end

	setText(slot8:Find("repair_phase/Text"), slot15_1:getProgress() .. "/4")
end

slot0.set_mikasa_btn = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot6 = getProxy(TaskProxy)
	slot7 = slot6:getTaskById(slot1)
	slot7 = slot7 or slot6:getFinishTaskById(slot1)
	slot8 = slot2:Find("award")
	slot9 = slot2:Find("face")

	if slot4 then
		local slot12_1
		setActive(slot8, true)
		setActive(slot9, false)

		slot11 = pg.task_data_template[slot1].award_display[1]
		slot12_1 = {
			type = slot11[1],
			id = slot11[2],
			count = slot11[3]
		}

		setActive(slot8, slot11)
		updateDrop(slot8, slot12_1)
		onButton(slot0_1, slot8, function ()
			slot0_1:emit(BaseUI.ON_DROP, slot12_1)
		end, SFX_PANEL)
		setActive(slot8:Find("mask"), slot7:isReceive())
		setActive(slot8:Find("black_block"), slot7:isReceive())
		setActive(slot2:Find("Text"), false)
	else
		setActive(slot8, false)
		setActive(slot9, true)

		slot10 = setActive
		slot11 = slot9:Find("bg_select")
		slot12 = slot3 == 0 or slot6:getFinishTaskById(slot3)

		slot10(slot11, slot12)
		setActive(slot9:Find("mask"), slot6:getFinishTaskById(slot1))
		setActive(slot9:Find("black_block"), slot6:getFinishTaskById(slot1))
	end

	if slot7:getConfig("sub_type") == 90 and slot5 then
		for slot13, slot14 in ipairs(slot5) do
			if slot14[1] == slot1 and slot14[2] == slot7:getProgress() and not pg.NewStoryMgr.GetInstance():IsPlayed(slot14[3]) then
				pg.NewStoryMgr.GetInstance():Play(slot14[3])

				break
			end
		end
	end
end

return slot0
