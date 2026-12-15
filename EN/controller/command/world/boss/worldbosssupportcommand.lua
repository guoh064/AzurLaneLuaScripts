slot0 = class("WorldBossSupportCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot8, slot3_1, slot5_1, slot6_1
	slot3_1 = slot1:getBody().type

	assert(slot3_1)

	slot5_1 = nowWorld().worldBossProxy
	slot6_1 = slot5_1:GetSelfBoss()

	if not slot6_1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_not_found"))

		return
	end

	if slot6_1:isDeath() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_boss_is_death"))

		return
	end

	if slot3_1 == WorldBoss.SUPPORT_TYPE_GUILD then
		if not getProxy(GuildProxy):getRawData() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_whitout_guild"))

			return
		end
	elseif slot3_1 == WorldBoss.SUPPORT_TYPE_FRIEND and table.getCount(getProxy(FriendProxy):getRawData()) <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_whitout_friend"))

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(34509, {
		type = slot3_1
	}, 34510, function (slot0)
		if slot0.result == 0 then
			if slot3_1 == WorldBoss.SUPPORT_TYPE_FRIEND then
				slot5_1:UpdateFriendSupported()
			elseif slot3_1 == WorldBoss.SUPPORT_TYPE_GUILD then
				slot5_1:UpdateGuildSupported()
			elseif slot3_1 == WorldBoss.SUPPORT_TYPE_WORLD then
				slot5_1:UpdateWorldSupported()
			end

			slot5_1:UpdateSelfBoss(slot6_1)
			slot0_1:sendNotification(GAME.WORLD_BOSS_SUPPORT_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_joint_call_support_failed") .. slot0.result)
		end
	end)
end

return slot0
