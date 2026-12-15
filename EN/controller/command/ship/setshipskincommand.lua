local slot0_0
slot0_0 = class("SetShipSkinCommand", pm.SimpleCommand)
slot0_0.SKIN_UPDATED = "skin updated"

slot0_0.execute = function(slot0_1, slot1)
	local slot2, slot7, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.shipId
	slot4_1 = slot2.phantomId
	slot5_1 = slot2.skinId
	slot6_1 = slot2.hideTip

	if slot5_1 ~= 0 then
		slot5_1 = ShipSkin.GetChangeSkinMainId(slot5_1)
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(12202, {
		ship_id = slot3_1,
		skin_id = slot5_1,
		skin_shadow = slot4_1
	}, 12203, function (slot0)
		local slot1, slot2, slot3, slot4
		if slot0.result == 0 then
			slot1 = getProxy(BayProxy)

			slot1:updateShipSkin(slot3_1, slot4_1, slot5_1)

			slot2 = slot1:GetShipPhantom(ShipPhantom.PackMark(slot3_1, slot4_1))
			slot3 = getProxy(PlayerProxy)
			slot4 = slot3:getData()

			if slot4:GetFlagShipPhantomMark() == slot2:GetShipPhantomMark() then
				slot4.skinId = slot2:getSkinId()

				slot3:updatePlayer(slot4)
			end

			slot0_1:sendNotification(slot0_0.SKIN_UPDATED, {
				ship = slot2
			})

			if not slot6_1 then
				if slot4_1 == 0 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("ship_set_skin_success"))
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("shadow_skin_change_success"))
				end
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_set_skin_error", slot0.result))
		end
	end)
end

return slot0_0
