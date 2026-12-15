local slot0_0
slot0_0 = class("TaskPtAwardWindow", import("..activity.Panels.PtAwardWindow"))

slot0_0.UpdateList = function(slot0_1, slot1_1, slot2_1, slot3_1)
	assert(#slot1_1 == #slot2_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			slot0_1:UpdateDrop(slot2:Find("award"), slot3[1])
			slot0_1:UpdateDrop(slot2:Find("award1"), slot3[2])
			setText(slot2:Find("title/Text"), "PHASE " .. slot1 + 1)
			setText(slot2:Find("target/Text"), slot2_1[slot1 + 1])
			setText(slot2:Find("target/title"), slot0_1.resTitle)
			setActive(slot2:Find("award/mask"), slot1 + 1 <= slot3_1)
			setActive(slot2:Find("award1/mask"), slot1 + 1 <= slot3_1)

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
		end
	end)
	slot0_1.UIlist:align(#slot1_1)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0, slot1)
	setActive(slot0.getBtn, false)
end

slot0_0.UpdateDrop = function(slot0_1, slot1, slot2)
	if slot2 then
		local slot3_1
		setActive(slot1, true)

		slot3_1 = {
			type = slot2[1],
			id = slot2[2],
			count = slot2[3]
		}

		updateDrop(slot1, slot3_1, {
			hideName = true
		})
		onButton(slot0_1.binder, slot1, function ()
			slot0_1.binder:emit(BaseUI.ON_DROP, slot3_1)
		end, SFX_PANEL)

		return
	end

	setActive(slot1, false)
end

return slot0_0
