slot0 = class("ReSelectTecTargetCatchupCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().charID
	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(63013, {
		target = slot3_1
	}, 63014, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(TechnologyProxy)

			slot1:setCurCatchupTecInfo(slot1:getNewestCatchupTecID(), slot3_1)
			slot0_1:sendNotification(GAME.RESELECT_TEC_TARGET_CATCHUP_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips("Error Code" .. slot0.result)
		end
	end)
end

return slot0
