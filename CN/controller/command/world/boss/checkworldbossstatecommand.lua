slot0 = class("CheckWorldBossStateCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.bossId
	slot4_1 = slot2.callback
	slot5_1 = tonumber(slot2.time or 0)
	slot6_1 = slot2.failedCallback

	slot7_1 = function()
		local slot0, slot2, slot5, slot7
		slot0 = getProxy(ChatProxy)
		slot5 = slot5_1

		for slot5, slot6 in ipairs(slot0:GetMessagesByUniqueId(slot3_1 .. "_" .. slot5)) do
			slot6.args.isDeath = true

			slot0:UpdateMsg(slot6)
		end

		slot2 = getProxy(GuildProxy)
		slot7 = slot5_1

		for slot7, slot8 in ipairs(slot2:GetMessagesByUniqueId(slot3_1 .. "_" .. slot7)) do
			slot8.args.isDeath = true

			slot2:UpdateMsg(slot8)
		end

		if slot6_1 then
			slot6_1()
		end
	end

	print("boss id", slot3_1, " time:", slot5_1)
	pg.ConnectionMgr.GetInstance():Send(34515, {
		boss_id = slot3_1,
		last_time = slot5_1
	}, 34516, function (slot0)
		if slot0.result == 0 then
			if slot4_1 then
				slot4_1()
			end
		elseif slot0.result == 1 then
			slot7_1()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))
		elseif slot0.result == 3 then
			slot7_1()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))
		elseif slot0.result == 6 then
			slot7_1()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_max_challenge_cnt"))
		elseif slot0.result == 20 then
			slot7_1()
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_none"))
		else
			pg.TipsMgr.GetInstance():ShowTips(ERROR_MESSAGE[slot0.result] .. slot0.result)
		end
	end)
end

return slot0
