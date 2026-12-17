local slot0, slot1_0
slot0 = class("TaskAwardWindow", import(".PtAwardWindow"))

slot1_0 = function(slot0_1)
	local slot9, slot10, slot1_1, slot2_1, slot3_1, slot4_1
	slot1_1 = _.flatten(slot0_1.tasklist)

	slot2_1 = function(slot0)
		for slot4, slot5 in ipairs(slot0_1.tasklist) do
			if type(slot5) == "table" then
				for slot9, slot10 in ipairs(slot5) do
					if slot10 == slot0 then
						return slot4
					end
				end
			elseif slot0 == slot5 then
				return slot4
			end
		end
	end

	slot3_1 = getProxy(TaskProxy)
	slot4_1 = nil

	for slot8 = #slot1_1, 1, -1 do
		slot9 = slot1_1[slot8]
		slot10 = slot3_1:getFinishTaskById(slot9)

		if slot10 and slot10:isReceive() then
			slot4_1 = slot9
		end
	end

	slot4_1 = slot4_1 or slot1_1[(slot0_1.index - 1) * 2 + 1]

	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot8
		if slot0 == UIItemList.EventUpdate then
			local slot7_2
			slot3 = slot1_1[slot1 + 1]
			slot4 = slot3_1:getTaskById(slot3)
			slot4 = slot4 or slot3_1:getFinishTaskById(slot3) or Task.New({
				id = slot3
			})
			slot5 = GetPerceptualSize(slot4:getConfig("name"))

			setText(slot2:Find("title/Text"), "PHASE " .. slot2_1(slot3))
			setText(slot2:Find("target/title"), slot4:getConfig("name"))
			setText(slot2:Find("target/Text"), "")

			if slot2:Find("target/icon") then
				if slot0_1.resIcon == "" then
					slot0_1.resIcon = nil
				end

				if slot0_1.resIcon then
					LoadImageSpriteAsync(slot0_1.resIcon, "", slot2:Find("target/icon"), false)
				end

				setActive(slot2:Find("target/icon"), slot0_1.resIcon)
				setActive(slot2:Find("target/mark"), slot0_1.resIcon)
			end

			slot6 = slot4:getConfig("award_display")[1]
			slot7_2 = {
				type = slot6[1],
				id = slot6[2],
				count = slot6[3]
			}

			updateDrop(slot2:Find("award"), slot7_2)
			onButton(slot0_1.binder, slot2:Find("award"), function ()
				slot0_1.binder:emit(BaseUI.ON_DROP, slot7_2)
			end, SFX_PANEL)

			slot8 = slot4_1

			setActive(slot2:Find("award/mask"), slot4:isReceive() or slot8 and slot3 < slot4_1)
		end
	end)
	slot0_1.UIlist:align(#slot1_1)
end

slot0.Show = function(slot0, slot1)
	slot0.tasklist = slot1.tasklist
	slot0.ptDrop = slot1.ptDrop
	slot0.totalPt = slot1.totalPt
	slot0.index = slot1.index or 1
	slot0.blur = slot1.blur

	slot0:updateResIcon(slot1.ptDrop, slot1.type)
	slot1_0(slot0)

	slot0.totalTxt.text = slot0.totalPt
	slot0.totalTitleTxt.text = i18n("award_window_pt_title")

	setActive(slot0._tf, true)

	if slot0.blur then
		pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	end
end

return slot0
