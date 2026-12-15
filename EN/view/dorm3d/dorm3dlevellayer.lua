local slot0_0
slot0_0 = class("Dorm3dLevelLayer", import("view.base.BaseUI"))
slot0_0.SERVER_TYPE = 1
slot0_0.CLIENT_TYPE = 2
slot0_0.STORY_TYPE = 3
slot0_0.NAME_MIN_SIZE = 4
slot0_0.NAME_SHORT_SIZE = 8
slot0_0.NAME_LONG_SIZE = 14
slot0_0.PLAYERPREFS_KEY = "Dorm3dLayer.playerprefs"

slot0_0.getUIName = function(slot0)
	return "Dorm3dLevelUI"
end

slot0_0.init = function(slot0_1)
	slot0_1.rtLevelPanel = slot0_1._tf:Find("panel")

	onButton(slot0_1, slot0_1._tf:Find("btn_back"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtLevelPanel:Find("bg/bottom/btn_time"), function ()
		local slot0
		slot0 = getDorm3dGameset("drom3d_time_unlock")[1]

		if slot0_1.apartment.level < slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("apartment_level_unenough", slot0))

			return
		end

		slot0_1:ShowTimeSelectWindow()
	end, SFX_PANEL)

	slot0_1.rtTimeSelectWindow = slot0_1._tf:Find("TimeSelectWindow")

	onButton(slot0_1, slot0_1.rtTimeSelectWindow:Find("bg"), function ()
		setActive(slot0_1.rtTimeSelectWindow, false)
		slot0_1:UnOverlayPanel(slot0_1.rtTimeSelectWindow, slot0_1._tf)
	end, SFX_CANCEL)

	slot0_1.rtRenameWindow = slot0_1._tf:Find("RenameWindow")

	onButton(slot0_1, slot0_1.rtLevelPanel:Find("bg/left/rot"), function ()
		slot0_1:ShowRenameWindow()
	end, SFX_PANEL)

	slot0_1.callInput = slot0_1.rtRenameWindow:Find("panel/input/nickname")

	onButton(slot0_1, slot0_1.rtRenameWindow:Find("panel/confirm"), function ()
		local slot0
		slot0 = getInputText(slot0_1.callInput)

		if slot0 == "" then
			return
		end

		if not nameValidityCheck(slot0, slot0_0.NAME_MIN_SIZE, slot0_0.NAME_LONG_SIZE, {
			"spece_illegal_tip",
			"dorm3d_appellation_waring3",
			"dorm3d_appellation_waring2",
			"dorm3d_appellation_waring1"
		}) then
			setInputText(slot0_1.callInput, slot0_1.apartment:GetCallName())

			return
		end

		if slot0 == slot0_1.apartment:GetCallName() then
			return
		end

		if slot0_1.apartment:GetSetCallCd() > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_appellation_waring4"))

			return
		end

		if slot0_1.renameReset then
			slot0_1:emit(Dorm3dLevelMediator.RENAME_RESET, slot0_1.apartment.configId)
		else
			slot0_1:emit(Dorm3dLevelMediator.RENAME, slot0_1.apartment.configId, slot0)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rtRenameWindow:Find("panel/cancel"), function ()
		slot0_1:CloseRenameWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtRenameWindow:Find("panel/reset"), function ()
		setInputText(slot0_1.callInput, pg.dorm3d_dorm_template[slot0_1.apartment.configId].default_appellation)

		slot0_1.renameReset = true
	end)

	slot0_1.nameShort = slot0_1.rtLevelPanel:Find("bg/left/rot/short")
	slot0_1.nameLong = slot0_1.rtLevelPanel:Find("bg/left/rot/long")
	slot0_1.blurPanel = slot0_1._tf:Find("blur")

	slot0_1.callInput:GetComponent(typeof(InputField)).onValueChanged:AddListener(function ()
		slot0_1.renameReset = false
	end)
	setActive(slot0_1.rtLevelPanel:Find("bg/left/rot"), not slot0_0.IsLockNamed())
	slot0_1:InitItemList()
end

slot0_0.SetApartment = function(slot0, slot1)
	slot0.apartment = slot1
end

slot0_0.InitItemList = function(slot0_1)
	local slot1, slot3
	slot1 = slot0_1.rtLevelPanel
	slot0_1.rtLevelContainer = slot1:Find("bg/awards/content")
	slot3 = slot0_1.rtLevelContainer
	slot0_1.levelItemList = UIItemList.New(slot0_1.rtLevelContainer, slot3:Find("tpl"))
	slot1 = slot0_1.levelItemList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot5, slot8, slot9, slot6_2, slot7_2
		slot3 = slot1 + 1
		slot5 = slot0_1.apartment:getFavorConfig("levelup_client_item", slot3)
		slot6_2 = slot2:Find("items")
		slot7_2 = {}

		for slot11, slot12 in pairs(slot0_1.apartment:getFavorConfig("levelup_item", slot3)) do
			table.insert(slot7_2, {
				type = slot0_0.SERVER_TYPE,
				data = slot12
			})
		end

		slot8 = false

		for slot12, slot13 in pairs(slot5) do
			if slot13[1] == Dorm3dIconHelper.DORM_STORY then
				table.insert(slot7_2, {
					type = slot0_0.STORY_TYPE,
					data = slot13
				})

				slot8 = true
			else
				table.insert(slot7_2, {
					type = slot0_0.CLIENT_TYPE,
					data = slot13
				})
			end
		end

		if slot0 == UIItemList.EventInit then
			setActive(slot2:Find("bg/normal"), not slot8)
			setActive(slot2:Find("bg/special"), slot8)

			slot9 = function(slot0_3)
				local slot1_3, slot2_3, slot3_3
				slot1_3 = slot6_2:GetChild(slot0_3 - 1)
				slot2_3 = slot1_3:Find("item")
				slot3_3 = slot2_3:Find("Dorm3dIconTpl")

				if slot0_3 <= #slot7_2 then
					switch(slot7_2[slot0_3].type, {
						[slot0_0.SERVER_TYPE] = function ()
							local slot1, slot0_4
							slot1 = slot3_3

							setActive(slot1:Find("count"), true)

							slot0_4 = Drop.Create(slot7_2[slot0_3].data)

							updateCustomDrop(slot3_3, slot0_4, {
								style = "dorm"
							})
							onButton(slot0_1, slot1_3, function ()
								slot0_1:emit(BaseUI.ON_NEW_DROP, {
									style = "dorm",
									drop = slot0_4
								})
							end, SFX_PANEL)
						end,
						[slot0_0.CLIENT_TYPE] = function ()
							local slot0, slot1
							slot1 = slot3_3

							setActive(slot1:Find("count"), true)
							Dorm3dIconHelper.UpdateDorm3dIcon(slot3_3, slot7_2[slot0_3].data)

							slot0 = Dorm3dIconHelper.Data2Config(slot7_2[slot0_3].data)

							onButton(slot0_1, slot1_3, function ()
								slot0_1:emit(Dorm3dLevelMediator.ON_DROP_CLIENT, {
									data = slot7_2[slot0_3].data
								})
							end, SFX_PANEL)
						end,
						[slot0_0.STORY_TYPE] = function ()
							local slot0
							slot0 = Dorm3dIconHelper.Data2Config(slot7_2[slot0_3].data)

							setActive(slot2_3:Find("sp"), true)
							setActive(slot1_3:Find("story"), true)
							onButton(slot0_1, slot1_3, function ()
								slot0_1:emit(Dorm3dLevelMediator.ON_DROP_CLIENT, {
									data = slot7_2[slot0_3].data
								})
							end, SFX_PANEL)
							Dorm3dIconHelper.UpdateDorm3dIcon(slot3_3, slot7_2[slot0_3].data)
							setText(slot1_3:Find("story/Text"), i18n("dorm3d_favor_level_story"))
						end
					})
				else
					setActive(slot2_3, false)
					setActive(slot1_3:Find("empty"), true)
				end
			end

			for slot13 = 1, slot6_2.childCount do
				slot9(slot13)
			end
		elseif slot0 == UIItemList.EventUpdate then
			slot9 = slot3 <= slot0_1.apartment.level

			setActive(slot2:Find("unlock"), slot9)
			setText(slot2:Find("number"), string.format("<color=%s>%02d</color>", slot8 and "#FFFFFF" or slot9 and "#b6b1b7" or "#827d82", slot3))

			if slot9 then
				setGray(slot2:Find("items"), true, true)
			end
		end
	end)
end

slot0_0.didEnter = function(slot0)
	local slot4
	slot1, slot2 = slot0.apartment:getFavor()

	setText(slot0.rtLevelPanel:Find("bg/favor/level"), string.format("Lv.%d : ", slot0.apartment.level))

	if slot0.apartment:isMaxFavor() then
		setText(slot0.rtLevelPanel:Find("bg/favor/level/Text"), "MAX")
	else
		setText(slot0.rtLevelPanel:Find("bg/favor/level/Text"), string.format("%d/%d", slot1, slot2))
	end

	setSlider(slot0.rtLevelPanel:Find("bg/favor/progressBg/progress"), 0, slot2, slot1)
	slot0.levelItemList:align(getDorm3dGameset("favor_level")[1])

	slot0.rtLevelContainer:GetComponent(typeof(ScrollRect)).horizontalNormalizedPosition = 0
	slot4 = getDorm3dGameset("drom3d_time_unlock")[1] <= slot0.apartment.level

	setImageAlpha(slot0.rtLevelPanel:Find("bg/bottom/btn_time"), not slot4 and 0.2 or 1)
	setActive(slot0.rtLevelPanel:Find("bg/bottom/btn_time/lock"), not slot4)
	setText(slot0.rtLevelPanel:Find("bg/left/rot/Text"), i18n("dorm3d_appellation_title"))
	setText(slot0.rtRenameWindow:Find("panel/cancel/Text"), i18n("word_cancel"))
	setText(slot0.rtRenameWindow:Find("panel/confirm/Text"), i18n("word_ok"))
	slot0:UpdateName()
	slot0:UpdateRed()
end

slot0_0.IsLockNamed = function()
	return PLATFORM_CODE ~= PLATFORM_CH and DORM_LOCK_NAMED
end

slot0_0.IsShowRed = function()
	if slot0_0.IsLockNamed() then
		return false
	end

	return PlayerPrefs.GetInt(slot0_0.PLAYERPREFS_KEY, 0) == 0
end

slot0_0.UpdateRed = function(slot0)
	setActive(slot0.rtLevelPanel:Find("bg/left/rot/red"), slot0_0.IsShowRed())
	slot0:emit(Dorm3dLevelMediator.UPDATE_FAVOR_DISPLAY)
end

slot0_0.UpdateName = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = slot0.apartment:GetCallName()
	slot2, slot3 = utf8_to_unicode(slot1)
	slot4 = slot3 <= slot0_0.NAME_SHORT_SIZE

	setActive(slot0.nameShort, slot4)
	setActive(slot0.nameLong, not slot4)
	setText(slot4 and slot0.nameShort:Find("Text") or slot0.nameLong:Find("Text"), slot1)
end

slot0_0.ShowRenameWindow = function(slot0)
	local slot1, slot2
	setActive(slot0._tf:Find("bg"), false)
	setActive(slot0._tf:Find("btn_back"), false)
	setActive(slot0.rtLevelPanel, false)
	setActive(slot0.rtRenameWindow, true)
	setActive(slot0.blurPanel, true)
	slot0:OverlayPanel(slot0.blurPanel, {
		groupDelta = 1,
		pbList = {
			slot0.blurPanel
		}
	})
	slot0:OverlayPanel(slot0.rtRenameWindow, {
		groupDelta = 1
	})
	setInputText(slot0.callInput, slot0.apartment:GetCallName())

	slot1 = slot0.apartment:GetSetCallCd()
	slot2 = nil
	slot2 = slot1 > 3600 and math.floor(slot1 / 3600) .. i18n("word_hour") or slot1 > 60 and math.floor(slot1 / 60) .. i18n("word_minute") or slot1 .. i18n("word_second")

	setText(slot0.rtRenameWindow:Find("panel/time"), slot1 == 0 and i18n("dorm3d_appellation_interval") or i18n("dorm3d_appellation_cd", slot2))
	PlayerPrefs.SetInt(slot0_0.PLAYERPREFS_KEY, 1)
	slot0:UpdateRed()
end

slot0_0.CloseRenameWindow = function(slot0)
	setActive(slot0._tf:Find("bg"), true)
	setActive(slot0._tf:Find("btn_back"), true)
	setActive(slot0.rtLevelPanel, true)
	setActive(slot0.rtRenameWindow, false)
	setActive(slot0.blurPanel, false)
	slot0:UnOverlayPanel(slot0.blurPanel, slot0._tf)
	slot0:UnOverlayPanel(slot0.rtRenameWindow, slot0._tf)
	slot0:UpdateName()
end

slot0_0.ShowTimeSelectWindow = function(slot0_1)
	local slot1_1, slot5_1
	slot1_1 = slot0_1.rtTimeSelectWindow:Find("panel")
	slot5_1 = "dorm3d_time_choose"

	setText(slot1_1:Find("title"), i18n(slot5_1))

	for slot5_1, slot6 in ipairs({
		"day",
		"night"
	}) do
		local slot7_1
		slot7_1 = slot1_1:Find("content/" .. slot6)

		setText(slot7_1:Find("now/Text"), i18n("dorm3d_now_time"))
		setActive(slot7_1:Find("now"), slot5_1 == slot0_1.contextData.timeIndex)
		onToggle(slot0_1, slot7_1, function (slot0)
			if slot0 == true then
				slot0_1.selectTimeIndex = slot5_1
			end

			quickPlayAnimation(slot7_1, slot0 and "anim_dorm3d_timeselect_click" or "anim_dorm3d_timeselect_unclick")
		end, SFX_PANEL)
	end

	triggerToggle(slot1_1:Find("content"):GetChild(slot0_1.contextData.timeIndex - 1), true)
	setText(slot1_1:Find("bottom/toggle_lock/Text"), i18n("dorm3d_is_auto_time"))
	onToggle(slot0_1, slot1_1:Find("bottom/toggle_lock"), function (slot0)
		if slot0 then
			PlayerPrefs.SetInt(ApartmentProxy.GetTimePPName(slot0_1.contextData.roomId), 0)
		else
			PlayerPrefs.SetInt(ApartmentProxy.GetTimePPName(slot0_1.contextData.roomId), slot0_1.contextData.timeIndex)
		end

		quickPlayAnimation(slot1_1:Find("bottom/toggle_lock"), slot0 and "anim_dorm3d_timeselect_bottom_on" or "anim_dorm3d_timeselect_bottom_off")
	end, SFX_PANEL)
	triggerToggle(slot1_1:Find("bottom/toggle_lock"), PlayerPrefs.GetInt(ApartmentProxy.GetTimePPName(slot0_1.contextData.roomId), 1) == 0)
	onButton(slot0_1, slot1_1:Find("bottom/btn_confirm"), function ()
		warning(slot0_1.contextData.timeIndex, slot0_1.selectTimeIndex)
		pg.TipsMgr.GetInstance():ShowTips(i18n("dorm3d_day_night_switching" .. slot0_1.selectTimeIndex))

		if slot0_1.contextData.timeIndex == slot0_1.selectTimeIndex then
			return
		else
			if PlayerPrefs.GetInt(ApartmentProxy.GetTimePPName(slot0_1.contextData.roomId), 1) ~= 0 then
				PlayerPrefs.SetInt(ApartmentProxy.GetTimePPName(slot0_1.contextData.roomId), slot0_1.selectTimeIndex)
			end

			triggerButton(slot0_1.rtTimeSelectWindow:Find("bg"))
			slot0_1:emit(Dorm3dLevelMediator.CHAMGE_TIME, slot0_1.selectTimeIndex)
		end
	end, SFX_CONFIRM)
	setActive(slot0_1.rtTimeSelectWindow, true)
	slot0_1:OverlayPanel(slot0_1.rtTimeSelectWindow)
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.rtTimeSelectWindow) then
		triggerButton(slot0.rtTimeSelectWindow:Find("bg"))
	elseif isActive(slot0.rtRenameWindow) then
		triggerButton(slot0.rtRenameWindow:Find("panel/cancel"))
	else
		slot0_0.super.onBackPressed(slot0)
	end
end

slot0_0.willExit = function(slot0)
end

return slot0_0
