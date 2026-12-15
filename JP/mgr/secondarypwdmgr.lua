local slot0_0, slot1_0, slot2_0
pg = pg or {}
slot0_0 = pg
slot0_0.SecondaryPWDMgr = singletonClass("SecondaryPWDMgr")
slot1_0 = slot0_0.SecondaryPWDMgr
slot1_0.UNLOCK_SHIP = 1
slot1_0.UNLOCK_COMMANDER = 2
slot1_0.RESOLVE_EQUIPMENT = 3
slot1_0.CREATE_INHERIT = 4
slot1_0.CLOSE_PASSWORD = 98
slot1_0.SET_PASSWORD = 99
slot1_0.CHANGE_SETTING = 100

slot2_0 = function()
	local slot0
	if not PLATFORM_CODE then
		return
	end

	slot0 = {
		slot1_0.UNLOCK_SHIP,
		slot1_0.RESOLVE_EQUIPMENT
	}

	if PLATFORM_CODE ~= PLATFORM_US then
		table.insert(slot0, 2, slot1_0.UNLOCK_COMMANDER)
	end

	if PLATFORM_CODE == PLATFORM_JP then
		-- Nothing
	end

	return slot0
end

slot1_0.Init = function(slot0, slot1)
	slot1_0.LIMITED_OPERATION = slot2_0()

	if slot1 then
		slot1()
	end
end

slot1_0.LimitedOperation = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7
	slot4 = getProxy(SecondaryPWDProxy)
	slot5 = slot4:getRawData()

	if not table.contains(slot5.system_list, slot1) then
		if slot3 then
			slot3()
		end

		return
	end

	if slot5.state == 0 then
		if slot3 then
			slot3()
		end

		return
	end

	slot6, slot7 = slot4:GetPermissionState()

	if not slot6 then
		slot0:ShowWarningWindow()
		slot0_0.m02:sendNotification(GAME.CANCEL_LIMITED_OPERATION)

		return
	end

	if slot5.state == 2 then
		if slot3 then
			slot3()
		end

		return
	end

	slot0:LoadLayer(Context.New({
		mediator = SecondaryPasswordMediator,
		viewComponent = SecondaryPasswordLayer,
		data = {
			mode = SecondaryPasswordLayer.InputView,
			type = slot1,
			info = slot2,
			callback = slot3
		}
	}))
end

slot1_0.ChangeSetting = function(slot0, slot1, slot2)
	local slot3, slot5, slot6
	slot3 = getProxy(SecondaryPWDProxy)

	if table.equal(slot1, slot3:getRawData().system_list) then
		return
	end

	slot5, slot6 = slot3:GetPermissionState()

	if not slot5 then
		slot0:ShowWarningWindow()
		slot0_0.m02:sendNotification(GAME.CANCEL_LIMITED_OPERATION)

		return
	end

	slot0:LoadLayer(Context.New({
		mediator = SecondaryPasswordMediator,
		viewComponent = SecondaryPasswordLayer,
		data = {
			mode = SecondaryPasswordLayer.InputView,
			type = #slot1 == 0 and slot1_0.CLOSE_PASSWORD or slot1_0.CHANGE_SETTING,
			settings = slot1,
			callback = slot2
		}
	}))
end

slot1_0.SetPassword = function(slot0, slot1)
	if getProxy(SecondaryPWDProxy):getRawData().state > 0 then
		return
	end

	slot0:LoadLayer(Context.New({
		mediator = SecondaryPasswordMediator,
		viewComponent = SecondaryPasswordLayer,
		data = {
			mode = SecondaryPasswordLayer.SetView,
			type = slot1_0.SET_PASSWORD,
			settings = slot1_0.LIMITED_OPERATION,
			callback = slot1
		}
	}))
end

slot1_0.LoadLayer = function(slot0, slot1)
	local slot3
	slot3 = getProxy(ContextProxy):getCurrentContext()
	slot3 = slot3:getContextByMediator(slot3.mediator)

	while slot3.parent do
		slot3 = slot3.parent
	end

	slot0_0.m02:sendNotification(GAME.LOAD_LAYERS, {
		parentContext = slot3,
		context = slot1
	})
end

slot1_0.ShowWarningWindow = function(slot0)
	slot0_0.MsgboxMgr.GetInstance():ShowMsgBox({
		mode = "showresttime",
		title = "warning",
		hideNo = true,
		type = MSGBOX_TYPE_SECONDPWD
	})
end

slot1_0.FetchData = function(slot0)
	slot0_0.m02:sendNotification(GAME.FETCH_PASSWORD_STATE)
end

slot1_0.IsNormalOp = function(slot0, slot1)
	if not slot1 then
		return false
	end

	return table.contains(slot1_0.LIMITED_OPERATION, slot1)
end

slot1_0.Dispose = function(slot0)
end

return slot1_0
