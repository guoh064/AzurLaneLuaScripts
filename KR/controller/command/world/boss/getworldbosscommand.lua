slot0 = class("GetWorldBossCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot3_1, slot4_1
	slot3_1 = (slot1:getBody() or {}).callback
	slot4_1 = nowWorld()

	if not slot4_1.worldBossProxy then
		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(34501, {
		type = 0
	}, 34502, function (slot0)
		local slot1, slot2
		slot1 = slot4_1.worldBossProxy

		if slot1.currentBossLV ~= nil then
			slot1.currentBossLV = slot0.self_boss_lv

			if slot3_1 then
				slot3_1()
			end

			return
		end

		slot1:Setup(slot0)
		slot0_1:sendNotification(GAME.WORLD_GET_BOSS_DONE)

		if not slot1:IsOpen() and slot1:GetSelfBoss() ~= nil then
			originalPrint("Notification : boss is overtime")

			slot2 = pg.ConnectionMgr.GetInstance()

			slot2:Send(34513, {
				type = 0
			}, 34514, function (slot0)
			end)
		end

		if slot3_1 then
			slot3_1()
		end
	end)
end

return slot0
