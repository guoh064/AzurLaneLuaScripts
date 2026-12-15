slot0 = class("TianqiongMedalTaskPanel")

slot0.Ctor = function(slot0_1, slot1, slot2)
	slot0_1._go = slot1
	slot0_1._tf = slot1.transform
	slot0_1._parent = slot2

	pg.DelegateInfo.New(slot0_1)

	slot0_1._mask = findTF(slot0_1._tf, "mask")
	slot0_1._backBtn = findTF(slot0_1._tf, "btnBack")
	slot0_1.UIlist = UIItemList.New(findTF(slot0_1._tf, "panel/list"), findTF(slot0_1._tf, "panel/list/Tasktpl"))

	onButton(slot0_1, slot0_1._mask, function ()
		if slot0_1._parent.TASK_CLOSE_ANIM and slot0_1._parent.TASK_CLOSE_ANIM_Time then
			quickPlayAnimation(slot0_1._go, slot0_1._parent.TASK_CLOSE_ANIM)
			onDelayTick(function ()
				slot0_1:SetActive(false)
			end, slot0_1._parent.TASK_CLOSE_ANIM_Time)
		else
			slot0_1:SetActive(false)
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._backBtn, function ()
		if slot0_1._parent.TASK_CLOSE_ANIM and slot0_1._parent.TASK_CLOSE_ANIM_Time then
			quickPlayAnimation(slot0_1._go, slot0_1._parent.TASK_CLOSE_ANIM)
			onDelayTick(function ()
				slot0_1:SetActive(false)
			end, slot0_1._parent.TASK_CLOSE_ANIM_Time)
		else
			slot0_1:SetActive(false)
		end
	end, SFX_CANCEL)
end

slot0.SetMedalGroup = function(slot0, slot1)
	slot0._medalGroup = slot1
	slot0._taskList = {}

	for slot6, slot7 in ipairs(slot0._medalGroup:GetMedalGroupActivityConfig()[3]) do
		table.insert(slot0._taskList, getProxy(TaskProxy):getTaskById(slot7) or getProxy(TaskProxy):getFinishTaskById(slot7))
	end
end

slot0.ShowMedalTask = function(slot0)
	Canvas.ForceUpdateCanvases()
	slot0:sort(slot0._taskList)
	slot0:UpdateList(slot0._taskList)
end

slot0.getTaskProgress = function(slot0, slot1)
	return slot1:getProgress(), tostring(slot1:getProgress())
end

slot0.getTaskTarget = function(slot0, slot1)
	return slot1:getConfig("target_num"), tostring(slot1:getConfig("target_num"))
end

slot0.UpdateList = function(slot0_1, slot1_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot12, slot13, slot14, slot15, slot16
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1 + 1]
			slot4 = slot2:Find("frame/progressContent")
			slot5 = slot2:Find("frame/slider"):GetComponent(typeof(Slider))
			slot6 = slot2:Find("frame/progressContent/progress")
			slot7 = slot2:Find("frame/progressContent/progress_1")
			slot8 = slot2:Find("frame/awards")
			slot10 = slot2:Find("frame/get_btn")
			slot11 = slot2:Find("frame/got_btn")
			slot12 = slot2:Find("frame/go_btn")

			setText(slot2:Find("frame/desc"), slot3_2:getConfig("desc"))

			slot13, slot14 = slot0_1:getTaskProgress(slot3_2)
			slot15, slot16 = slot0_1:getTaskTarget(slot3_2)
			slot5.value = slot13 / slot15

			setText(slot7, slot14 .. "/" .. slot16)
			slot0_1:updateAwards(slot3_2:getConfig("award_display"), slot8, slot8:GetChild(0))
			setActive(slot11, slot3_2:getTaskStatus() == 2)
			setActive(slot10, slot3_2:getTaskStatus() == 1)
			setActive(slot12, slot3_2:getTaskStatus() == 0)
			onButton(slot0_1, slot12, function ()
				slot0_1._parent:emit(MedalAlbumTemplateMediator.ON_TASK_GO, slot3_2)
			end, SFX_PANEL)
			onButton(slot0_1, slot10, function ()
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

slot0.updateAwards = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot10, slot11, slot12
	slot4 = _.slice(slot1, 1, 3)
	slot5 = slot2.childCount

	for slot9 = slot5, #slot4 - 1 do
		cloneTplTo(slot3, slot2)
	end

	slot5 = slot2.childCount

	for slot9 = 1, slot5 do
		slot10 = slot2:GetChild(slot9 - 1)
		slot11 = slot9 <= #slot4

		setActive(slot10, slot11)

		if slot11 then
			local slot13_1
			slot12 = slot4[slot9]
			slot13_1 = {
				type = slot12[1],
				id = slot12[2],
				count = slot12[3]
			}

			updateDrop(findTF(slot10, "mask"), slot13_1)

			if slot13_1.type == DROP_TYPE_EQUIPMENT_SKIN then
				setActive(findTF(slot10, "specialFrame"), true)
			else
				setActive(findTF(slot10, "specialFrame"), false)
			end

			onButton(slot0_1, slot10, function ()
				slot0_1._parent:emit(BaseUI.ON_DROP, slot13_1)
			end, SFX_PANEL)
		end
	end
end

slot0.sort = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 1 then
			table.insert(slot2, slot7)
		end
	end

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 0 then
			table.insert(slot2, slot7)
		end
	end

	for slot6, slot7 in pairs(slot1) do
		if slot7:getTaskStatus() == 2 then
			table.insert(slot2, slot7)
		end
	end

	slot0._taskList = slot2
end

slot0.SetActive = function(slot0, slot1)
	SetActive(slot0._go, slot1)

	slot0._active = slot1

	if slot1 then
		pg.UIMgr.GetInstance():BlurPanel(slot0._go)
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._go, slot0._parent._tf)

		if slot0._parent.TASK_ANIM and slot0._parent.TASK_ENTER_ANIM_Time and slot0._parent.TASK_Time then
			for slot6 = 0, findTF(slot0._tf, "panel/list").transform.childCount - 1 do
				setCanvasGroupAlpha(findTF(slot0._tf, "panel/list"):GetChild(slot6), 0)
			end
		end
	end
end

slot0.IsActive = function(slot0)
	return slot0._active
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
