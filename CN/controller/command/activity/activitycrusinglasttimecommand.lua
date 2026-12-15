slot0 = class("ActivityCrusingLastTimeCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6
	slot2 = slot1:getBody()
	slot3 = slot2.awards
	slot4 = slot2.time
	slot5 = slot2.closeFunc

	if slot4 < 86400 then
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("battlepass_acquire_attention", math.floor(slot4 / 86400), math.floor(slot4 % 86400 / 3600)),
			items = slot3,
			onYes = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
			end,
			yesText = i18n("msgbox_text_forward"),
			onNo = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
			end
		})
	else
		slot6 = pg.MsgboxMgr.GetInstance()

		slot6:ShowMsgBox({
			type = MSGBOX_TYPE_ITEM_BOX,
			content = i18n("battlepass_acquire_attention", math.floor(slot4 / 86400), math.floor(slot4 % 86400 / 3600)),
			items = slot3,
			onYes = function ()
				slot0_1:sendNotification(GAME.GO_SCENE, SCENE.CRUSING)
			end,
			yesText = i18n("msgbox_text_forward"),
			onNo = slot5
		})
	end
end

return slot0
