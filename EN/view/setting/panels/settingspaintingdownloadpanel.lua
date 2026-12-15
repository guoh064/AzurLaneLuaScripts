local slot0_0
slot0_0 = class("SettingsPaintingDownloadPanel", import(".SettingsBasePanel"))

slot0_0.GetUIName = function(slot0)
	return "SettingsPaintingDownload"
end

slot0_0.GetTitle = function(slot0)
	return i18n("painting_prefs_setting_label")
end

slot0_0.GetTitleEn = function(slot0)
	return "  / Painting Download"
end

slot0_0.None = 0
slot0_0.Min = 1
slot0_0.Max = 2

slot0_0.OnInit = function(slot0)
	slot0.btns = {}

	for slot5_1, slot6 in ipairs({
		slot0._tf:Find("prefs/1"),
		slot0._tf:Find("prefs/2")
	}) do
		onToggle(slot0, slot6, function (slot0)
			if slot0 then
				if slot5_1 == getProxy(SettingsProxy):GetPaintingDownloadPrefs() then
					return
				else
					getProxy(SettingsProxy):SetPaintingDownloadPrefs(slot5_1)
					pg.TipsMgr.GetInstance():ShowTips(i18n("painting_prefs_switch_succ"))
				end
			end
		end, SFX_PANEL)
		setText(slot6:Find("Text"), i18n("painting_prefs_setting_" .. slot5_1))

		slot0.btns[slot5_1] = slot6
	end
end

slot0_0.OnUpdate = function(slot0)
	local slot1
	slot1 = getProxy(SettingsProxy):GetPaintingDownloadPrefs()

	if IsUnityEditor and slot1 == slot0_0.None then
		slot1 = slot0_0.Max

		return
	end

	triggerToggle(slot0.btns[slot1], true)
end

return slot0_0
