slot0 = class("IslandFlowerFieldGetAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(11202, {
		cmd = 1,
		activity_id = slot2_1.act_id
	}, 11203, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = getProxy(ActivityProxy)
			slot2 = slot1:getActivityById(slot2_1.act_id)
			slot2.data1 = slot0.number[1]
			slot2.data2 = slot0.number[2]

			slot1:updateActivity(slot2)

			slot3 = PlayerConst.addTranDrop(slot0.award_list)

			pg.m02:sendNotification(GAME.ISLAND_FLOWER_GET_DONE, {
				isAuto = slot2_1.isAuto,
				awards = slot3
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("flower award get failed:" .. slot0.result)
		end
	end)
end

return slot0
