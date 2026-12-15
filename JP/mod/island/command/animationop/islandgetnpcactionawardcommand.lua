slot0 = class("IslandGetNpcActionAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.npcId
	slot5_1 = slot2.shipId
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(21702, {
		npc_id = slot3_1,
		ship_id = slot5_1,
		action_feedback_id = slot2.actionId
	}, 21703, function (slot0)
		local slot1, slot2, slot3, slot4, slot5
		if slot0.result == 0 then
			slot1 = getProxy(IslandProxy):GetIsland()

			if slot3_1 ~= 0 then
				slot1:GetNpcFeedbackAgency():AddNpc(slot3_1)
			end

			slot2 = slot1:GetCharacterAgency()
			slot3 = slot2:GetShipById(slot5_1)

			if slot3 and slot3:HasGreetingSkill() then
				slot4 = slot3:GetSkill()

				if slot4:CanUse4Ship(slot3, {
					IslandBuffType.SHIP_POWER_RECOVER_BY_GREETING
				}) then
					slot5 = slot3:GetCurrentEnergy()

					slot3:ApplySkill(IslandBuffType.SHIP_POWER_RECOVER_BY_GREETING)
					slot1:DispatchEvent(IslandProxy.LINK_CORE, ISLAND_EVT.PLAY_EFFECT, slot5_1, {
						value = slot3:GetCurrentEnergy() - slot5
					}, IslandRecEnergyEffect.TYPE)
					slot2:DispatchEvent(IslandCharacterAgency.SHIP_SKILL_STATE_CHANGE, slot5_1, false)
				end

				if slot4:CanUse4Ship(slot3, {
					IslandBuffType.SHIP_AWARD_BY_GREETING
				}) then
					slot3:ApplySkill(IslandBuffType.SHIP_AWARD_BY_GREETING)
					slot2:DispatchEvent(IslandCharacterAgency.SHIP_SKILL_STATE_CHANGE, slot5_1, false)
				end
			end

			slot0_1:sendNotification(GAME.ISLAND_GET_NPC_ACTION_AWARD_DONE, {
				dropData = IslandDropHelper.AddItems(slot0)
			})
			IslandTaskHelper.UpdateRuntimeTaskByTargetType(IslandTaskTargetType.ACTION_HELLO_DAILY)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
