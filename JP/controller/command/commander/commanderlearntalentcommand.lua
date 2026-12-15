slot0 = class("CommanderLearnTalentCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot9, slot14, slot4_1, slot5_1, slot6_1, slot7_1, slot10_1, slot11_1, slot12_1, slot13_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.talentId
	slot5_1 = slot2.replaceid
	slot5_1 = slot5_1 or 0
	slot6_1 = getProxy(CommanderProxy)
	slot7_1 = slot6_1:getCommanderById(slot3)

	if not slot7_1 then
		return
	end

	if not _.any(slot7_1:getNotLearnedList(), function (slot0)
		return slot0.id == slot4_1
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_talent_not_exist"))

		return
	end

	slot9 = slot7_1:getTalents()

	if slot5_1 ~= 0 and not _.any(slot9, function (slot0)
		return slot0.id == slot5_1
	end) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("commander_replace_talent_not_exist"))

		return
	end

	slot10_1 = CommanderTalent.New({
		id = slot4_1
	})
	slot11_1 = slot10_1:getConfig("cost")
	slot12_1 = getProxy(PlayerProxy)
	slot13_1 = slot12_1:getData()

	if slot13_1.gold < slot11_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot14 = pg.ConnectionMgr.GetInstance()

	slot14:Send(25012, {
		commanderid = slot3,
		targetid = slot4_1,
		replaceid = slot5_1
	}, 25013, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot13_1:consume({
				gold = slot11_1
			})
			slot12_1:updatePlayer(slot13_1)

			slot1 = slot7_1:getSameGroupTalent(slot10_1.groupId)

			if slot1 then
				slot7_1:deleteTablent(slot1.id)
			end

			if slot5_1 ~= 0 then
				slot7_1:deleteTablent(slot5_1)
			end

			slot7_1:addTalent(slot10_1)
			slot7_1:updatePt(slot7_1.pt + 1)
			slot7_1:updateNotLearnedList({})
			slot6_1:updateCommander(slot7_1)
			slot0_1:sendNotification(GAME.COMMANDER_LEARN_TALENTS_DONE, {
				commander = slot7_1
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_talent_learned", slot10_1:getConfig("name")))
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_talent_learn_erro", slot0.result))
		end
	end)
end

return slot0
