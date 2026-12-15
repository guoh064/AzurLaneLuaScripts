slot0 = class("RenameCommanderCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3 = slot2.commanderId
	slot4_1 = slot2.name
	slot5_1 = getProxy(CommanderProxy)
	slot6_1 = slot5_1:getCommanderById(slot3)

	if not slot6_1 then
		return
	end

	if not slot6_1:canModifyName() then
		return
	end

	if not slot4_1 or slot4_1 == "" then
		return
	end

	if slot6_1:getName() == slot4_1 then
		return
	end

	if not nameValidityCheck(slot4_1, 0, 20, {
		"spece_illegal_tip",
		"login_newPlayerScene_name_tooShort",
		"login_newPlayerScene_name_tooLong",
		"playerinfo_mask_word"
	}) then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(25020, {
		commanderid = slot3,
		name = slot4_1
	}, 25021, function (slot0)
		if slot0.result == 0 then
			slot6_1:setName(slot4_1)
			slot6_1:setRenameTime(pg.TimeMgr.GetInstance():GetServerTime() + pg.gameset.commander_rename_coldtime.key_value)
			slot5_1:updateCommander(slot6_1)
			slot0_1:sendNotification(GAME.COMMANDER_RENAME_DONE, {
				id = slot6_1.id,
				name = slot4_1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("rename_commander_erro", slot0.result))
		end
	end)
end

return slot0
