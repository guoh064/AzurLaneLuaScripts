slot0 = class("SetCommanderPrefabFleetNameCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot8, slot9, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.name
	slot5_1 = slot2.onFailed
	slot6 = getProxy(CommanderProxy):getPrefabFleetById(slot3_1)

	if slot6:getName() == slot4_1 or slot4_1 == "" then
		if slot5_1 then
			slot5_1()
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("login_newPlayerScene_name_tooShort"))

		return
	end

	slot7, slot8 = slot6:canRename()

	if not slot7 then
		pg.TipsMgr.GetInstance():ShowTips(slot8)

		if slot5_1 then
			slot5_1()
		end

		return
	end

	if not nameValidityCheck(slot4_1, 0, 12, {
		"spece_illegal_tip",
		"login_newPlayerScene_name_tooShort",
		"login_newPlayerScene_name_tooLong",
		"playerinfo_mask_word"
	}) then
		if slot5_1 then
			slot5_1()
		end

		return
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(25024, {
		id = slot3_1,
		name = slot4_1
	}, 25025, function (slot0)
		if slot0.result == 0 then
			getProxy(CommanderProxy):updatePrefabFleetName(slot3_1, slot4_1)
			slot0_1:sendNotification(GAME.SET_COMMANDER_PREFAB_NAME_DONE)
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_prefab_rename_success"))
		else
			if slot5_1 then
				slot5_1()
			end

			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result])
		end
	end)
end

return slot0
