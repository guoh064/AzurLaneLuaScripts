slot0 = class("GetStoreResCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot7, slot8, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.oil
	slot4_1 = slot2.gold

	if slot3_1 == 0 and slot4_1 == 0 then
		return
	end

	slot6, slot7 = CheckOverflow(GetItemsOverflowDic({
		Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResOil,
			count = slot3_1
		}),
		Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResGold,
			count = slot4_1
		})
	}))

	if not slot6 then
		switch(slot7, {
			gold = function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_mail"))
			end,
			oil = function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title") .. i18n("resource_max_tip_mail"))
			end,
			equip = function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("mail_takeAttachment_error_magazine_full"))
			end,
			ship = function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("mail_takeAttachment_error_dockYrad_full"))
			end
		})

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(30012, {
		oil = slot3_1,
		gold = slot4_1
	}, 30013, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = getProxy(PlayerProxy)

			slot1:UpdatePlayerRes({
				{
					id = PlayerConst.ResOil,
					count = slot3_1
				},
				{
					id = PlayerConst.ResStoreOil,
					count = -slot3_1
				},
				{
					id = PlayerConst.ResGold,
					count = slot4_1
				},
				{
					id = PlayerConst.ResStoreGold,
					count = -slot4_1
				}
			})
			slot0_1:sendNotification(GAME.GET_STORE_RES_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
