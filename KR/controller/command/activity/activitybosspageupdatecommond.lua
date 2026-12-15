slot0 = class("ActivityBossPageUpdateCommond", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot4, slot3_1
	slot2 = slot1:getBody()
	slot3_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

	if not slot3_1 or slot3_1:isEnd() then
		return
	end

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(26031, {
		act_id = slot3_1.id
	}, 26032, function (slot0)
		if slot0.result == 0 then
			slot3_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

			if not slot3_1 or slot3_1:isEnd() then
				return
			end

			slot3_1:UpdatePublicData(slot0)
			getProxy(ActivityProxy):updateActivity(slot3_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
