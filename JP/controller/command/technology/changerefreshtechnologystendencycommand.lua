slot0 = class("ChangeRefreshTechnologysTendencyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.pool_id
	slot4_1 = slot2.tendency
	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(63009, {
		id = slot3_1,
		target = slot4_1
	}, 63010, function (slot0)
		if slot0.result == 0 then
			getProxy(TechnologyProxy):setTendency(slot3_1, slot4_1)
			slot0_1:sendNotification(GAME.CHANGE_REFRESH_TECHNOLOGYS_TENDENCY_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("change_technology_refresh_erro") .. slot0.result)
		end
	end)
end

return slot0
