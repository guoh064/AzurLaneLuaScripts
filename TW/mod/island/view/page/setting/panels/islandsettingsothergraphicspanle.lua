local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("IslandSettingsOtherGraphicsPanle", import("view.Setting.panels.SettingsBasePanel"))
slot0.EVT_UPDTAE = "IslandSettingsOtherGraphicsPanle:EVT_UPDTAE"
slot1_0, slot2_0, slot3_0, slot4_0 = nil

slot0.GetUIName = function(slot0)
	return "IslandGraphicSettingsOther"
end

slot0.GetTitle = function(slot0)
	return i18n("grapihcs3d_setting_universal")
end

slot0.GetTitleEn = function(slot0)
	return "  / STANDBY MODE SETTINGS"
end

slot0.InitTitle = function(slot0)
	setText(slot0._tf:Find("title/title_point/title_text"), slot0:GetTitle())
end

slot0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1_0 = GraphicSettingConst.SettingType
	slot2_0 = GraphicSettingConst.assetPath
	slot3_0 = GraphicSettingConst.settings
	slot4_0 = GraphicSettingConst.SettingLevel
	slot0_1.init = true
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

slot0.JumpToCustomSetting = function(slot0, slot1)
	if slot0.graphicLevel == slot4_0.Custom then
		return
	end

	slot0:SetPlayerPrefSetting(slot1)
	pg.m02:sendNotification(GAME.APARTMENT_TRACK, Dorm3dTrackCommand.BuildDataGraphics(4))
	PlayerPrefs.SetInt(GraphicSettingConst.PlayerGraphicLevelIsland, 4)
	pg.m02:sendNotification(IslandSettingsPage.SELECTCUSTOMGRAPHICSETTING)
end

slot0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot5, slot9, slot10, slot13, slot3_1, slot7_1, slot8_1_1, slot11_1_1
	slot3_1 = slot0_1.list[slot1]

	setText(slot2:Find("mask/Text"), i18n(slot3_1.settingName))

	slot5 = slot3_1.settingType == slot1_0.toggle
	slot7_1 = slot2:Find("select")

	setActive(slot2:Find("toggle"), slot5)
	setActive(slot7_1, not slot5)

	if slot5 then
		local slot8_1, slot9_1, slot10_1, slot11_1, slot12_1
		slot8_1 = function(slot0)
			PlayerPrefs.SetInt(slot3_1.playerPrefsname .. "island", slot0 and 1 or 0)
		end

		slot9_1 = slot2:Find("toggle/off")
		slot10_1 = slot2:Find("toggle/on")
		slot11_1 = nil

		slot12_1 = function(slot0)
			slot11_1 = slot0

			SetActive(slot9_1, not slot0)
			SetActive(slot10_1, slot0)
		end

		onButton(slot0_1, slot9_1, function ()
			local slot0
			if slot11_1 == true then
				return
			end

			if slot3_1.tips then
				slot0 = {}

				table.insert(slot0, function (slot0_3)
					local slot1
					slot1 = pg.MsgboxMgr.GetInstance()

					slot1:ShowMsgBox({
						type = MSGBOX_TYPE_NORMAL,
						content = i18n(slot3_1.tips),
						onYes = function ()
							slot0_3()
						end,
						onNo = function ()
						end
					})
				end)
				seriesAsync(slot0, function ()
					slot12_1(true)
					slot8_1(true)
					slot0_1:JumpToCustomSetting(slot3_1)
				end)
			else
				slot12_1(true)
				slot8_1(true)

				if slot0_1.customSetting and slot3_1.hasChild then
					pg.m02:sendNotification(IslandSettingsPage.SELECTCUSTOMGRAPHICSETTING)

					return
				end

				slot0_1:JumpToCustomSetting(slot3_1)
			end
		end, SFX_CANCEL)
		onButton(slot0_1, slot10_1, function ()
			if slot11_1 == false then
				return
			end

			slot12_1(false)
			slot8_1(false)

			if slot0_1.customSetting and slot3_1.hasChild then
				pg.m02:sendNotification(IslandSettingsPage.SELECTCUSTOMGRAPHICSETTING)

				return
			end

			slot0_1:JumpToCustomSetting(slot3_1)
		end, SFX_CANCEL)

		slot13 = nil
		slot13 = slot0_1.graphicLevel == slot4_0.Custom and PlayerPrefs.GetInt(slot3_1.playerPrefsname .. "island", -1) or nil

		if not slot13 or slot13 == -1 then
			slot13 = slot3_1.defaultValues[slot0_1.graphicLevel]
		end

		slot12_1(slot13 == 1 or slot13 == true)

		return
	end

	slot8_1_1 = nil
	slot9 = slot0_1.graphicLevel == slot4_0.Custom
	slot10 = slot9 and PlayerPrefs.GetInt(slot3_1.playerPrefsname .. "island", -1)
	slot10 = slot10 or nil

	if not slot10 or slot10 == -1 then
		slot10 = slot3_1.defaultValues[slot0_1.graphicLevel]
	end

	for slot14, slot15 in ipairs(slot3_1.options) do
		if slot15 == slot10 then
			slot8_1_1 = slot14
		end
	end

	slot11_1_1 = function()
		local slot0, slot1
		slot0 = slot8_1_1 == 1
		slot1 = slot8_1_1 == #slot3_1.optionNames

		setActive(slot7_1:Find("leftbu"), not slot0)
		setActive(slot7_1:Find("leftline"), slot0)
		setActive(slot7_1:Find("rightbu"), not slot1)
		setActive(slot7_1:Find("rightline"), slot1)
		setText(slot7_1:Find("Text"), i18n(slot3_1.optionNames[slot8_1_1]))
	end

	slot11_1_1()
	onButton(slot0_1, slot7_1:Find("leftbu"), function ()
		slot8_1_1 = slot8_1_1 - 1

		slot11_1_1()
		PlayerPrefs.SetInt(slot3_1.playerPrefsname .. "island", slot3_1.options[slot8_1_1])
		slot0_1:JumpToCustomSetting(slot3_1)
	end)
	onButton(slot0_1, slot7_1:Find("rightbu"), function ()
		slot8_1_1 = slot8_1_1 + 1

		slot11_1_1()
		PlayerPrefs.SetInt(slot3_1.playerPrefsname .. "island", slot3_1.options[slot8_1_1])
		slot0_1:JumpToCustomSetting(slot3_1)
	end)
end

slot0.SetPlayerPrefSetting = function(slot0, slot1)
	local slot7, slot8
	if slot0.graphicLevel == slot4_0.Custom then
		return
	end

	for slot5, slot6 in ipairs(slot3_0) do
		if slot1.playerPrefsname .. "island" ~= slot6.playerPrefsname .. "island" then
			slot7 = slot6.defaultValues[slot0.graphicLevel]

			if slot6.settingType == slot1_0.toggle then
				PlayerPrefs.SetInt(slot6.playerPrefsname .. "island", slot7 and 1 or 0)
			else
				slot8 = nil

				for slot12, slot13 in ipairs(slot6.options) do
					if slot13 == slot7 then
						slot8 = slot12
					end
				end

				PlayerPrefs.SetInt(slot6.playerPrefsname .. "island", slot6.options[slot8])
			end
		end
	end
end

slot0.OnUpdate = function(slot0)
	local slot1
	if not slot0.init then
		return
	end

	slot0.playerSettingPlaySet = {}
	slot0.graphicLevel = PlayerPrefs.GetInt(GraphicSettingConst.PlayerGraphicLevelIsland, 4)
	slot0.customSetting = slot0.graphicLevel == 4
	slot1 = slot2_0[slot0.graphicLevel]
	slot0.list = slot0:GetList()

	slot0.uilist:align(#slot0.list)
end

slot0.RefreshPanelByGraphcLevel = function(slot0)
	slot0:OnUpdate()
end

slot0.GetList = function(slot0_1)
	local slot1, slot2
	slot1 = {}

	slot2 = function(slot0)
		local slot1, slot2, slot3
		slot1 = slot0_1:GetParentSetting(slot0.parentId)
		slot2 = false

		if slot1 then
			slot3 = slot0_1.customSetting and PlayerPrefs.GetInt(slot1.playerPrefsname .. "island", -1)
			slot3 = slot3 or nil

			if not slot3 or slot3 == -1 then
				slot3 = slot1.defaultValues[slot0_1.graphicLevel]
			end

			slot2 = slot3 == 0
		end

		return not (slot0.isShow == 0 or slot2)
	end

	for slot6, slot7 in ipairs(slot3_0) do
		if slot2(slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0.GetParentSetting = function(slot0, slot1)
	if not slot1 then
		return
	end

	for slot5, slot6 in ipairs(slot3_0) do
		if slot5 == slot1 then
			slot6.hasChild = true

			return slot6
		end
	end

	return nil
end

return slot0
