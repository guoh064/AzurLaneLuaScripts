slot0 = class("AwardCampTecCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.groupID
	slot4_1 = slot2.tecID

	print("64005 Get TecCamp Award", slot3_1, slot4_1)

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(64005, {
		group_id = slot3_1,
		tech_id = slot4_1
	}, 64006, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.rewards)
			slot2 = getProxy(TechnologyNationProxy)

			slot2:updateTecItemAward(slot3_1, slot4_1)
			slot0_1:sendNotification(TechnologyConst.GOT_TEC_CAMP_AWARD, {
				awardList = slot1,
				groupID = slot3_1,
				tecID = slot4_1
			})
			slot2:refreshRedPoint()
			slot0_1:sendNotification(TechnologyConst.UPDATE_REDPOINT_ON_TOP)
		else
			pg.TipsMgr.GetInstance():ShowTips("64005 Error Code:" .. slot0.result)
		end
	end)
end

return slot0
