slot0 = class("GetCacheBossHpCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot6, slot8, slot3_1, slot5_1
	slot3_1 = slot1:getBody().callback
	slot5_1 = nowWorld():GetBossProxy()
	slot6 = slot5_1:GetCacheBossList()

	if not slot6 or #slot6 == 0 then
		if slot3_1 then
			slot3_1()
		end

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(34517, {
		boss_id = _.map(slot6, function (slot0)
			return slot0.id
		end)
	}, 34518, function (slot0)
		local slot6
		for slot4, slot5 in pairs(slot0.list) do
			slot6 = slot5_1:GetCacheBoss(slot5.id)

			if slot6 then
				slot6:UpdateHp(slot5.hp)
				slot6:SetRankCnt(slot5.rank_count)
			end
		end

		if slot3_1 then
			slot3_1()
		end
	end)
end

return slot0
