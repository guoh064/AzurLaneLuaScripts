slot0 = class("SculptureActivityOpCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot8, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.state
	slot5_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_SCULPTURE)

	if not slot5_1 or slot5_1:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	slot6_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)

	if not slot6_1 or slot6_1:isEnd() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_activity_end"))

		return
	end

	if not slot5_1:CanEnterState(slot3_1, slot4_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_error"))

		return
	end

	if slot4_1 == SculptureActivity.STATE_UNLOCK then
		slot7, slot8 = slot5_1:_GetComsume(slot3_1)

		if slot6_1:getVitemNumber(slot7) < slot8 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("gift_act_tips", pg.activity_workbench_item[slot7].name))

			return
		end
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(11202, {
		cmd = 1,
		activity_id = slot5_1.id,
		arg1 = slot3_1,
		arg2 = slot4_1,
		arg_list = {},
		arg_list2 = {},
		kvargs1 = {}
	}, 11203, function (slot0)
		local slot1, slot2, slot3, slot4
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.award_list)

			if slot4_1 == SculptureActivity.STATE_UNLOCK then
				slot2, slot3 = slot5_1:_GetComsume(slot3_1)
				slot4 = slot6_1:getVitemNumber(slot2)

				slot6_1:addVitemNumber(slot2, 0 - slot3)
				getProxy(ActivityProxy):updateActivity(slot6_1)
			end

			slot5_1:UpdateState(slot3_1, slot4_1)
			getProxy(ActivityProxy):updateActivity(slot5_1)
			slot0_1:sendNotification(GAME.SCULPTURE_ACT_OP_DONE, {
				state = slot4_1,
				activity = slot5_1,
				id = slot3_1,
				awards = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
