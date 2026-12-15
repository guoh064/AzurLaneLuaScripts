local slot0_0
slot0_0 = class("NewSettingsMediator", import("..base.ContextMediator"))
slot0_0.SHOW_DESC = "NewSettingsMediator:SHOW_DESC"
slot0_0.ON_LOGOUT = "NewSettingsMediator:ON_LOGOUT"
slot0_0.ON_SECON_PWD_STATE_CHANGE = "NewSettingsMediator:ON_SECON_PWD_STATE_CHANGE"
slot0_0.OPEN_YOSTAR_ALERT_VIEW = "NewSettingsMediator:OPEN_YOSTAR_ALERT_VIEW"
slot0_0.SelectGraphicSettingLevel = "NewSettingsMediator:SelectGraphicSettingLevel"
slot0_0.SelectCustomGraphicSetting = "NewSettingsMediator:SelectCustomGraphicSetting"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.ON_LOGOUT, function (slot0)
		slot0_1:sendNotification(GAME.LOGOUT, {
			code = 0
		})
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		slot0_0.SHOW_DESC,
		slot0_0.ON_SECON_PWD_STATE_CHANGE,
		slot0_0.OPEN_YOSTAR_ALERT_VIEW,
		slot0_0.SelectGraphicSettingLevel,
		slot0_0.SelectCustomGraphicSetting,
		GAME.EXCHANGECODE_USE_SUCCESS,
		GAME.ON_GET_TRANSCODE,
		GAME.ON_SOCIAL_LINKED,
		GAME.ON_SOCIAL_UNLINKED,
		GAME.CHANGE_RANDOM_SHIP_MODE_DONE,
		GAME.ON_APPLICATION_PAUSE
	}
end

slot0_0.handleNotification = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:getName()
	slot3 = slot1:getBody()

	if slot2 == slot0_0.SHOW_DESC then
		slot0.viewComponent:OnShowDescWindow(slot3)
	elseif slot2 == GAME.EXCHANGECODE_USE_SUCCESS then
		slot0.viewComponent:OnClearExchangeCode()
	elseif slot2 == GAME.ON_GET_TRANSCODE then
		slot0.viewComponent:OnShowTranscode(slot3.transcode)
	elseif slot2 == GAME.ON_SOCIAL_LINKED or slot2 == GAME.ON_SOCIAL_UNLINKED then
		slot0.viewComponent:OnCheckAllAccountState()
		slot0.viewComponent:CloseYostarAlertView()
		pg.UIMgr.GetInstance():LoadingOff()
	elseif slot2 == slot0_0.ON_SECON_PWD_STATE_CHANGE then
		slot0.viewComponent:OnSecondPwdStateChange()
	elseif slot2 == slot0_0.OPEN_YOSTAR_ALERT_VIEW then
		slot0.viewComponent:OpenYostarAlertView()
	elseif slot2 == GAME.CHANGE_RANDOM_SHIP_MODE_DONE then
		slot0.viewComponent:OnRandomFlagShipModeUpdate()
	elseif slot2 == slot0_0.SelectGraphicSettingLevel then
		slot0.viewComponent:OnSelectGraphicSettingLevel()
	elseif slot2 == slot0_0.SelectCustomGraphicSetting then
		slot0.viewComponent:OnSelectCustomGraphicSetting()
	elseif slot2 == GAME.ON_APPLICATION_PAUSE then
		slot0.viewComponent:OnApplicationPause()
	end
end

return slot0_0
