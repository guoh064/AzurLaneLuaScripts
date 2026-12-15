local slot0_0
slot0_0 = class("I56SkinPage", import(".TemplatePage.SkinTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	local slot1
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot7, slot9, slot10, slot13, slot14, slot15, slot16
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

			setText(slot2:Find("description"), slot6_2:getConfig("desc") .. " " .. ("(" .. slot9 .. "/" .. slot10 .. ")"))
			setSlider(slot2:Find("progress"), 0, slot10, slot9)

			slot13 = slot2:Find("go_btn")
			slot14 = slot2:Find("get_btn")
			slot15 = slot2:Find("got_btn")
			slot16 = slot6_2:getTaskStatus()

			setActive(slot13, slot16 == 0)
			setActive(slot14, slot16 == 1)
			setActive(slot15, slot16 == 2)
			onButton(slot0_1, slot13, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_GO, slot6_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot14, function ()
				slot0_1:emit(ActivityMediator.ON_TASK_SUBMIT, slot6_2)
			end, SFX_PANEL)
		end
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.dayTF, slot0.nday .. " " .. #slot0.taskGroup)
	eachChild(slot0.items, function (slot0)
		local slot1
		slot1 = slot0:Find("get_btn")
		slot2 = slot0:Find("got_btn")
		slot3 = isActive(slot2)

		setButtonEnabled(slot2, false)
		setButtonEnabled(slot1, not slot3)

		if slot3 then
			setActive(slot1, true)
		end
	end)
end

return slot0_0
