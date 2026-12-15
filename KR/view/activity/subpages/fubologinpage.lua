slot0 = class("FuboLoginPage", import(".TemplatePage.LoginTemplatePage"))

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.item, false)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot6
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot5_2 = Drop.Create(slot0_1.config.front_drops[slot1 + 1])

			updateDrop(slot2:Find("container/item"), slot5_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)

			slot6 = slot2:Find("got")
			slot2:Find("container"):GetComponent(typeof(CanvasGroup)).alpha = slot1 < slot0_1.nday and 0.5 or 1

			setActive(slot6, slot1 < slot0_1.nday)
		end
	end)
end

return slot0
