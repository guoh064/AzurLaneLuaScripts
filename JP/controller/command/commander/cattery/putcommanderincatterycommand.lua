slot0 = class("PutCommanderInCatteryCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot11, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot10_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.commanderId
	slot5_1 = slot4_1 == 0
	slot6_1 = slot2.callback
	slot7_1 = slot2.tip
	slot8_1 = getProxy(CommanderProxy)

	if not slot5_1 and not slot8_1:getCommanderById(slot4_1) then
		if slot6_1 then
			slot6_1()
		end

		return
	end

	slot9 = slot8_1:GetCommanderHome()

	if not slot9 then
		if slot6_1 then
			slot6_1()
		end

		return
	end

	slot10_1 = slot9:GetCatteryById(slot3)

	if not slot10_1 or not slot10_1:CanUse() then
		if slot6_1 then
			slot6_1()
		end

		return
	end

	if not slot5_1 and slot10_1:ExistCommander() and slot10_1:GetCommanderId() == slot4_1 then
		if slot6_1 then
			slot6_1()
		end

		return
	end

	if slot5_1 and not slot10_1:ExistCommander() then
		if slot6_1 then
			slot6_1()
		end

		return
	end

	slot11 = pg.ConnectionMgr.GetInstance()

	slot11:Send(25030, {
		slotidx = slot3,
		commander_id = slot4_1
	}, 25031, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		if slot0.result == 0 then
			if slot5_1 then
				slot0_1:UpdateCommanderLevelAndExp(slot10_1:GetCommanderId(), slot0)
				slot10_1:RemoveCommander()

				if slot7_1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("cattery_remove_commander_success"))
				end
			else
				if slot10_1:ExistCommander() then
					slot0_1:UpdateCommanderLevelAndExp(slot10_1:GetCommanderId(), slot0)
				end

				slot10_1:AddCommander(slot4_1, slot0.time)

				slot1 = slot8_1:getCommanderById(slot4_1)
				slot2 = slot1:ExistCleanFlag()
				slot3 = slot1:ExitFeedFlag()
				slot4 = slot1:ExitPlayFlag()

				if slot2 and slot10_1:ExistCleanOP() then
					slot10_1:ResetCleanOP()
				end

				if slot3 and slot10_1:ExiseFeedOP() then
					slot10_1:ResetFeedOP()
				end

				if slot4 and slot10_1:ExistPlayOP() then
					slot10_1:ResetPlayOP()
				end

				slot5 = {}

				if not slot2 then
					table.insert(slot5, i18n("common_clean"))
				end

				if not slot3 then
					table.insert(slot5, i18n("common_feed"))
				end

				if not slot4 then
					table.insert(slot5, i18n("common_play"))
				end

				if #slot5 > 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("cat_home_interaction", table.concat(slot5, ", ")))
				elseif slot7_1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("cattery_add_commander_success"))
				end
			end

			if slot6_1 then
				slot6_1()
			end

			slot0_1:sendNotification(GAME.PUT_COMMANDER_IN_CATTERY_DONE, {
				id = slot10_1.id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

slot0.UpdateCommanderLevelAndExp = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot2.commander_level
	slot4 = slot2.commander_exp

	if slot3 > 0 then
		slot5 = getProxy(CommanderProxy)
		slot6 = slot5:getCommanderById(slot1)

		slot6:UpdateLevelAndExp(slot3, slot4)
		slot5:updateCommander(slot6)
	end
end

return slot0
