local slot1, slot0_0, slot2_0
pg = pg or {}
slot0_0 = pg
slot0_0.SendWindow = class("SendWindow")
slot1 = slot0_0.SendWindow
slot2_0 = nil

slot1.Ctor = function(slot0, slot1, slot2)
	slot0.connectionMgr = slot1
	slot0.packetIdx = defaultValue(slot2, 0)
	slot0.isSending = false
	slot0.toSends = {}
	slot0.retryCount = 0
	slot2_0 = {}
end

slot1.setPacketIdx = function(slot0, slot1)
	slot0.packetIdx = slot1
end

slot1.getPacketIdx = function(slot0)
	return slot0.packetIdx
end

slot1.incPacketIdx = function(slot0)
	slot0.packetIdx = slot0.packetIdx + 1
end

slot1.Queue = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5, slot6, slot7)
	table.insert(slot0_1.toSends, {
		slot1,
		slot2_1,
		slot3_1,
		slot4_1 and function (slot0)
			table.remove(slot0_1.toSends, 1)
			slot4_1(slot0)

			if slot0 and slot0.result and slot0.result == 0 or slot3_1 == 20012 then
				slot0_0.SeriesGuideMgr.GetInstance():receiceProtocol(slot3_1, slot2_1, slot0)
			end
		end,
		slot5,
		slot6,
		slot7
	})

	if slot0_1.isSending then
		return
	end

	slot0_1:StartSend()
end

slot1.RemoveLoginPacket = function(slot0)
	if #slot0.toSends > 0 and slot0.toSends[1][1] == 10022 then
		table.remove(slot0.toSends, 1)
	end
end

slot1.StartSend = function(slot0)
	if #slot0.toSends > 0 then
		slot0:Send(unpack(slot0.toSends[1]))
	else
		warning("No more packets to send.")
	end
end

slot1.Send = function(slot0_1, slot1_1, slot2, slot3, slot4_1, slot5, slot6_1, slot7)
	local slot8, slot10, slot12, slot9_1, slot11_1
	slot0_1.isSending = true
	slot0_1.currentCS = slot1_1

	if slot0_1.connectionMgr:isConnecting() then
		slot0_1.connectionMgr.needStartSend = true

		return
	end

	slot8 = slot0_1.connectionMgr:getConnection()

	if not slot8 then
		slot0_1.connectionMgr.needStartSend = true

		slot0_1.connectionMgr:Reconnect(function ()
		end)

		return
	end

	slot5 = defaultValue(slot5, true)
	slot6_1 = defaultValue(slot6_1, true)
	slot7 = defaultValue(slot7, SEND_TIMEOUT)
	slot9_1 = slot0_1:getPacketIdx()

	if slot3 ~= nil then
		local slot10_1
		slot0_0.UIMgr.GetInstance():LoadingOn()

		slot10_1 = nil
		slot10_1 = slot5 and slot3 .. "_" .. slot9_1 or slot3

		slot2_0[slot10_1] = function (slot0)
			slot0_1.isSending = false

			slot0_0.UIMgr.GetInstance():LoadingOff()
			slot0_1.connectionMgr:resetHBTimer()

			if slot0_1.timer then
				slot0_1.timer:Stop()

				slot0_1.timer = nil
			end

			slot4_1(slot0)

			if slot6_1 and not slot0_1.isSending and #slot0_1.toSends > 0 then
				slot0_1:StartSend()
			end
		end

		slot0_1.timer = Timer.New(function ()
			slot0_0.UIMgr.GetInstance():LoadingOff()

			slot2_0[slot10_1] = nil

			slot0_1:setPacketIdx(slot9_1)

			if slot0_1.retryCount > 3 then
				slot0_1.connectionMgr.onDisconnected(false, DISCONNECT_TIME_OUT)

				slot0_1.retryCount = 0
			end

			if PLATFORM_CODE == PLATFORM_CHT then
				slot0_1.connectionMgr.SwitchProxy()
			end

			warning("Network is timedOut, resend: " .. slot9_1 .. ", protocal: " .. slot1_1)

			slot0_1.retryCount = slot0_1.retryCount + 1

			slot0_1:StartSend()
		end, slot7, 1)

		slot0_1.timer:Start()
	else
		slot5 = false
	end

	slot10 = slot0_0.Packer.GetInstance()
	slot11_1 = slot10
	slot10 = slot10.GetProtocolWithName(slot11_1, "cs_" .. slot1_1)

	slot11_1 = function(slot0, slot1)
		for slot5, slot6 in pairs(slot1) do
			if type(slot6) == "table" then
				if slot0[slot5].add then
					for slot10, slot11 in ipairs(slot6) do
						slot11_1(slot0[slot5]:add(), slot11)
					end
				elseif slot0[slot5].append then
					for slot10, slot11 in ipairs(slot6) do
						slot0[slot5]:append(slot11)
					end
				else
					slot11_1(slot0[slot5], slot6)
				end
			else
				slot0[slot5] = slot6
			end
		end
	end

	slot12 = slot10:GetMessage()

	slot11_1(slot12, slot2)

	if slot5 then
		slot8:Send(slot0_0.Packer.GetInstance():Pack(slot9_1, slot10:GetId(), slot12))
		originalPrint("Network sent protocol: " .. slot1_1 .. " with idx: " .. slot9_1)
		slot0_1:incPacketIdx()
	else
		slot8:Send(slot0_0.Packer.GetInstance():Pack(0, slot10:GetId(), slot12))

		if slot1_1 ~= 21211 then
			originalPrint("Network sent protocol: " .. slot1_1 .. " without idx")
		end
	end

	if not slot3 then
		table.remove(slot0_1.toSends, 1)

		if #slot0_1.toSends > 0 then
			slot0_1:StartSend()
		else
			slot0_1.isSending = false
		end
	end
end

slot1.stopTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot1.onData = function(slot0)
	local slot1, slot2
	if slot0.cmd ~= 21212 then
		originalPrint("Network Receive idx: " .. slot0.idx .. " cmd: " .. slot0.cmd)
	end

	slot1 = slot0_0.Packer.GetInstance():Unpack(slot0.cmd, slot0:getLuaStringBuffer())
	slot2 = slot0.cmd .. "_" .. slot0.idx

	if slot2_0[slot2] then
		slot2_0[slot2] = nil

		slot2_0[slot2](slot1)
	elseif slot2_0[slot0.cmd] then
		slot2_0[slot0.cmd] = nil

		slot2_0[slot0.cmd](slot1)
	end
end
