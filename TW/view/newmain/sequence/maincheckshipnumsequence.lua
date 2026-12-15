slot0 = class("MainCheckShipNumSequence")

slot0.Execute = function(slot0_1, slot1_1)
	pg.m02:sendNotification(GAME.GET_SHIP_CNT, {
		callback = function (slot0)
			if slot0_1:Check(slot0) then
				slot1_1()
			end
		end
	})
end

slot0.Check = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(BayProxy):getRawShipCount()
	slot3 = slot1 <= slot2

	if not slot3 then
		originalPrint(slot1, slot2)
		slot0:ShowTip()
	end

	return slot3
end

slot0.ShowTip = function(slot0)
	local slot1
	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		modal = true,
		hideNo = true,
		hideClose = true,
		content = i18n("dockyard_data_loss_detected"),
		onYes = function ()
			pg.m02:sendNotification(GAME.LOGOUT, {
				code = 0
			})
		end
	})
end

return slot0
