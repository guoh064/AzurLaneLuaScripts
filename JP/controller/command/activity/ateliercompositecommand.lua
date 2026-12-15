slot0 = class("AtelierCompositeCommand", pm.SimpleCommand)

slot0.SerialAsyncUnitl = function(slot0_1, slot1_1, slot2_1)
	local slot3_1, slot4_1
	slot3_1 = 0
	slot4_1 = nil

	slot4_1 = function()
		slot3_1 = slot3_1 + 1

		if slot3_1 <= slot1_1 then
			slot0_1(slot3_1, slot4_1)
		else
			existCall(slot2_1)
		end
	end

	slot4_1()
end

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1.body
	slot3_1 = slot2.formulaId
	slot4_1 = slot2.items
	slot5_1 = slot2.repeats
	slot6_1 = getProxy(ActivityProxy)
	slot6_1 = slot6_1:getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)

	assert(slot6_1)

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(26053, {
		act_id = slot6_1.id,
		recipe_id = slot3_1,
		items = slot4_1,
		times = slot5_1
	}, 26054, function (slot0)
		if slot0.result == 0 then
			local slot1_2
			slot6_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_ATELIER_LINK)
			slot1_2 = slot6_1:GetItems()

			_.each(slot4_1, function (slot0)
				if not slot1_2[slot0.value] then
					return
				end

				slot1_2[slot0.value].count = slot1_2[slot0.value].count - slot5_1

				if slot1_2[slot0.value].count <= 0 then
					slot1_2[slot0.value] = nil
				end
			end)
			slot6_1:AddFormulaUseCount(slot3_1, slot5_1)
			getProxy(ActivityProxy):updateActivity(slot6_1)
			slot0_1:sendNotification(GAME.COMPOSITE_ATELIER_RECIPE_DONE, PlayerConst.addTranDrop(slot0.award_list))

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
	end)
end

return slot0
