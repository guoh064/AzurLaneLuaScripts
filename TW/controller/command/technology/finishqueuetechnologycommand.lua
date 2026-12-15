slot0 = class("FinishQueueTechnologyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(TechnologyProxy)

	if #slot3_1.queue == 0 or not slot3_1.queue[1]:isCompleted() then
		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(63015, {
		id = 0
	}, 63016, function (slot0)
		local slot1, slot2, slot8
		if slot0.result == 0 then
			slot1 = getProxy(ActivityProxy)
			slot2 = {}

			for slot6, slot7 in ipairs(slot0.drops) do
				local slot9_2
				slot8 = {
					items = PlayerConst.addTranDrop(slot7.common_list),
					commons = PlayerConst.addTranDrop(slot7.drop_list),
					catchupItems = PlayerConst.addTranDrop(slot7.catchup_list),
					catchupActItems = PlayerConst.addTranDrop(slot7.catchupact_list)
				}

				underscore.each(slot8.catchupItems, function (slot0)
					slot3_1:addCatupPrintsNum(slot0.count)
				end)

				slot9_2 = slot1:getActivityByType(ActivityConst.ACTIVITY_TYPE_BLUEPRINT_CATCHUP)

				if slot9_2 and not slot9_2:isEnd() then
					underscore.each(slot8.catchupActItems, function (slot0)
						slot9_2.data1 = slot9_2.data1 + slot0.count
					end)
				end

				table.insert(slot2, PlayerConst.MergeTechnologyAward(slot8))
				slot3_1:removeFirstQueueTechnology()
			end

			slot0_1:sendNotification(GAME.FINISH_QUEUE_TECHNOLOGY_DONE, {
				dropInfos = slot2
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_stop_erro") .. slot0.result)
		end
	end)
end

return slot0
