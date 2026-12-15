slot0 = class("GraftingActivityOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot5, slot6, slot7, slot9, slot12, slot3_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4 = getProxy(ActivityProxy)
	slot5 = slot4:getActivityById(slot3_1)

	if not slot5 or slot5:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot6 = slot5:getConfig("config_id")
	slot7 = slot4:getActivityById(slot6)

	if slot7 and not slot7:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_not_start"))

		return
	end

	slot8_1 = pg.activity_template[slot6].type
	slot9 = pg.ConnectionMgr.GetInstance()
	slot12 = {
		activity_id = slot3_1,
		cmd = slot2.cmd or 0,
		arg1 = slot2.arg1 or 0,
		arg2 = slot2.arg2 or 0,
		arg_list = {}
	}

	slot9:Send(11202, slot12, 11203, function (slot0)
		local slot1
		if slot0.result == 0 then
			if slot0_1:IsBuildShipType(slot8_1) then
				slot0_1:UpdateActivityForBuildShip(slot3_1)
			end

			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			slot0_1:sendNotification(GAME.GRAFTING_ACT_OP_DONE, {
				linkActType = slot8_1,
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.IsBuildShipType = function(slot0, slot1)
	return slot1 == ActivityConst.ACTIVITY_TYPE_BUILDSHIP_1 or slot1 == ActivityConst.ACTIVITY_TYPE_BUILD or slot1 == ActivityConst.ACTIVITY_TYPE_NEWSERVER_BUILD
end

slot0.UpdateActivityForBuildShip = function(slot0, slot1)
	slot2 = getProxy(ActivityProxy)
	slot3 = slot2:getActivityById(slot1)
	slot3.data2 = slot3.data2 + 1

	slot2:updateActivity(slot3)
end

return slot0
