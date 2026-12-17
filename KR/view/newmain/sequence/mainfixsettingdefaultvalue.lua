slot0 = class("MainFixSettingDefaultValue")

slot0.Ctor = function(slot0)
	slot0.isExecute = false
end

slot0.Execute = function(slot0, slot1)
	local slot3
	if slot0.isExecute then
		slot1()

		return
	end

	slot0.isExecute = true

	slot0:FixMainSceneSettings()
	PlayerPrefs.Save()

	slot3 = pg.GameTrackerMgr.GetInstance()

	slot3:Record(GameTrackerBuilder.BuildNewMainUI({
		isLogin = 1,
		isNewMainUI = SettingsConst.GetConfigSettingsActivate(SettingsConst.UseNewMainUI) and 1 or 0
	}))
	slot1()
end

slot0.FixMainSceneSettings = function(slot0)
	local slot7
	for slot5, slot6 in ipairs({
		SettingsMainScenePanel.STANDBY_MODE_KEY,
		SettingsMainScenePanel.FLAGSHIP_INTERACTION_KEY
	}) do
		slot7 = slot6 .. "_" .. getProxy(PlayerProxy):getRawData().id

		if not PlayerPrefs.HasKey(slot7) then
			PlayerPrefs.SetInt(slot7, 1)
		end
	end
end

slot0.Dispose = function(slot0)
	slot0.isExecute = false
end

return slot0
