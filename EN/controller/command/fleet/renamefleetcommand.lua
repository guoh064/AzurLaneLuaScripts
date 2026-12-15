slot0 = class("FleetRenameCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.name
	slot5_1 = getProxy(FleetProxy)

	if not slot5_1:getFleetById(slot3_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("fleet_error_no_fleet"))

		return
	end

	if not nameValidityCheck(slot4_1, 2, 24, {
		"spece_illegal_tip",
		"login_newPlayerScene_name_tooShort",
		"login_newPlayerScene_name_tooLong",
		"playerinfo_mask_word"
	}) then
		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(12104, {
		id = slot3_1,
		name = slot4_1
	}, 12105, function (slot0)
		if slot0.result == 0 then
			slot5_1:renameFleet(slot3_1, slot4_1)
			slot0_1:sendNotification(GAME.RENAME_FLEET_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result])
		end
	end)
end

return slot0
