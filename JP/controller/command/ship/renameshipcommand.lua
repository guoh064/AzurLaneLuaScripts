slot0 = class("RenameShipCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.name
	slot5_1 = getProxy(BayProxy)
	slot6_1 = slot5_1:getShipById(slot3_1)

	if not slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("ship_error_noShip", slot3_1))

		return
	end

	if slot6_1:isRemoulded() then
		slot7_1 = pg.ship_skin_template[slot6_1:getRemouldSkinId()].name

		if not slot7_1 then
			slot7_1 = pg.ship_data_statistics[slot6_1.configId].name
		end
	end

	if slot6_1:getName() == slot4_1 then
		slot0_1:sendNotification(GAME.RENAME_SHIP_DONE, {
			ship = slot6_1
		})

		return
	end

	if slot4_1 == "" then
		pg.TipsMgr.GetInstance():ShowTips(i18n("login_createNewPlayer_error_nameNull"))

		return
	end

	if slot4_1 ~= slot7_1 and not nameValidityCheck(slot4_1, 0, 40, {
		"spece_illegal_tip",
		"login_newPlayerScene_name_tooShort",
		"ship_renameShip_error_2011",
		"playerinfo_mask_word"
	}) then
		return
	end

	slot8_1 = function()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(12034, {
			ship_id = slot3_1,
			name = slot4_1 == slot7_1 and "" or slot4_1
		}, 12035, function (slot0)
			if slot0.result == 0 then
				slot6_1.name = slot4_1
				slot6_1.renameTime = pg.TimeMgr.GetInstance():GetServerTime()

				slot5_1:updateShip(slot6_1)
				slot0_1:sendNotification(BayProxy.SHIP_UPDATED, slot6_1)
				slot0_1:sendNotification(GAME.RENAME_SHIP_DONE, {
					ship = slot6_1
				})
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_renameShip", slot0.result))
			end
		end)
	end

	slot9 = pg.MsgboxMgr.GetInstance()

	slot9:ShowMsgBox({
		content = i18n("word_rename_time_warning", slot6_1:getName(), slot4_1),
		onYes = function ()
			slot8_1()
		end
	})
end

return slot0
