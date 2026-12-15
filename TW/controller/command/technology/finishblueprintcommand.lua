slot0 = class("FinishBluePrintCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot6, slot4_1, slot5_1
	slot3 = slot1:getBody().id
	slot4_1 = getProxy(TechnologyProxy)
	slot5_1 = slot4_1:getBluePrintById(slot3)

	if not slot5_1 then
		return
	end

	if not slot5_1:isFinished() then
		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(63202, {
		blueprint_id = slot3
	}, 63203, function (slot0)
		local slot1, slot3
		if slot0.result == 0 then
			slot1 = Ship.New(slot0.ship)

			getProxy(BayProxy):addShip(slot1)
			slot5_1:unlock(slot1.id)
			slot4_1:updateBluePrint(slot5_1)
			slot0_1:sendNotification(GAME.FINISH_SHIP_BLUEPRINT_DONE, {
				ship = slot1
			})

			slot3 = {
				[6.0] = true,
				[5.0] = true
			}

			if PLATFORM_CODE == PLATFORM_JP and slot3[slot5_1:getConfig("blueprint_version")] then
				pg.TrackerMgr.GetInstance():Tracking(TRACKING_SHIPWORKS_COMPLETE, slot1.configId)
			end
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("printblue_build_erro") .. slot0.result)
		end
	end)
end

return slot0
