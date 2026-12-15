slot0 = class("AnniversaryUSFiveLoginPage", import(".TemplatePage.LoginTemplatePage"))

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.item, false)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot7
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot3 = slot2:Find("item")
			slot4 = slot0_1.config.front_drops[slot1 + 1]
			slot5_2 = {
				type = slot4[1],
				id = slot4[2],
				count = slot4[3]
			}

			updateDrop(slot3, slot5_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
			setActive(slot2:Find("got"), slot1 < slot0_1.nday)

			slot7 = slot2:Find("day/Text")

			if not IsNil(slot7) then
				setText(slot7, slot1 < slot0_1.nday and i18n("word_status_inEventFinished") or i18n("which_day_2", slot1 + 1))
			end
		end
	end)
end

return slot0
