local slot0, slot1_0
slot0 = class("PtTaskAwardWindow", import(".TaskAwardWindow"))

slot1_0 = function(slot0_1)
	local slot6, slot9, slot10, slot1_1, slot2_1, slot3_1, slot4_1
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

	if not slot4_1 then
		slot6 = slot0_1.tasklist[math.min(slot0_1.index, #slot0_1.tasklist)]

		if slot6 then
			slot4_1 = slot6
		end
	end

	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot8
		if slot0 == UIItemList.EventUpdate then
			local slot7_2
			slot3 = slot1_1[slot1 + 1]
			slot4 = slot3_1:getTaskById(slot3)
			slot4 = slot4 or slot3_1:getFinishTaskById(slot3) or Task.New({
				id = slot3
			})
			slot5 = GetPerceptualSize(slot0_1.resTitle)

			if slot5 > 15 then
				GetComponent(slot2:Find("target/Text"), typeof(Text)).fontSize = 26
				GetComponent(slot2:Find("target/title"), typeof(Text)).fontSize = 26
			elseif slot5 > 12 then
				GetComponent(slot2:Find("target/Text"), typeof(Text)).fontSize = 28
				GetComponent(slot2:Find("target/title"), typeof(Text)).fontSize = 28
			elseif slot5 > 10 then
				GetComponent(slot2:Find("target/Text"), typeof(Text)).fontSize = 30
				GetComponent(slot2:Find("target/title"), typeof(Text)).fontSize = 30
			else
				GetComponent(slot2:Find("target/Text"), typeof(Text)).fontSize = 32
				GetComponent(slot2:Find("target/title"), typeof(Text)).fontSize = 32
			end

			setText(slot2:Find("title/Text"), "PHASE " .. slot2_1(slot3))
			setText(slot2:Find("target/Text"), slot4:getConfig("target_num"))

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

			setText(slot2:Find("target/title"), slot0_1.resTitle)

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
	local slot3
	slot0.tasklist = slot1.tasklist
	slot0.ptId = slot1.ptId
	slot0.totalPt = slot1.totalPt
	slot0.index = slot1.index or 1
	slot0.resIcon = nil
	slot3 = i18n("target_get_tip")
	slot0.cntTitle = i18n("pt_total_count", "")
	slot0.resTitle = slot3
	slot0.cntTitle = string.gsub(slot0.cntTitle, "：", "")

	slot0:updateResIcon(slot1.ptId)
	slot1_0(slot0)

	slot0.totalTxt.text = slot0.totalPt
	slot0.totalTitleTxt.text = slot0.cntTitle

	Canvas.ForceUpdateCanvases()
	setActive(slot0._tf, true)
end

return slot0
