slot0 = class("SubmitTaskOneStepCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot9, slot14, slot15, slot16, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.callback
	slot4_1 = slot2.dontSendMsg
	slot5_1 = slot2.resultList
	slot6 = {}
	slot7_1 = {}
	slot8_1 = getProxy(TaskProxy)

	for slot12, slot13 in ipairs(slot5_1) do
		slot14 = slot13.id
		slot15 = {}

		if slot13.choiceItemList then
			for slot19, slot20 in ipairs(slot13.choiceItemList) do
				table.insert(slot15, slot20)
			end
		end

		slot16 = slot8_1:getTaskById(slot14)

		if not slot16 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("task_is_not_existence", slot14))

			return
		end

		if not slot16:isFinish() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("task_submitTask_error_notFinish"))

			return
		end

		table.insert(slot6, slot14)
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(20011, {
		id_list = slot6
	}, 20012, function (slot0)
		local slot2, slot7, slot8, slot9, slot10, slot11
		for slot5, slot6 in ipairs(slot0.id_list) do
			slot7 = slot8_1:getTaskById(slot6)

			if slot7:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_ITEM then
				getProxy(BagProxy):removeItemById(tonumber(tonumber(slot7:getConfig("target_id"))), tonumber(slot7:getConfig("target_num")))
			elseif slot7:getConfig("sub_type") == TASK_SUB_TYPE_GIVE_VIRTUAL_ITEM then
				getProxy(ActivityProxy):removeVitemById(tonumber(slot7:getConfig("target_id")), slot7:getConfig("target_num"))
			elseif slot7:getConfig("sub_type") == TASK_SUB_TYPE_PLAYER_RES then
				slot10 = getProxy(PlayerProxy)
				slot11 = slot10:getData()

				slot11:consume({
					[id2res(tonumber(slot7:getConfig("target_id")))] = slot7:getConfig("target_num")
				})
				slot10:updatePlayer(slot11)
			end

			SubmitTaskCommand.AddGuildLivness(slot7)
			SubmitTaskCommand.CheckTaskType(slot7)

			slot8 = getProxy(ActivityProxy)
			slot9 = slot8:getActivityByType(ActivityConst.ACTIVITY_TYPE_TASK_LIST_MONITOR)

			if slot9 and not slot9:isEnd() and table.contains(slot9:getConfig("config_data")[1] or {}, slot7.id) then
				slot8:monitorTaskList(slot9)
			end
		end

		slot7_1 = PlayerConst.addTranDrop(slot0.award_list)

		if not slot4_1 then
			slot2 = slot0_1

			slot2:sendNotification(GAME.SUBMIT_TASK_DONE, slot7_1, _.map(slot5_1, function (slot0)
				return slot0.id
			end))
		end

		if slot3_1 then
			slot3_1(slot7_1)
		end
	end)
end

return slot0
