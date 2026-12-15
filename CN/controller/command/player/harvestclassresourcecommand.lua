slot0 = class("HarvestClassResourceCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot4_1 = getProxy(NavalAcademyProxy):GetClassVO()
	slot5_1 = slot4_1:GetCanGetResCnt()

	if slot5_1 <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("player_harvestResource_error_fullBag"))

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(22009, {
		type = 0
	}, 22010, function (slot0)
		local slot1, slot2, slot3, slot5
		if slot0.result == 0 then
			slot1 = slot4_1:GetTarget()
			slot2 = slot4_1:GetResourceType()
			slot3 = Drop.New({
				type = DROP_TYPE_ITEM,
				id = slot2,
				count = slot5_1
			})

			slot0_1:sendNotification(GAME.ADD_ITEM, slot3)

			slot5 = getProxy(PlayerProxy):getData()

			slot5:consume({
				[id2res(PlayerConst.ResClassField)] = slot5_1 * slot1
			})
			getProxy(PlayerProxy):updatePlayer(slot5)
			pg.TipsMgr.GetInstance():ShowTips(i18n("commission_get_award", slot3:getConfig("name"), slot5_1))
			getProxy(NavalAcademyProxy):getCourse():SetProficiency(slot0.exp_in_well)
			slot0_1:sendNotification(GAME.HARVEST_CLASS_RES_DONE, {
				award = slot3,
				value = slot5_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
