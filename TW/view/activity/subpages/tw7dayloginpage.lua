slot0 = class("TW7dayLoginPage", import(".TemplatePage.LoginTemplatePage"))

slot0.OnDataSetting = function(slot0)
	slot0.config = pg.activity_7_day_sign[slot0.activity:getConfig("config_id")]
	slot0.Day = 7
end

slot0.OnFirstFlush = function(slot0_1)
	local slot1
	setActive(slot0_1.item, false)

	slot1 = slot0_1.itemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot4
		if slot0 == UIItemList.EventInit then
			local slot5_2
			slot3 = slot0_1
			slot3 = slot3:findTF("item", slot2)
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

			return
		end

		if slot0 == UIItemList.EventUpdate then
			setActive(slot0_1:findTF("got", slot2), slot1 < slot0_1.nday)
		end
	end)
end

return slot0
