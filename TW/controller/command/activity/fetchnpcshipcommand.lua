slot0 = class("FetchNpcShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot7, slot4_1
	slot2 = slot1:getBody()
	slot3 = slot2.taskId
	slot4_1 = slot2.callback
	slot6 = getProxy(TaskProxy):getTaskById(slot3)

	if not slot6 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("task_is_not_existence", slot3))

		return
	end

	if not slot6:isFinish() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("task_submitTask_error_notFinish"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(20205, {
		act_id = slot6:getActId(),
		task_ids = {
			slot6.id
		}
	}, 20206, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = {}

			for slot5, slot6 in ipairs(slot0.award_list) do
				table.insert(slot1, Drop.New({
					type = slot6.type,
					id = slot6.id,
					count = slot6.number
				}))
			end

			slot0_1:sendNotification(GAME.FETCH_NPC_SHIP_DONE, {
				items = slot1,
				callback = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("task_submitTask", slot0.result))
		end
	end)
end

return slot0
