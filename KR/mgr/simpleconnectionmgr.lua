local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0
pg = pg or {}
slot0_0 = pg
slot0_0.SimpleConnectionMgr = singletonClass("SimpleConnectionMgr")
slot1_0 = slot0_0.SimpleConnectionMgr
slot2_0 = createLog("SimpleConnectionMgr", false)
slot3_0, slot4_0 = nil
slot5_0 = false
slot6_0 = {}
slot7_0 = nil

slot1_0.Connect = function(slot0_1, slot1, slot2, slot3_1, slot4_1)
	slot1_0.stopTimer()

	slot3_0 = Connection.New(slot1, slot2)

	slot0_0.UIMgr.GetInstance():LoadingOn()
	slot3_0.onConnected:AddListener(function ()
		local slot0
		slot0_0.UIMgr.GetInstance():LoadingOff()
		slot2_0("Simple Network Connected.")

		slot0 = slot4_0
		slot4_0 = slot0 or slot0_0.SendWindow.New(slot0_1, 0)

		slot3_0.onData:AddListener(slot4_0.onData)

		slot5_0 = true
		slot7_0 = false

		slot3_1()
	end)
	slot3_0.onData:AddListener(slot0_1.onData)
	slot3_0.onError:AddListener(slot0_1.onError)
	slot3_0.onDisconnected:AddListener(slot0_1.onDisconnected)

	slot7_0 = true

	slot3_0:Connect()

	slot4_1 = defaultValue(slot4_1, SEND_TIMEOUT)
	slot1_0.timer = Timer.New(function ()
		if not slot5_0 then
			warning("connect timeout error (custom): " .. slot4_1)
			slot1_0.stopTimer()
			slot0_1.onDisconnected(false, DISCONNECT_TIME_OUT)

			if slot1_0.errorCB then
				slot1_0.errorCB()
			end
		end
	end, slot4_1, 1)

	slot1_0.timer:Start()
end

slot1_0.stopTimer = function()
	if slot1_0.timer then
		slot1_0.timer:Stop()

		slot1_0.timer = nil
	end
end

slot1_0.onDisconnected = function(slot0, slot1)
	slot2_0("Simple Network onDisconnected: " .. tostring(slot0))

	if slot3_0 then
		if not slot0 then
			slot3_0.onDisconnected:RemoveAllListeners()
		end

		slot3_0:Dispose()

		slot3_0 = nil
	end

	if slot0 then
		slot5_0 = false
	end

	if slot7_0 then
		slot0_0.UIMgr.GetInstance():LoadingOff()
	end

	slot7_0 = false
end

slot1_0.onData = function(slot0)
	local slot1
	if slot6_0[slot0.cmd] then
		slot1 = slot0_0.Packer.GetInstance():Unpack(slot0.cmd, slot0:getLuaStringBuffer())

		for slot5, slot6 in ipairs(slot6_0[slot0.cmd]) do
			slot6(slot1)
		end
	end
end

slot1_0.SetErrorCB = function(slot0, slot1)
	slot1_0.errorCB = slot1
end

slot1_0.onError = function(slot0)
	slot1_0.stopTimer()
	slot2_0("Simple Network Error: " .. tostring(slot0))

	if slot3_0 then
		slot3_0:Dispose()

		slot3_0 = nil
	end

	if slot7_0 then
		slot7_0 = false
	end

	if slot1_0.errorCB then
		slot1_0.errorCB()
	end
end

slot1_0.Send = function(slot0, slot1, slot2, slot3, slot4, slot5, slot6)
	if not slot5_0 then
		warning("Simple Network is not connected. msgid " .. slot1)

		return
	end

	slot4_0:Queue(slot1, slot2, slot3, slot4, slot5, nil, slot6)
end

slot1_0.setPacketIdx = function(slot0, slot1)
	slot4_0:setPacketIdx(slot1)
end

slot1_0.On = function(slot0, slot1, slot2)
	if slot6_0[slot1] == nil then
		slot6_0[slot1] = {}
	end

	table.insert(slot6_0[slot1], slot2)
end

slot1_0.Off = function(slot0, slot1, slot2)
	if slot6_0[slot1] == nil then
		return
	end

	if slot2 == nil then
		slot6_0[slot1] = nil
	else
		for slot6, slot7 in ipairs(slot6_0[slot1]) do
			if slot7 == slot2 then
				table.remove(slot6_0[slot1], slot6)

				break
			end
		end
	end
end

slot1_0.Disconnect = function(slot0)
	slot6_0 = {}

	slot2_0("Simple Network Disconnect !!!")

	if slot3_0 then
		slot3_0:Dispose()

		slot3_0 = nil
	end

	slot4_0 = nil
	slot5_0 = false
end

slot1_0.Reconnect = function(slot0, slot1)
	slot0:Disconnect()

	if slot1_0.errorCB then
		slot1_0.errorCB()
	end
end

slot1_0.resetHBTimer = function(slot0)
end

slot1_0.getConnection = function(slot0)
	return slot3_0
end

slot1_0.isConnecting = function(slot0)
	return slot7_0
end

slot1_0.isConnected = function(slot0)
	return slot5_0
end

slot1_0.SwitchProxy = function(slot0)
end
