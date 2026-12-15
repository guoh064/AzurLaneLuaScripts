slot0 = class("MainRefundSequence")

slot0.Execute = function(slot0_1, slot1_1)
	local slot2
	slot2 = getProxy(UserProxy)

	if slot2.data.limitServerIds and #slot2.data.limitServerIds > 0 then
		pg.m02:sendNotification(GAME.GET_REFUND_INFO, {
			callback = function ()
				slot0_1:ShowTip(slot1_1)
			end
		})
	else
		slot1_1()
	end
end

slot0.ShowTip = function(slot0, slot1)
	local slot3, slot5
	if getProxy(PlayerProxy):getRefundInfo() then
		local slot4_1
		slot3 = getProxy(ServerProxy)
		slot4_1 = true
		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			modal = true,
			hideClose = true,
			content = i18n("Supplement_pay1"),
			onYes = function ()
				if slot4_1 then
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BACK_CHARGE)
				else
					Application.Quit()
				end
			end,
			onNo = function ()
				pg.m02:sendNotification(GAME.LOGOUT, {
					code = 0
				})
			end,
			yesText = i18n("Supplement_pay4"),
			noText = i18n("word_back")
		})

		return
	end

	slot1()
end

return slot0
