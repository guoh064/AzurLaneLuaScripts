slot0 = class("HarvestResourceCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot7, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1
	slot2_1 = slot1:getBody()
	slot3_1 = id2res(slot2_1)
	slot4_1 = getProxy(PlayerProxy)
	slot5_1 = slot4_1:getData()
	slot6_1 = nil

	if slot2_1 == 1 then
		slot6_1 = slot5_1:getLevelMaxGold()
	elseif slot2_1 == 2 then
		slot6_1 = slot5_1:getLevelMaxOil()
	else
		assert(false)
	end

	if slot6_1 <= slot5_1[slot3_1] then
		pg.TipsMgr.GetInstance():ShowTips(i18n("player_harvestResource_error_fullBag"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(11013, {
		number = 0,
		type = slot2_1
	}, 11014, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = slot6_1 - slot5_1[slot3_1]
			slot2 = 0

			if slot1 < slot5_1[slot3_1 .. "Field"] then
				slot2 = slot1

				slot5_1:addResources({
					[slot3_1] = slot1
				})

				slot5_1[slot3_1 .. "Field"] = slot5_1[slot3_1 .. "Field"] - slot1
			else
				slot2 = slot5_1[slot3_1 .. "Field"]

				slot5_1:addResources({
					[slot3_1] = slot5_1[slot3_1 .. "Field"]
				})

				slot5_1[slot3_1 .. "Field"] = 0
			end

			slot4_1:updatePlayer(slot5_1)
			slot0_1:sendNotification(GAME.HARVEST_RES_DONE, {
				type = slot2_1,
				outPut = slot2
			})
			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_ACADEMY_GETMATERIAL)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("player_harvestResource", slot0.result))
		end
	end)
end

return slot0
