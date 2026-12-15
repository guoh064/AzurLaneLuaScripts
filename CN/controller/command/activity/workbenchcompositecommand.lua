slot0 = class("WorkBenchCompositeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot10, slot2_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2_1 = slot1.body
	slot3 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORKBENCH)

	if not slot3 or slot3:isEnd() then
		return
	end

	slot4_1 = slot3.id
	slot5_1 = slot2_1.formulaId
	slot6_1 = slot2_1.repeats
	slot7_1 = WorkBenchFormula.New({
		configId = slot5_1
	})

	slot7_1:BuildFromActivity()

	slot8_1 = slot7_1:GetMaterials()

	if not (function ()
		local slot1, slot2, slot3_2
		if not slot7_1:IsUnlock() then
			return
		end

		slot1 = slot7_1:GetMaxLimit()
		slot2 = slot7_1:GetUsedCount()

		if slot6_1 <= 0 then
			return
		end

		if slot1 > 0 and slot6_1 > slot1 - slot2 then
			return
		end

		slot3_2 = getProxy(ActivityProxy)
		slot3_2 = slot3_2:getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)

		if not _.all(slot8_1, function (slot0)
			assert(DROP_TYPE_USE_ACTIVITY_DROP < slot0[1])

			return slot0[3] * slot6_1 <= slot3_2:getVitemNumber(slot0[2])
		end) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("workbench_tips2"))

			return
		end

		return true
	end)() then
		return
	end

	slot10 = pg.ConnectionMgr.GetInstance()

	slot10:Send(11202, {
		cmd = 1,
		activity_id = slot4_1,
		arg1 = slot5_1,
		arg2 = slot6_1,
		arg_list = {}
	}, 11203, function (slot0)
		local slot2, slot3
		if slot0.result == 0 then
			local slot1_2
			slot1_2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)

			_.each(slot8_1, function (slot0)
				slot1_2:subVitemNumber(slot0[2], slot0[3] * slot6_1)
			end)
			getProxy(ActivityProxy):updateActivity(slot1_2)

			slot2 = PlayerConst.GetTranAwards(slot2_1, slot0)
			slot3 = getProxy(ActivityProxy):getActivityById(slot4_1)

			slot3:AddFormulaUseCount(slot5_1, slot6_1)
			getProxy(ActivityProxy):updateActivity(slot3)
			slot0_1:sendNotification(GAME.WORKBENCH_COMPOSITE_DONE, slot2)

			return
		end

		pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
	end)
end

return slot0
