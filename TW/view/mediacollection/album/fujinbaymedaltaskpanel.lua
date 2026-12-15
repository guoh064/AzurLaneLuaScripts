slot0 = class("FujinBayMedalTaskPanel", import(".MedalTaskPanel"))

slot0.UpdateList = function(slot0_1, slot1_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot18, slot19
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]
			slot4 = slot2:Find("frame/slider"):GetComponent(typeof(Slider))
			slot5 = slot2:Find("frame/progress")
			slot6 = slot2:Find("frame/progress_1")
			slot7 = slot2:Find("frame/awards")
			slot9 = slot2:Find("frame/get_btn")
			slot10 = slot2:Find("frame/got_btn")
			slot11 = slot2:Find("frame/go_btn")

			setText(slot2:Find("frame/desc"), slot3_2:getConfig("desc"))

			slot12, slot13 = slot0_1:getTaskProgress(slot3_2)
			slot14, slot15 = slot0_1:getTaskTarget(slot3_2)
			slot4.value = slot12 / slot14

			setText(slot5, slot13)
			setText(slot6, "/" .. slot15)

			slot18 = slot5:GetComponent(typeof(Text)).preferredWidth
			slot19 = slot6:GetComponent(typeof(Text)).preferredWidth
			slot5.sizeDelta = Vector2(slot18, slot5.sizeDelta.y)
			slot6.sizeDelta = Vector2(slot19, slot6.sizeDelta.y)
			slot5.anchoredPosition = Vector2(slot6.anchoredPosition.x - slot19 * slot6.pivot.x - slot18 * (1 - slot5.pivot.x), slot5.anchoredPosition.y)

			slot0_1:updateAwards(slot3_2:getConfig("award_display"), slot7, slot7:GetChild(0))
			setActive(slot10, slot3_2:getTaskStatus() == 2)
			setActive(slot9, slot3_2:getTaskStatus() == 1)
			setActive(slot11, slot3_2:getTaskStatus() == 0)
			onButton(slot0_1, slot11, function ()
				slot0_1._parent:emit(MedalAlbumTemplateMediator.ON_TASK_GO, slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot9, function ()
				slot0_1._parent:emit(MedalAlbumTemplateMediator.ON_TASK_SUBMIT, slot3_2)
			end, SFX_PANEL)
		end
	end)
	slot0_1.UIlist:align(#slot1_1)

	if slot0_1._parent.TASK_ANIM and slot0_1._parent.TASK_ENTER_ANIM_Time and slot0_1._parent.TASK_Time then
		local slot2_1
		slot2_1 = findTF(slot0_1._tf, "panel/list").transform.childCount

		onDelayTick(function ()
			for slot3 = 0, slot2_1 - 1 do
				local slot4_2
				slot4_2 = findTF(slot0_1._tf, "panel/list")
				slot4_2 = slot4_2:GetChild(slot3)

				onDelayTick(function ()
					if slot0_1._parent.exited then
						return
					end

					quickPlayAnimation(slot4_2, slot0_1._parent.TASK_ANIM)
				end, slot0_1._parent.TASK_Time * (slot3 + 1))
			end
		end, slot0_1._parent.TASK_ENTER_ANIM_Time)
	end
end

return slot0
