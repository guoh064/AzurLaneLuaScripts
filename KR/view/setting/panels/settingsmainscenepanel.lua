local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("SettingsMainScenePanel", import(".SettingsBasePanel"))
slot0_0.STANDBY_MODE_KEY = "STANDBY_MODE_KEY"
slot0_0.FLAGSHIP_INTERACTION_KEY = "FLAGSHIP_INTERACTION_KEY"
slot1_0 = slot0_0.STANDBY_MODE_KEY
slot2_0 = "TIME_SYSTEM_KEY"
slot3_0 = slot0_0.FLAGSHIP_INTERACTION_KEY
slot4_0 = "ENTER_STANDBY_MODE_TIME"
slot5_0 = {
	[0] = 60,
	180,
	600
}

slot0_0.IsEnableStandbyMode = function()
	return slot0_0.GetIntegerCache(slot1_0) == 1
end

slot0_0.IsEnable24HourSystem = function()
	return slot0_0.GetIntegerCache(slot2_0) == 1
end

slot0_0.IsEnableFlagShipInteraction = function()
	return slot0_0.GetIntegerCache(slot3_0) == 1
end

slot0_0.GetEnterFlagShipValue = function()
	return slot0_0.GetIntegerCache(slot4_0)
end

slot0_0.GetEnterFlagShipTime = function()
	return slot5_0[slot0_0.GetEnterFlagShipValue()] or 60
end

slot0_0.GetUIName = function(slot0)
	return "SettingsMainScene"
end

slot0_0.GetTitle = function(slot0)
	return i18n("main_scene_settings")
end

slot0_0.GetTitleEn = function(slot0)
	return "   / STANDBY MODE SETTINGS"
end

slot0_0.OnInit = function(slot0)
	slot0.subToggles = {}

	slot0:InitTimeSystemToggle()
	slot0:InitFlagShipInteractionToggle()
	slot0:InitEnterStandbyModeTime()
	slot0:InitStandbyModeToggle()
end

slot0_0.CommonToggleSetting = function(slot0, slot1, slot2_1, slot3, slot4, slot5_1)
	local slot6, slot7
	setScrollText(slot1:Find("mask/Text"), slot3)

	slot6 = slot1:Find("on")
	slot7 = slot1:Find("off")

	if slot4 then
		if slot5_1 then
			slot5_1(true)
		end

		triggerToggle(slot6, true)
	else
		if slot5_1 then
			slot5_1(false)
		end

		triggerToggle(slot7, true)
	end

	onToggle(slot0, slot6, function (slot0)
		if slot0 then
			slot0_0.SetIntegerCache(slot2_1, 1)

			if slot5_1 then
				slot5_1(true)
			end
		end
	end, SFX_PANEL)
	onToggle(slot0, slot7, function (slot0)
		if slot0 then
			slot0_0.SetIntegerCache(slot2_1, 0)

			if slot5_1 then
				slot5_1(false)
			end
		end
	end, SFX_PANEL)
end

slot0_0.InitStandbyModeToggle = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf

	slot0_1:CommonToggleSetting(slot1:Find("options/1"), slot1_0, i18n("settings_enable_standby_mode"), slot0_0.IsEnableStandbyMode(), function (slot0)
		slot0_1:EnableOrDisableSubToggles(slot0)
	end)
end

slot0_0.EnableOrDisableSubToggles = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.subToggles) do
		slot7 = GetOrAddComponent(slot6, typeof(CanvasGroup))
		slot7.alpha = slot1 and 1 or 0.7
		slot7.blocksRaycasts = slot1
	end
end

slot0_0.InitTimeSystemToggle = function(slot0)
	local slot1
	slot1 = slot0._tf:Find("options/2")

	slot0:CommonToggleSetting(slot1, slot2_0, i18n("settings_time_system"), slot0_0.IsEnable24HourSystem())
	table.insert(slot0.subToggles, slot1)
end

slot0_0.InitFlagShipInteractionToggle = function(slot0)
	local slot1
	slot1 = slot0._tf:Find("options/3")

	slot0:CommonToggleSetting(slot1, slot3_0, i18n("settings_flagship_interaction"), slot0_0.IsEnableFlagShipInteraction())
	table.insert(slot0.subToggles, slot1)
end

slot0_0.InitEnterStandbyModeTime = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0._tf:Find("time")

	setScrollText(slot1:Find("notify_tpl/mask/Text"), i18n("settings_enter_standby_mode_time"))

	slot2 = {
		[0] = slot1:Find("notify_tpl/1"),
		slot1:Find("notify_tpl/2"),
		slot1:Find("notify_tpl/3")
	}

	table.insert(slot0.subToggles, slot1)

	slot4 = slot2[slot0_0.GetEnterFlagShipValue()]

	if slot4 then
		triggerToggle(slot4, true)
	end

	for slot8_1, slot9 in pairs(slot2) do
		onToggle(slot0, slot9, function (slot0)
			if slot0 then
				slot0_0.SetIntegerCache(slot4_0, slot8_1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.SetIntegerCache = function(slot0, slot1)
	PlayerPrefs.SetInt(slot0 .. "_" .. getProxy(PlayerProxy):getRawData().id, slot1)
	PlayerPrefs.Save()
end

slot0_0.GetIntegerCache = function(slot0)
	return PlayerPrefs.GetInt(slot0 .. "_" .. getProxy(PlayerProxy):getRawData().id, 0)
end

return slot0_0
