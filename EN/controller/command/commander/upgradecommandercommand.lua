slot0 = class("UpgradeCommanderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot9, slot11, slot17, slot20, slot3_1, slot4_1, slot6_1, slot7_1, slot8_1, slot10_1, slot12_1, slot13_1, slot14_1, slot15_1, slot16_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.materialIds
	slot5 = slot2.skillId
	slot6_1 = getProxy(CommanderProxy)
	slot7_1 = slot6_1:getCommanderById(slot3_1)

	if not slot7_1 then
		return
	end

	slot8_1 = slot7_1:getSkill(slot5)

	if not slot8_1 then
		return
	end

	if slot7_1:isMaxLevel() and slot8_1:isMaxLevel() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_can_not_be_upgrade"))

		return
	end

	slot9 = getProxy(FleetProxy)
	slot10_1 = slot9:getCommandersInFleet()

	if _.any(slot4_1, function (slot0)
		return table.contains(slot10_1, slot0)
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_anyone_is_in_fleet"))

		return
	end

	slot11 = getProxy(ChapterProxy):getActiveChapter()

	if slot11 then
		_.each(slot11.fleets, function (slot0)
			if _.any(_.values(slot0:getCommanders()), function (slot0)
				return slot0.id == slot3_1
			end) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("commander_is_in_battle"))

				return
			end
		end)
	end

	slot12_1 = 0
	slot13_1 = 0
	slot14_1 = CommanderCatUtil.CalcCommanderConsume(slot4_1)

	for slot18, slot19 in ipairs(slot4_1) do
		slot20 = slot6_1:getCommanderById(slot19)

		if not slot20 or slot3_1 == slot19 then
			return
		end

		slot12_1 = slot12_1 + slot20:getDestoryedSkillExp(slot7_1.groupId)
		slot13_1 = slot13_1 + slot20:getDestoryedExp(slot7_1.groupId)
	end

	slot13_1 = math.floor(slot13_1)
	slot12_1 = math.floor(slot12_1)
	slot15_1 = getProxy(PlayerProxy)
	slot16_1 = slot15_1:getData()

	if slot16_1.gold < slot14_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot17 = pg.ConnectionMgr.GetInstance()

	slot17:Send(25008, {
		targetid = slot3_1,
		materialid = slot4_1
	}, 25009, function (slot0)
		local slot1, slot5, slot6
		if slot0.result == 0 then
			slot1 = Clone(slot7_1)

			slot7_1:addExp(slot13_1)
			slot8_1:addExp(slot12_1)
			slot16_1:consume({
				gold = slot14_1
			})
			slot15_1:updatePlayer(slot16_1)
			slot6_1:updateCommander(slot7_1)

			slot5 = {}
			slot6 = slot7_1
			slot5.commander = slot6
			slot5.oldCommander = slot1

			slot0_1:sendNotification(GAME.COMMANDER_UPGRADE_DONE, slot5)

			for slot5, slot6 in ipairs(slot4_1) do
				slot6_1:removeCommanderById(slot6)
				slot0_1:clearActivityCommanders(slot6)
			end

			getProxy(ChapterProxy):RemoveEliteFleetCommander(slot4_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_play_erro", slot0.result))
		end
	end)
end

slot0.clearActivityCommanders = function(slot0, slot1)
	getProxy(FleetProxy):removeActivityFleetCommander(slot1)
end

return slot0
