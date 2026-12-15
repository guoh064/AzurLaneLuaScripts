local slot0_0
slot0_0 = class("Dorm3dSettingScene", import("view.Setting.NewSettingsScene"))

slot0_0.getUIName = function(slot0)
	return "Dorm3dSettingUI"
end

slot0_0.init = function(slot0)
	slot0.backBtn = slot0._tf:Find("blur_panel/adapt/top/back_btn")
	slot0.pages = {
		Settings3DPage.New(slot0._tf:Find("pages"), slot0.event, slot0.contextData)
	}
	slot0.toggles = {
		slot0._tf:Find("blur_panel/adapt/left_length/threeD")
	}
	slot0.otherTip = slot0.toggles[1]:Find("tip")
	slot0.descWindow = SettingsMsgBosPage.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	slot0_1:SwitchPage(1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0_0.onBackPressed = function(slot0)
	slot0:closeView()
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0_0.super.willExit(slot0)
end

return slot0_0
