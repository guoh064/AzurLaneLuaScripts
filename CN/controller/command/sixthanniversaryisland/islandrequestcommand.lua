slot0 = class("IslandRequestCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot4, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = pg.TimeMgr.GetInstance()
	slot3_1 = slot3_1:GetServerTime()
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(26108, {
		act_id = slot2_1.act_id
	}, 26109, function (slot0)
		local slot1
		if slot0.ret == 0 then
			slot1 = getProxy(SixthAnniversaryIslandProxy)
			slot1.timeStamp = slot3_1
			slot1.nodeDic = {}

			for slot5, slot6 in ipairs(slot0.node_list) do
				slot1.nodeDic[slot6.id] = IslandNode.New(slot6)
			end

			existCall(slot2_1.callback)
			pg.m02:sendNotification(GAME.REQUEST_NODE_LIST_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips("Request island data failed:" .. slot0.result)
		end
	end)
end

return slot0
