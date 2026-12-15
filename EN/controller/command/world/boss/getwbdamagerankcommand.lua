slot0 = class("GetWBDamageRankCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.bossId
	slot4_1 = slot2.callback

	if not slot3_1 or slot3_1 == 0 then
		if slot4_1 then
			slot4_1()
		end

		return
	end

	slot5_1 = getProxy(PlayerProxy)
	slot5_1 = slot5_1:getRawData().id
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(34505, {
		boss_id = slot3_1
	}, 34506, function (slot0)
		local slot1
		slot1 = {}

		for slot5, slot6 in ipairs(slot0.rank_list) do
			table.insert(slot1, {
				id = slot6.id,
				name = slot6.name,
				damage = slot6.damage,
				isSelf = slot5_1 == slot6.id
			})
		end

		table.sort(slot1, function (slot0, slot1)
			return slot1.damage < slot0.damage
		end)
		nowWorld():GetBossProxy():SetRank(slot3_1, slot1)

		if slot4_1 then
			slot4_1(#slot1)
		end

		slot0_1:sendNotification(GAME.WORLD_GET_BOSS_RANK_DONE, {
			bossId = slot3_1
		})
	end)
end

return slot0
