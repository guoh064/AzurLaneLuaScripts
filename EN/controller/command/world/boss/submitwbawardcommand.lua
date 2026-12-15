slot0 = class("SubmitWBAwardCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot4, slot6, slot3_1, slot5_1
	slot3_1 = slot1:getBody().bossId
	slot4 = nowWorld()
	slot5_1 = slot4:GetBossProxy()
	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(34511, {
		boss_id = slot3_1
	}, 34512, function (slot0)
		local slot1
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.drops)

			slot5_1:RemoveSelfBoss()
			slot5_1:ClearRank(slot3_1)
			slot0_1:sendNotification(GAME.WORLD_BOSS_SUBMIT_AWARD_DONE, {
				items = slot1
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n1("领取失败") .. slot0.result)
		end
	end)
end

return slot0
