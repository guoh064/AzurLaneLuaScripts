slot0 = class("FinishTechnologyCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot7, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4 = slot2.pool_id
	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getTechnologyById(slot3)

	if not slot6_1 then
		return
	end

	if not slot6_1:isCompleted() then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(63003, {
		tech_id = slot3,
		refresh_id = slot4
	}, 63004, function (slot0)
		local slot1
		if slot0.result == 0 then
			local slot3_2
			slot6_1:reset()
			slot5_1:updateTechnology(slot6_1)

			slot1 = {
				items = PlayerConst.addTranDrop(slot0.common_list),
				commons = PlayerConst.addTranDrop(slot0.drop_list),
				catchupItems = PlayerConst.addTranDrop(slot0.catchup_list),
				catchupActItems = PlayerConst.addTranDrop(slot0.catchupact_list)
			}

			underscore.each(slot1.catchupItems, function (slot0)
				slot5_1:addCatupPrintsNum(slot0.count)
			end)

			slot3_2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BLUEPRINT_CATCHUP)

			if slot3_2 and not slot3_2:isEnd() then
				underscore.each(slot1.catchupActItems, function (slot0)
					slot3_2.data1 = slot3_2.data1 + slot0.count
				end)
			end

			slot5_1:updateTechnologys(slot0.refresh_list)
			slot0_1:sendNotification(GAME.FINISH_TECHNOLOGY_DONE, {
				items = PlayerConst.MergeTechnologyAward(slot1)
			})

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("technology_finish_erro") .. slot0.result)
	end)
end

return slot0
