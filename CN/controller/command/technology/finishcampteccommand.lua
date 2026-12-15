slot0 = class("FinishCampTecCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.tecID
	slot4_1 = slot2.levelID
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(64003, {
		tech_group_id = slot3_1
	}, 64004, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(TechnologyNationProxy)

			slot1:updateTecItem(slot3_1, slot4_1, 0, 0)
			slot1:setTimer()
			slot1:calculateTecBuff()
			slot0_1:sendNotification(TechnologyConst.FINISH_TEC_SUCCESS, slot3_1)
			slot1:refreshRedPoint()
			slot0_1:sendNotification(TechnologyConst.UPDATE_REDPOINT_ON_TOP)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("coloring_cell", slot0.result))
		end
	end)
end

return slot0
