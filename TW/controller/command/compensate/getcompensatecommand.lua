slot0 = class("GetCompensateCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().callback
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(30102, {
		type = 0
	}, 30103, function (slot0)
		local slot2
		slot2 = getProxy(CompensateProxy)

		slot2:RefreshRewardList(underscore.map(slot0.time_reward_list, function (slot0)
			return CompensateData.New(slot0)
		end))
		existCall(slot3_1)
	end)
end

return slot0
