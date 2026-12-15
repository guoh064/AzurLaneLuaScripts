local slot0_0
slot0_0 = class("AnniversaryFiveLoginPage", import(".TemplatePage.LoginTemplatePage"))

slot0_0.OnFirstFlush = function(slot0_1)
	setActive(slot0_1.item, false)
	slot0_1.itemList:make(function (slot0, slot1, slot2)
		local slot3, slot4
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
		end
	end)
	setActive(slot0_1.bg:Find("btn_more"), PLATFORM_CODE == PLATFORM_CH and LuaHelper.GetCHPackageType() == PACKAGE_TYPE_BILI and pg.TimeMgr.GetInstance():inTime(slot0_1.activity:getConfig("config_client")[2]))
	onButton(slot0_1, slot0_1.bg:Find("btn_more"), function ()
		Application.OpenURL(slot0_1.activity:getConfig("config_client")[1])
	end, SFX_CONFIRM)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setText(slot0.bg:Find("Text"), slot0.nday .. "/" .. slot0.Day)
end

return slot0_0
