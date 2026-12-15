local slot0_0
slot0_0 = class("NewSettingsScene", import("..base.BaseUI"))
slot0_0.PAGE_OTHER = 1
slot0_0.PAGE_OPTION = 2
slot0_0.PAGE_BATTLE = 3
slot0_0.PAGE_RES = 4
slot0_0.PAGE_3D = 5

slot0_0.getUIName = function(slot0)
	return "NewSettingsUI"
end

slot0_0.OnShowDescWindow = function(slot0, slot1)
	slot0.descWindow:ExecuteAction("Show", slot1.desc, slot1.alignment)
end

slot0_0.OnClearExchangeCode = function(slot0)
	if slot0.pages and slot0.pages[1] and slot0.pages[1]:GetLoaded() then
		slot0.pages[1]:OnClearExchangeCode()
	end
end

slot0_0.OnShowTranscode = function(slot0, slot1)
	if slot0.pages and slot0.pages[1] and slot0.pages[1]:GetLoaded() then
		slot0.pages[1]:OnShowTranscode(slot1)
	end
end

slot0_0.OnCheckAllAccountState = function(slot0)
	if slot0.pages and slot0.pages[1] and slot0.pages[1]:GetLoaded() then
		slot0.pages[1]:OnCheckAllAccountState()
	end
end

slot0_0.OnSecondPwdStateChange = function(slot0)
	if slot0.pages and slot0.pages[1] and slot0.pages[1]:GetLoaded() then
		slot0.pages[1]:OnSecondPwdStateChange()
	end
end

slot0_0.OnRandomFlagShipModeUpdate = function(slot0)
	slot0:emit(SettingsRandomFlagShipAndSkinPanel.EVT_UPDTAE)
end

slot0_0.OnSelectGraphicSettingLevel = function(slot0)
	slot0:emit(SettingsOtherGraphicsPanle.EVT_UPDTAE)
end

slot0_0.OnSelectCustomGraphicSetting = function(slot0)
	slot0:emit(SettingsGraphicsPanle.EVT_UPDTAE)
end

slot0_0.OnApplicationPause = function(slot0)
	slot0:emit(SettingsNotificationPanel.UPDATE_ALARM_PANEL)
end

slot0_0.GetPage = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.pages) do
		if isa(slot6, slot1) then
			return slot6
		end
	end
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back_btn")
	slot1 = slot0._tf:Find("pages")
	slot0.pages = {
		SettingsOtherPage.New(slot1, slot0.event, slot0.contextData),
		SettingsOptionPage.New(slot1, slot0.event, slot0.contextData),
		SettingsBattlePage.New(slot1, slot0.event, slot0.contextData),
		SettingsResPage.New(slot1, slot0.event, slot0.contextData)
	}
	slot0.toggles = {
		slot0._tf:Find("blur_panel/adapt/left_length/other"),
		slot0._tf:Find("blur_panel/adapt/left_length/options"),
		slot0._tf:Find("blur_panel/adapt/left_length/battle_ui"),
		slot0._tf:Find("blur_panel/adapt/left_length/resources")
	}

	setActive(slot0.toggles[5], false)

	slot0.otherTip = slot0.toggles[1]:Find("tip")
	slot0.logoutBtn = slot0._tf:Find("blur_panel/adapt/left_length/logout")
	slot0.helpBtn = slot0._tf:Find("blur_panel/adapt/left_length/help_us")
	slot0.descWindow = SettingsMsgBosPage.New(slot0._tf, slot0.event)

	setActive(slot0._tf:Find("blur_panel/adapt/left_length/threeD"), false)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.logoutBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("main_settingsScene_quest_exist"),
			onYes = function ()
				slot0_1:emit(NewSettingsMediator.ON_LOGOUT)
			end
		})
	end, SFX_PANEL)

	if PLATFORM_CODE == PLATFORM_KR then
		local slot4_1
		setActive(slot0_1.helpBtn, true)

		slot4_1 = function()
			pg.SdkMgr.GetInstance():BugReport()
		end

		onButton(slot0_1, slot0_1.helpBtn, slot4_1, SFX_CANCEL)
		slot0_1.helpBtn:SetAsFirstSibling()
	end

	for slot4_1, slot5 in ipairs(slot0_1.toggles) do
		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end
		end, SFX_PANEL)
	end

	setActive(slot0_1.otherTip, PlayerPrefs.GetInt("firstIntoOtherPanel", 0) == 0)
	slot0_1:EnterDefaultPage()
end

slot0_0.EnterDefaultPage = function(slot0)
	local slot1, slot2
	slot1 = nil
	slot2 = slot0.contextData.toggle

	if slot2 and type(slot2) == "string" then
		slot1 = (slot2 ~= "sound" and slot2 ~= "res" or slot0_0.PAGE_RES) and table.indexof({
			"other",
			"options",
			"interface",
			"res"
		}, slot2)
	end

	triggerToggle(slot0.toggles[slot0.contextData.page or slot1 or slot0_0.PAGE_RES], true)
end

slot0_0.SwitchPage = function(slot0, slot1)
	local slot2
	slot2 = slot0.pages[slot1]

	if slot0.page and slot0.page ~= slot2 and slot0.page:GetLoaded() then
		slot0.page:Hide()
	end

	slot2:ExecuteAction("Show")

	slot0.page = slot2

	if isa(slot2, Settings3DPage) then
		slot0.hasShow3d = true
	end

	if isa(slot2, SettingsOtherPage) and isActive(slot0.otherTip) then
		setActive(slot0.otherTip, false)
	end
end

slot0_0.OpenYostarAlertView = function(slot0)
	slot0.yostarAlertView = YostarAlertView.New(slot0._tf, slot0.event, {
		isLinkMode = true,
		isDestroyOnClose = true
	})

	slot0.yostarAlertView:Load()
	slot0.yostarAlertView:ActionInvoke("Show")
end

slot0_0.CloseYostarAlertView = function(slot0)
	if slot0.yostarAlertView and slot0.yostarAlertView:CheckState(BaseSubView.STATES.INITED) then
		slot0.yostarAlertView:Destroy()
	end
end

slot0_0.onBackPressed = function(slot0)
	local slot1
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	slot1 = GameObject.Find("OverlayCamera/Overlay/UIMain/DialogPanel")

	if isActive(slot1) then
		triggerButton(slot1.transform:Find("dialog/title/back"))

		return
	end

	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	if slot0.hasShow3d then
		GraphicSettingConst.SettingQuality()
	end

	for slot4, slot5 in pairs(slot0.pages) do
		slot5:Destroy()
	end

	if slot0.descWindow then
		slot0.descWindow:Destroy()

		slot0.descWindow = nil
	end

	slot0.page = nil
	slot0.pages = nil
end

return slot0_0
