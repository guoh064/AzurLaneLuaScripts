local slot0, slot1_0
slot0 = class("ReturnerAwardWindow", import(".PtAwardWindow"))

slot1_0 = function(slot0_1, slot1_1, slot2_1, slot3_1)
	slot0_1.UIlist:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot1_1[slot1 + 1]
			slot4 = slot2_1[slot1 + 1]
			slot0_1.resTitle = string.gsub(slot0_1.resTitle, "：", "")

			setText(slot2:Find("title/Text"), "PHASE " .. slot1 + 1)
			setText(slot2:Find("target/Text"), slot4)
			setText(slot2:Find("target/title"), slot0_1.resTitle)

			slot5_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2:Find("award"), slot5_2, {
				hideName = true
			})
			onButton(slot0_1.binder, slot2:Find("award"), function ()
				slot0_1.binder:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
			setActive(slot2:Find("award/mask"), table.contains(slot3_1, slot4))

			if slot2:Find("target/icon") and slot0_1.resIcon and slot0_1.resIcon ~= "" then
				setActive(slot2:Find("target/icon"), true)
				LoadImageSpriteAsync(slot0_1.resIcon, "", slot2:Find("target/icon"), false)
			else
				setActive(slot2:Find("target/icon"), false)
			end
		end
	end)
	slot0_1.UIlist:align(#slot1_1)
end

slot0.Show = function(slot0, slot1)
	local slot7, slot8
	slot0.blur = slot1.blur
	slot7 = slot1.ptDrop:getName()
	slot8 = i18n("pt_count", slot7)
	slot0.cntTitle = i18n("pt_total_count", slot7)
	slot0.resTitle = slot8
	slot0.cntTitle = string.gsub(slot0.cntTitle, "：", "")

	slot0:updateResIcon(slot1.ptDrop, slot1.type)
	slot1_0(slot0, slot1.dropList, slot1.targets, slot1.fetchList)

	slot0.totalTxt.text = slot1.count
	slot0.totalTitleTxt.text = slot0.cntTitle

	setActive(slot0._tf, true)

	if slot0.blur then
		pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	end
end

return slot0
