local slot0_0
slot0_0 = class("Chuixue7daySkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.step_txt = slot0.bg:Find("step_text")
end

slot0_0.OnFirstFlush = function(slot0_1)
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
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.step_txt, setColorStr(slot0.nday, "#89FF59FF") .. "/" .. #slot0.taskGroup)
end

return slot0_0
