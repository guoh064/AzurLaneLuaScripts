local slot0_0
slot0_0 = class("SettingsConst")
slot0_0.TypeLocal = 0
slot0_0.TypeServer = 1
slot0_0.TypeOther = 2
slot0_0.TypeGraphicApi = 3
slot0_0.DisplayCustomShipName = 1
slot0_0.VibrateOnAutoBattle = 2
slot0_0.VibrateOnNewShip = 3
slot0_0.ShowOnRepeatShip = 4
slot0_0.ShowTouchEffect = 5
slot0_0.LoadingBgAdapt = 6
slot0_0.HidePaintingBgInBattle = 7
slot0_0.ShowBattleExposeLine = 8
slot0_0.AutoFightBatterySaveMode = 9
slot0_0.AutoFightDownFrame = 10
slot0_0.AllowFriendVisitBackyard = 11
slot0_0.ShowFriendBackyardVisit = 12
slot0_0.ShowMyBackyardVisit = 13
slot0_0.ConfirmOnQuickChangeEquip = 14
slot0_0.EnableL2dGyro = 15
slot0_0.ShowProposeNameColor = 16
slot0_0.DisplayBattleResultPainting = 17
slot0_0.SaveL2dState = 18
slot0_0.UseNewMainUI = 19
slot0_0.NeverSleepInMainUI = 20
slot0_0.ShowL2dResetInMainScene = 21
slot0_0.AutoLockNewShip = 22
slot0_0.NotificationIslandVisiter = 23
slot0_0.SwitchGraphicApi = 24
slot0_0.FilterLowEnegyShipInFleet = 25

slot0_0.GetConfigSettingsNameKey = function(slot0)
	local slot1
	slot1 = pg.settings_other_template[slot0]

	if slot1.type == slot0_0.TypeServer then
		return tonumber(slot1.name)
	else
		return slot1.name
	end
end

slot0_0.GetConfigSettingsEnable = function(slot0)
	if pg.settings_other_template[slot0].type == slot0_0.TypeGraphicApi and not PermissionHelper.IsAndroid() then
		return false
	end

	return switch(slot0, {
		[slot0_0.AutoFightBatterySaveMode] = function ()
			return not LOCK_BATTERY_SAVEMODE
		end,
		[slot0_0.AutoFightDownFrame] = function ()
			return not LOCK_BATTERY_SAVEMODE
		end,
		[slot0_0.EnableL2dGyro] = function ()
			return not LOCK_L2D_GYRO
		end
	}, function ()
		return true
	end)
end

slot0_0.GetConfigSettingsActivate = function(slot0)
	local slot3, slot5, slot1_1, slot2_1
	if not slot0_0.GetConfigSettingsEnable(slot0) then
		return false
	end

	slot1_1 = pg.settings_other_template[slot0]
	slot2_1 = slot0_0.GetConfigSettingsNameKey(slot0)
	slot5 = defaultValue(nil, switch(slot0, {
		[slot0_0.SwitchGraphicApi] = function ()
			return GraphApiHelper.IsUsingVulkan()
		end,
		[slot0_0.DisplayBattleResultPainting] = function ()
			if PlayerPrefs.HasKey("BATTLERESULT_SKIP_DISPAY_PAINTING") then
				PlayerPrefs.SetInt(slot2_1, PlayerPrefs.GetInt("BATTLERESULT_SKIP_DISPAY_PAINTING"))
				PlayerPrefs.DeleteKey("BATTLERESULT_SKIP_DISPAY_PAINTING")
				PlayerPrefs.Save()
			end

			return nil
		end,
		[slot0_0.AutoFightBatterySaveMode] = function ()
			if not pg.BrightnessMgr.GetInstance():IsPermissionGranted() then
				return false
			end

			return nil
		end,
		[slot0_0.UseNewMainUI] = function ()
			local slot0
			slot0 = getProxy(PlayerProxy):getRawData()

			if PlayerPrefs.HasKey("USAGE_NEW_MAINUI" .. slot0.id) then
				PlayerPrefs.SetInt("USAGE_NEW_MAINUI", PlayerPrefs.GetInt("USAGE_NEW_MAINUI" .. slot0.id))
				PlayerPrefs.DeleteKey("USAGE_NEW_MAINUI" .. slot0.id)
				PlayerPrefs.Save()
			end

			return nil
		end
	}))
	slot3 = defaultValue(defaultValue(slot5, switch(slot1_1.type, {
		[slot0_0.TypeLocal] = function ()
			return PlayerPrefs.GetInt(slot2_1, slot1_1.default) > 0
		end,
		[slot0_0.TypeServer] = function ()
			local slot0
			slot0 = slot1_1.default == 1

			if getProxy(PlayerProxy):getRawData():GetCommonFlag(slot2_1) then
				return not slot0
			else
				return slot0
			end
		end,
		[slot0_0.TypeOther] = function ()
			return nil
		end,
		[slot0_0.TypeGraphicApi] = function ()
			return nil
		end
	})), slot1_1.default)

	if type(slot3) == "number" then
		return slot3 > 0
	end

	return slot3 == true
end

slot0_0.SetConfigSettingsActivate = function(slot0, slot1_1)
	local slot2_1, slot3_1
	slot2_1 = pg.settings_other_template[slot0]
	slot3_1 = slot2_1.name

	switch(slot2_1.type, {
		[slot0_0.TypeLocal] = function ()
			PlayerPrefs.SetInt(slot3_1, slot1_1 and 1 or 0)
			PlayerPrefs.Save()
		end,
		[slot0_0.TypeServer] = function ()
			if slot1_1 == (slot2_1.default == 1) then
				pg.m02:sendNotification(GAME.CANCEL_COMMON_FLAG, {
					flagID = slot3_1
				})
			else
				pg.m02:sendNotification(GAME.COMMON_FLAG, {
					flagID = slot3_1
				})
			end
		end,
		[slot0_0.TypeOther] = function ()
		end,
		[slot0_0.TypeGraphicApi] = function ()
		end
	})
	switch(slot0, {
		[slot0_0.ShowTouchEffect] = function ()
			pg.ClickEffectMgr.GetInstance():UpdateTouchEffect()
		end,
		[slot0_0.SwitchGraphicApi] = function ()
			GraphApiHelper.SetForceGraphApi(slot1_1 and GraphApiHelper.Api.Force_Vulkan or GraphApiHelper.Api.Force_OpenGLES)
			Application.Quit()
		end
	})
end

slot0_0.OtherSettingsDefaultValue = {
	setFlagRandom = 0,
	collection_Help = 0,
	maxLevelHelp = 0,
	setFlagShip = 0,
	main_scene_word_toggle = 1,
	setFlagShipforskinatlas = 0,
	ShipSkinBGM = 1
}

slot0_0.GetOtherSettingsActivate = function(slot0)
	return PlayerPrefs.GetInt(slot0, slot0_0.OtherSettingsDefaultValue[slot0]) > 0
end

slot0_0.SetOtherSettingsActivate = function(slot0, slot1)
	PlayerPrefs.SetInt(slot0, slot1 and 1 or 0)
	PlayerPrefs.Save()
end

return slot0_0
