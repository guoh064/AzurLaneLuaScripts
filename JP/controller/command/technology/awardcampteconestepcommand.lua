slot0 = class("AwardCampTecCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4
	slot2 = 1

	print("64007 Get TecCamp Award OneStep", slot2)

	slot4 = pg.ConnectionMgr.GetInstance()

	slot4:Send(64007, {
		type = slot2
	}, 64008, function (slot0)
		local slot1, slot2
		if slot0.result == 0 then
			slot1 = PlayerConst.addTranDrop(slot0.rewards)
			slot2 = getProxy(TechnologyNationProxy)

			slot2:updateTecItemAwardOneStep()
			slot0_1:sendNotification(TechnologyConst.GOT_TEC_CAMP_AWARD_ONESTEP, {
				awardList = slot1
			})
			slot2:refreshRedPoint()
			slot0_1:sendNotification(TechnologyConst.UPDATE_REDPOINT_ON_TOP)
		else
			pg.TipsMgr.GetInstance():ShowTips("64007 Error Code:" .. slot0.result)
		end
	end)
end

return slot0
