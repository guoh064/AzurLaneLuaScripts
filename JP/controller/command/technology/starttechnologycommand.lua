slot0 = class("StartTechnologyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot7, slot8, slot9, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4 = slot2.pool_id
	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getTechnologyById(slot3)

	if not slot6_1 then
		return
	end

	if tobool(slot5_1:getActivateTechnology()) then
		return
	end

	slot7, slot8 = slot6_1:hasResToStart()

	if not slot7 then
		pg.TipsMgr.GetInstance():ShowTips(slot8)

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(63001, {
		tech_id = slot3,
		refresh_id = slot4
	}, 63002, function (slot0)
		if slot0.result == 0 then
			for slot5, slot6 in ipairs(slot6_1:getConfig("consume")) do
				slot0_1:sendNotification(GAME.CONSUME_ITEM, Drop.Create(slot6))
			end

			slot6_1:start(slot0.time)
			slot5_1:updateTechnology(slot6_1)
			slot0_1:sendNotification(GAME.START_TECHNOLOGY_DONE, {
				technologyId = slot6_1.id
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("technology_start_up"))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("technology_start_erro") .. slot0.result)
		end
	end)
end

return slot0
