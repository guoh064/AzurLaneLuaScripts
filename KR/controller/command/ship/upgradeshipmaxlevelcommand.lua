slot0 = class("", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot7, slot8, slot4_1, slot5_1
	slot3 = slot1:getBody().shipId

	if not slot3 then
		return
	end

	slot4_1 = getProxy(BayProxy)
	slot5_1 = slot4_1:getShipById(slot3)

	if not slot5_1 then
		return
	end

	slot6, slot7 = slot5_1:canUpgradeMaxLevel()

	if not slot6 then
		pg.TipsMgr.GetInstance():ShowTips(slot7)

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(12038, {
		ship_id = slot3
	}, 12039, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = Clone(slot5_1)
			slot2 = slot5_1:getNextMaxLevelConsume()

			slot5_1:updateMaxLevel(slot5_1:getNextMaxLevel())
			_.each(slot2, function (slot0)
				slot0_1:sendNotification(GAME.CONSUME_ITEM, slot0)
			end)
			slot5_1:addExp(0, true)
			slot0_1:sendNotification(GAME.UPGRADE_MAX_LEVEL_DONE, {
				oldShip = slot1,
				newShip = slot5_1,
				callback = function ()
					slot4_1:updateShip(slot5_1)
				end
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("ship_buildShip_error", slot0.result))
		end
	end)
end

return slot0
