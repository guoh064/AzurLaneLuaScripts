slot0 = class("ServerStateChecker")

slot0.Execute = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = {
		true
	}

	seriesAsync({
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:DoCheck(slot2_1, slot0)
		end
	}, function ()
		slot1_1(slot2_1[1])
	end)
end

slot0.DoCheck = function(slot0, slot1_1, slot2_1)
	local slot3
	if IsUnityEditor then
		slot1_1[1] = false

		slot2_1()

		return
	end

	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Connect(NetConst.GATEWAY_HOST, NetConst.GATEWAY_PORT, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(10018, {
			arg = 0
		}, 10019, function (slot0)
			local slot1, slot2
			pg.ConnectionMgr.GetInstance():Disconnect()

			slot1 = ipairs
			slot2 = slot0.serverlist or {}

			for slot4, slot5 in slot1(slot2) do
				if slot5.state ~= Server.STATUS.VINDICATE then
					slot1_1[1] = false

					break
				end
			end

			slot2_1()
		end)
	end)
end

return slot0
