local slot0_0
slot0_0 = class("SecondaryPasswordMediator", import("view.base.ContextMediator"))
slot0_0.CONFIRM_PASSWORD = "SecondaryPasswordMediator:CONFIRM_PASSWORD"
slot0_0.SET_PASSWORD = "SecondaryPasswordMediator:SET_PASSWORD"
slot0_0.CANCEL_OPERATION = "SecondaryPasswordMediator:CANCEL_OPERATION"

slot0_0.register = function(slot0_1)
	slot0_1:bind(slot0_0.CONFIRM_PASSWORD, function (slot0, slot1)
		if slot0_1.contextData.type == pg.SecondaryPWDMgr.CHANGE_SETTING or slot0_1.contextData.type == pg.SecondaryPWDMgr.CLOSE_PASSWORD then
			slot0_1:sendNotification(GAME.SET_PASSWORD_SETTINGS, {
				pwd = slot1,
				settings = slot0_1.contextData.settings
			})
		else
			slot0_1:sendNotification(GAME.CONFIRM_PASSWORD, {
				pwd = slot1
			})
		end
	end)
	slot0_1:bind(slot0_0.SET_PASSWORD, function (slot0, slot1, slot2)
		slot2 = slot0_0.ClipUnicodeStr(slot2, 20)

		slot0_1:sendNotification(GAME.SET_PASSWORD, {
			pwd = slot1,
			tip = slot2,
			settings = slot0_1.contextData.settings
		})
	end)
	slot0_1:bind(slot0_0.CANCEL_OPERATION, function ()
		slot0_1:sendNotification(GAME.CANCEL_LIMITED_OPERATION)
	end)
end

slot0_0.listNotificationInterests = function(slot0)
	return {
		GAME.CONFIRM_PASSWORD_DONE,
		GAME.SET_PASSWORD_SETTINGS_DONE,
		GAME.FETCH_PASSWORD_STATE_DONE,
		GAME.SET_PASSWORD_DONE
	}
end

slot0_0.handleNotification = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot1:getName()
	slot3 = slot1:getBody()
	slot4 = getProxy(SecondaryPWDProxy)
	slot5 = slot4:getRawData()

	if slot2 == GAME.FETCH_PASSWORD_STATE_DONE then
		if not slot4:GetPermissionState() then
			slot0_1:sendNotification(GAME.CANCEL_LIMITED_OPERATION)
			pg.MsgboxMgr.GetInstance():ShowMsgBox({
				title = "warning",
				mode = "showresttime",
				hideNo = true,
				type = MSGBOX_TYPE_SECONDPWD,
				onPreShow = function ()
					slot0_1.viewComponent:emit(BaseUI.ON_CLOSE)
				end
			})
		end
	elseif slot2 == GAME.CONFIRM_PASSWORD_DONE or slot2 == GAME.SET_PASSWORD_SETTINGS_DONE then
		slot6 = slot3.result

		if slot6 > 0 then
			if slot6 == 9 then
				slot5.fail_count = slot5.fail_count + 1

				if slot5.fail_count >= 5 then
					slot0_1:sendNotification(GAME.FETCH_PASSWORD_STATE)
				else
					pg.TipsMgr.GetInstance():ShowTips(string.format(i18n("secondarypassword_incorrectpwd_error"), 5 - slot5.fail_count))
				end
			elseif slot6 == 40 or slot6 == 1 then
				slot0_1:sendNotification(GAME.FETCH_PASSWORD_STATE)
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot6))
			end

			slot0_1.viewComponent:UpdateView()
			slot0_1.viewComponent:ClearInputs()
		else
			slot0_1:CloseAndCallback()
		end
	elseif slot2 == GAME.SET_PASSWORD_DONE then
		slot6 = slot3.result

		if slot6 > 0 then
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot6))
			slot0_1:sendNotification(GAME.FETCH_PASSWORD_STATE)
		else
			slot0_1:CloseAndCallback()
		end
	end
end

slot0_0.CloseAndCallback = function(slot0)
	local slot1
	slot1 = slot0.contextData.callback

	slot0.viewComponent:emit(BaseUI.ON_CLOSE)

	if slot1 then
		slot1()
	end
end

slot0_0.ClipUnicodeStr = function(slot0, slot1)
	local slot4
	slot2, slot3 = utf8_to_unicode(slot0)

	if slot1 < slot3 then
		slot4 = string.sub(slot2, 1, -7)
		slot5, slot6 = utf8_to_unicode(unicode_to_utf8(slot4))

		while slot1 < slot6 - 1 do
			slot4 = string.sub(slot4, 1, -7)
			slot5, slot6 = utf8_to_unicode(unicode_to_utf8(slot4))
		end

		return string.sub(unicode_to_utf8(slot4), 1, -2)
	end

	return slot0
end

return slot0_0
