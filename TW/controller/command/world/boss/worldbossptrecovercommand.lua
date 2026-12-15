slot0 = class("WorldBossPtRecoverCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = nowWorld():GetBossProxy()

	if slot3:isMaxPt() then
		return
	end

	slot4 = slot3:GetNextReconveTime()
	slot5 = pg.TimeMgr.GetInstance():GetServerTime()
	slot6 = slot3:GetRecoverPtTime()

	if slot4 <= slot5 then
		slot7 = slot5 - slot4

		slot3:increasePt()

		if not slot3:isMaxPt() then
			while slot6 <= slot7 do
				slot3:increasePt()

				slot7 = slot7 - slot6
			end

			slot3:updatePtTime(slot5 + slot6 - slot7)
		end
	end

	slot0:sendNotification(GAME.WORLD_BOSS_PT_RECOVER_DONE)
end

return slot0
