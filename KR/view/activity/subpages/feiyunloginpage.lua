slot0 = class("FeiyunLoginPage", import(".TemplatePage.LoginTemplatePage"))

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.item, false)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot5_2
			slot5_2 = Drop.Create(slot0_1.config.front_drops[slot1 + 1])

			updateDrop(slot2:Find("item"), slot5_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot5_2)
			end, SFX_PANEL)
			setActive(slot2:Find("got"), slot1 < slot0_1.nday)
		end
	end)
end

return slot0
