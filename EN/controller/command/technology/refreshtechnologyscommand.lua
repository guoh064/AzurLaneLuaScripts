slot0 = class("RefreshTechnologysCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(TechnologyProxy)

	if slot3_1.refreshTechnologysFlag ~= 0 then
		return
	end

	if tobool(slot3_1:getActivateTechnology()) then
		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(63007, {
		type = 1
	}, 63008, function (slot0)
		if slot0.result == 0 then
			slot3_1:updateTechnologys(slot0.refresh_list)
			slot3_1:updateRefreshFlag(1)
			slot0_1:sendNotification(GAME.REFRESH_TECHNOLOGYS_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("technology_refresh_sucess"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("technology_refresh_erro") .. slot0.result)
		end
	end)
end

return slot0
