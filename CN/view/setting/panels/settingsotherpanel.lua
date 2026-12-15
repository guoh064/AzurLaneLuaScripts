local slot0_0
slot0_0 = class("SettingsOtherPanel", import(".SettingsBasePanel"))

slot0_0.GetUIName = function(slot0)
	return "SettingsOther"
end

slot0_0.GetTitle = function(slot0)
	return i18n("Settings_title_Other")
end

slot0_0.GetTitleEn = function(slot0)
	return "  / OTHER SETTINGS"
end

slot0_0.OnInit = function(slot0_1, ...)
	local slot1, slot2, slot3
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.uilist = UIItemList.New(slot2:Find("options"), slot3:Find("options/notify_tpl"))
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1 + 1, slot2)
		end
	end)
end

slot0_0.OnUpdate = function(slot0)
	slot0.list = slot0:GetList()

	slot0.uilist:align(#slot0.list)
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0_1.list[slot1]
	slot4 = slot2:Find("mask/Text")
	slot4 = slot4:GetComponent("ScrollText")

	slot4:SetText(slot3_1.title)
	onButton(slot0_1, slot2:Find("mask/Text"), function ()
		pg.m02:sendNotification(NewSettingsMediator.SHOW_DESC, slot3_1)
	end, SFX_PANEL)
	onToggle(slot0_1, slot2:Find("on"), function (slot0)
		slot0_1:OnItemSwitch(slot3_1, slot0)
		slot0_1:OnUpdateItem(slot3_1)
	end, SFX_UI_TAG, SFX_UI_CANCEL)

	if SettingsConst.GetConfigSettingsActivate(slot3_1.id) then
		triggerToggle(slot2:Find("on"), true)
	else
		triggerToggle(slot2:Find("off"), true)
	end

	slot0_1:OnUpdateItemWithTr(slot3_1, slot2)
end

slot0_0.OnItemSwitch = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	if slot2_1 == SettingsConst.GetConfigSettingsActivate(slot1_1.id) then
		return
	end

	slot3_1 = {}

	switch(slot1_1.id, {
		[SettingsConst.AutoFightBatterySaveMode] = function ()
			if slot2_1 and not pg.BrightnessMgr.GetInstance():IsPermissionGranted() then
				table.insert(slot3_1, function (slot0_3)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						content = i18n("words_autoFight_right"),
						onYes = function ()
							pg.BrightnessMgr.GetInstance():RequestPremission(function (slot0)
								if slot0 then
									slot0_3()
								else
									triggerToggle(slot0_1.uilist.container:GetChild(table.indexof(slot0_1.list, slot1_1) - 1):Find("off"), true)
								end
							end)
						end,
						onNo = function ()
							triggerToggle(slot0_1.uilist.container:GetChild(table.indexof(slot0_1.list, slot1_1) - 1):Find("off"), true)
						end
					})
				end)
			end
		end,
		[SettingsConst.AutoFightDownFrame] = function ()
			table.insert(slot3_1, function (slot0)
				if slot2_1 and not SettingsConst.GetConfigSettingsActivate(SettingsConst.AutoFightBatterySaveMode) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("words_autoFight_tips"))
					triggerToggle(slot0_1.uilist.container:GetChild(table.indexof(slot0_1.list, slot1_1) - 1):Find("off"), true)

					return
				end

				slot0()
			end)
		end,
		[SettingsConst.SwitchGraphicApi] = function ()
			table.insert(slot3_1, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n(slot2_1 and "graphi_api_switch_vulkan" or "graphi_api_switch_opengl"),
					onYes = slot0
				})
			end)
		end
	})
	seriesAsync(slot3_1, function ()
		local slot1
		if slot1_1.id == SettingsConst.UseNewMainUI then
			slot1 = pg.GameTrackerMgr.GetInstance()

			slot1:Record(GameTrackerBuilder.BuildNewMainUI({
				isLogin = 0,
				isNewMainUI = slot2_1 and 1 or 0
			}))
		end

		SettingsConst.SetConfigSettingsActivate(slot1_1.id, slot2_1)
	end)
end

slot0_0.SetGrayOption = function(slot0, slot1)
	setGray(slot0:Find("on"), not slot1)
	setGray(slot0:Find("off"), not slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1)
	local slot3
	if slot1.id == SettingsConst.AutoFightBatterySaveMode then
		slot3 = slot0.uilist.container

		slot0_0.SetGrayOption(slot3:GetChild(table.getIndex(slot0.list, function (slot0)
			return slot0.id == SettingsConst.AutoFightDownFrame
		end) - 1), SettingsConst.GetConfigSettingsActivate(SettingsConst.AutoFightBatterySaveMode))
	end
end

slot0_0.OnUpdateItemWithTr = function(slot0, slot1_1, slot2)
	local slot3
	slot3 = findTF(slot2, "mask/tip")

	onButton(slot0, slot3, function ()
		assert(slot1_1.id == SettingsConst.SaveL2dState, "helpTip only support SaveL2dState")
		pg.m02:sendNotification(NewSettingsMediator.SHOW_DESC, slot1_1)
	end, SFX_PANEL)
	setActive(slot3, slot1_1.id == SettingsConst.SaveL2dState)
end

slot0_0.GetList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(pg.settings_other_template.all) do
		if SettingsConst.GetConfigSettingsEnable(slot6) then
			table.insert(slot1, pg.settings_other_template[slot6])
		end
	end

	table.sort(slot1, CompareFuncs({
		function (slot0)
			return slot0.type == SettingsConst.TypeGraphicApi and 1 or 0
		end,
		function (slot0)
			return slot0.id
		end
	}))

	return slot1
end

return slot0_0
