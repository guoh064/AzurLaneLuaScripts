slot0 = class("SelectTecTargetCatchupCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot4_1
	slot2_1 = slot1:getBody()
	slot4_1 = slot2_1.charID
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(63011, {
		version = slot2_1.tecID,
		target = slot4_1
	}, 63012, function (slot0)
		local slot1, slot2, slot3
		if slot0.result == 0 then
			slot1 = getProxy(TechnologyProxy)
			slot2 = slot2_1.tecID
			slot3 = slot4_1

			if slot4_1 ~= 0 then
				slot1:setCurCatchupTecInfo(slot2, slot3)
			end

			slot0_1:sendNotification(GAME.SELECT_TEC_TARGET_CATCHUP_DONE, {
				tecID = slot2
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("Error Code" .. slot0.result)
		end
	end)
end

return slot0
