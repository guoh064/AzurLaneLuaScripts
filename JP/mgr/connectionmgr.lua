local slot2, slot0_0, slot1_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0
pg = pg or {}
slot0_0 = pg
slot0_0.ConnectionMgr = singletonClass("ConnectionMgr")
slot1_0 = slot0_0.ConnectionMgr
slot2 = createLog("ConnectionMgr", LOG_CONNECTION)
slot3_0, slot4_0, slot5_0, slot6_0 = nil
slot7_0 = false
slot8_0 = {}
slot9_0, slot10_0, slot11_0, slot12_0 = nil
slot1_0.needStartSend = false
slot13_0, slot14_0, slot15_0, slot16_0 = nil

slot1_0.Connect = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4)
	slot1_0.erroCode = slot4
	slot16_0 = slot3_1
	slot3_0 = Connection.New(slot1_1, slot2_1)

	slot0_0.UIMgr.GetInstance():LoadingOn()
	slot3_0.onConnected:AddListener(function ()
		local slot0
		slot0_0.UIMgr.GetInstance():LoadingOff()
		originalPrint("Network Connected.")

		slot5_0 = slot1_1
		slot6_0 = slot2_1
		slot0 = slot4_0
		slot4_0 = slot0 or slot0_0.SendWindow.New(slot0_1, 0)

		slot3_0.onData:AddListener(slot4_0.onData)

		if PLATFORM_CODE == PLATFORM_CHT then
			slot13_0 = slot0_0.IPAddress.New()
		end

		slot15_0 = -1
		slot7_0 = true
		slot10_0 = false

		slot3_1()
		slot0_1:resetHBTimer()
	end)
	slot3_0.onData:AddListener(slot0_1.onData)
	slot3_0.onError:AddListener(slot0_1.onError)
	slot3_0.onDisconnected:AddListener(slot0_1.onDisconnected)

	slot10_0 = true

	slot3_0:Connect()
	originalPrint("connect to - " .. slot1_1 .. ":" .. slot2_1)
end

slot1_0.ConnectByProxy = function(slot0)
	VersionMgr.Inst:SetUseProxy(true)

	if slot0:GetLastHost() ~= nil and slot0:GetLastPort() ~= "" then
		originalPrint("switch proxy! reason: first connect error")
		slot0:Connect(slot0:GetLastHost(), slot0:GetLastPort(), slot16_0)
	else
		originalPrint("not proxy -> logout")
		slot0_0.m02:sendNotification(GAME.LOGOUT, {
			code = slot1_0.erroCode or 3
		})
	end
end

slot1_0.ConnectByDomain = function(slot0, slot1, slot2)
	slot0:Connect(LuaHelper.getHostByDomain(slot1), DEFAULT_PORT, slot2)
end

slot1_0.Reconnect = function(slot0_1, slot1_1)
	if not slot5_0 or not slot6_0 then
		warning("Network is not connected.")

		return
	end

	if slot10_0 then
		warning("connecting, please wait...")

		return
	end

	if slot7_0 and slot3_0 ~= nil then
		warning("Network is connected.")

		return
	end

	slot11_0 = slot1_1

	slot0_1:stopHBTimer()
	slot4_0:stopTimer()
	originalPrint("reconnect --> " .. slot0_1:GetLastHost() .. ":" .. slot0_1:GetLastPort())
	slot0_1:Connect(slot0_1:GetLastHost(), slot0_1:GetLastPort(), function ()
		local slot2, slot0_2, slot1_2
		slot0_2 = getProxy(UserProxy)
		slot1_2 = slot0_2:getData()

		if slot0_0.SdkMgr.GetInstance():GetChannelUID() == "" then
			slot2 = PLATFORM_LOCAL
		end

		if not slot1_2 or not slot1_2:isLogin() then
			if slot4_0.currentCS == 10020 and slot12_0 ~= DISCONNECT_TIME_OUT then
				slot0_1.needStartSend = false

				slot4_0:StartSend()
			else
				slot0_0.m02:sendNotification(GAME.LOGOUT, {
					code = 3
				})
			end

			return
		end

		slot4_0:Send(10022, {
			platform = slot2,
			account_id = slot1_2.uid,
			server_ticket = slot1_2.token,
			serverid = slot1_2.server,
			check_key = HashUtil.CalcMD5(slot1_2.token .. AABBUDUD),
			device_id = slot0_0.SdkMgr.GetInstance():GetDeviceId()
		}, 10023, function (slot0)
			local slot1
			if slot0.result == 0 then
				originalPrint("reconnect success: " .. slot0.user_id, " - ", slot0.server_ticket)

				slot1_2.token = slot0.server_ticket

				slot0_2:setLastLogin(slot1_2)
				slot1_1()
				slot4_0:RemoveLoginPacket()

				if slot12_0 ~= DISCONNECT_TIME_OUT and slot4_0:getPacketIdx() > 0 then
					slot0_1.needStartSend = false

					slot4_0:Send(11001, {
						timestamp = 1
					}, 11002, function (slot0)
						slot0_0.TimeMgr.GetInstance():SetServerTime(slot0.timestamp, slot0.monday_0oclock_timestamp)
						slot0_0.m02:sendNotification(GAME.CHANGE_CHAT_ROOM, 0)
					end)

					slot1 = nowWorld()

					if slot1 and slot1.type ~= World.TypeBase then
						WorldConst.ReqWorldForServer()
					end

					NewEducateHelper.ReqDataForServer()
				elseif slot0_1.needStartSend then
					slot0_1.needStartSend = false

					slot4_0:StartSend()
				end

				slot12_0 = nil
				slot1 = getProxy(PlayerProxy)

				if slot1 and slot1:getInited() then
					slot0_0.SecondaryPWDMgr.GetInstance():FetchData()
				end

				slot0_0.NewGuideMgr.GetInstance():Resume()
				slot0_0.m02:sendNotification(GAME.ON_RECONNECTION)
				slot0_0.m02:sendNotification(GAME.ON_APPLICATION_PAUSE, false)
			else
				originalPrint("reconnect failed: " .. slot0.result)
				slot0_0.m02:sendNotification(GAME.LOGOUT, {
					code = 199,
					tip = slot0.result
				})
			end
		end, false, false)
	end)
end

slot1_0.onDisconnected = function(slot0, slot1)
	originalPrint("Network onDisconnected: " .. tostring(slot0))

	slot12_0 = slot1

	if slot3_0 then
		if not slot0 then
			slot3_0.onDisconnected:RemoveAllListeners()
		end

		slot3_0:Dispose()

		slot3_0 = nil
	end

	if slot0 then
		slot7_0 = false
	end

	if slot10_0 then
		slot0_0.UIMgr.GetInstance():LoadingOff()
	end

	slot10_0 = false
end

slot1_0.onData = function(slot0)
	local slot1
	if slot8_0[slot0.cmd] then
		slot1 = slot0_0.Packer.GetInstance():Unpack(slot0.cmd, slot0:getLuaStringBuffer())

		for slot5, slot6 in ipairs(slot8_0[slot0.cmd]) do
			slot6(slot1)
		end
	end
end

slot1_0.onError = function(slot0)
	local slot1, slot4, slot2_1
	slot0 = tostring(slot0)

	originalPrint("Network Error: " .. slot0)

	if slot3_0 then
		slot3_0:Dispose()

		slot3_0 = nil
	end

	slot1 = function()
		slot0_0.m02:sendNotification(GAME.LOGOUT, {
			code = slot1_0.erroCode or 3
		})
	end

	slot2_1 = function()
	end

	if slot10_0 then
		slot10_0 = false
		slot2_1 = slot11_0
	end

	slot0_0.ConnectionMgr.GetInstance():CheckProxyCounter()

	if slot5_0 and slot6_0 then
		slot0_0.ConnectionMgr.GetInstance():stopHBTimer()

		if table.contains({
			"NotSocket"
		}, slot0) then
			slot0_0.ConnectionMgr.GetInstance():Reconnect(slot2_1)
		else
			slot4 = slot0_0.MsgboxMgr.GetInstance()

			slot4:ShowMsgBox({
				modal = true,
				content = i18n("reconnect_tip", slot0),
				onYes = function ()
					slot0_0.ConnectionMgr.GetInstance():Reconnect(slot2_1)
				end,
				onNo = slot1
			})
			slot0_0.NewStoryMgr.GetInstance():Stop()
			slot0_0.NewGuideMgr.GetInstance():Pause()
		end
	else
		slot0_0.ConnectionMgr.GetInstance():ConnectByProxy()
	end
end

slot1_0.Send = function(slot0, slot1, slot2, slot3, slot4_1, slot5, slot6)
	local slot7
	slot7 = function(slot0)
		if slot0.result == 9998 then
			slot0_0.m02:sendNotification(GAME.EXTRA_PROTO_RESULT, {
				result = slot0.result
			})
		else
			slot4_1(slot0)
		end
	end

	if not slot4_0 then
		warning("sendWindow is nil. msgid " .. slot1)

		return
	end

	slot4_0:Queue(slot1, slot2, slot3, slot7, slot5, nil, slot6)
end

slot1_0.setPacketIdx = function(slot0, slot1)
	slot4_0:setPacketIdx(slot1)
end

slot1_0.On = function(slot0, slot1, slot2)
	if slot8_0[slot1] == nil then
		slot8_0[slot1] = {}
	end

	table.insert(slot8_0[slot1], slot2)
end

slot1_0.Off = function(slot0, slot1, slot2)
	if slot8_0[slot1] == nil then
		return
	end

	if slot2 == nil then
		slot8_0[slot1] = nil
	else
		for slot6, slot7 in ipairs(slot8_0[slot1]) do
			if slot7 == slot2 then
				table.remove(slot8_0[slot1], slot6)

				break
			end
		end
	end
end

slot1_0.Disconnect = function(slot0)
	slot0:stopHBTimer()

	slot8_0 = {}

	originalPrint("Manually Disconnect !!!")

	if slot3_0 then
		slot3_0:Dispose()

		slot3_0 = nil
	end

	slot5_0 = nil
	slot6_0 = nil
	lastProxyHost = nil
	lastProxyPort = nil
	slot4_0 = nil
	slot7_0 = false
end

slot1_0.getConnection = function(slot0)
	return slot3_0
end

slot1_0.isConnecting = function(slot0)
	return slot10_0
end

slot1_0.isConnected = function(slot0)
	return slot7_0
end

slot1_0.stopHBTimer = function(slot0)
	if slot9_0 then
		slot9_0:Stop()

		slot9_0 = nil
	end
end

slot1_0.resetHBTimer = function(slot0_1)
	slot0_1:stopHBTimer()

	slot9_0 = Timer.New(function ()
		slot14_0 = TimeUtil.GetSystemTime()

		slot0_1:Send(10100, {
			need_request = 1
		}, 10101, function (slot0)
			local slot1
			slot1 = TimeUtil.GetSystemTime() - slot14_0

			if slot15_0 == -1 then
				slot15_0 = slot1
			else
				slot15_0 = (slot1 + slot15_0) / 2
			end
		end, false)
	end, HEART_BEAT_TIMEOUT, -1, true)

	slot9_0:Start()
end

slot1_0.GetPingDelay = function(slot0)
	return slot15_0
end

slot17_0 = 0
slot18_0 = 2
slot19_0, slot20_0 = nil

slot1_0.SetProxyHost = function(slot0, slot1, slot2)
	slot19_0 = slot1
	slot20_0 = slot2

	originalPrint("Proxy host --> " .. slot19_0 .. ":" .. slot20_0)
end

slot1_0.GetLastHost = function(slot0)
	if VersionMgr.Inst:OnProxyUsing() and slot19_0 ~= nil and slot19_0 ~= "" then
		return slot19_0
	end

	return slot5_0
end

slot1_0.GetLastPort = function(slot0)
	if VersionMgr.Inst:OnProxyUsing() and slot20_0 ~= nil and slot20_0 ~= 0 then
		return slot20_0
	end

	return slot6_0
end

slot1_0.CheckProxyCounter = function(slot0)
	slot17_0 = slot17_0 + 1

	originalPrint("proxyCounter: " .. slot17_0)

	if not VersionMgr.Inst:OnProxyUsing() then
		if slot17_0 == slot18_0 then
			originalPrint("switch proxy! reason: " .. slot18_0 .. " error limit")
			VersionMgr.Inst:SetUseProxy(true)
		end
	else
		VersionMgr.Inst:SetUseProxy(false)

		slot17_0 = 0
	end
end

slot1_0.SwitchProxy = function(slot0)
	if slot13_0 and slot13_0:IsSpecialIP() then
		if not VersionMgr.Inst:OnProxyUsing() then
			originalPrint("switch proxy! reason: tw specialIP send timeout")
			VersionMgr.Inst:SetUseProxy(true)
		else
			VersionMgr.Inst:SetUseProxy(false)
		end

		slot1_0.onDisconnected(false, DISCONNECT_TIME_OUT)
	end
end
