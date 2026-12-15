slot0 = class("NewEducateShoppingCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot13, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot12_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.goodId
	slot5_1 = slot2.num
	slot6_1 = slot2.isUpgradeEntry
	slot7_1 = slot2.callback

	if getProxy(NewEducateProxy):GetCurChar():GetFSM():CheckPriorityStystem() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

		return
	end

	slot8_1 = getProxy(NewEducateProxy)
	slot9_1 = slot8_1:GetCurChar()
	slot12_1 = NewEducateGoods.New(slot4_1):GetCostWithBenefit(slot9_1:GetGoodsDiscountInfos())
	slot12_1.number = slot12_1.number * slot5_1

	if not slot9_1:IsMatch(slot12_1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot13 = pg.ConnectionMgr.GetInstance()

	slot13:Send(29066, {
		id = slot3,
		shop = slot4_1,
		num = slot5_1
	}, 29067, function (slot0)
		local slot2
		if slot0.result == 0 then
			slot8_1:Cost(slot12_1)
			slot9_1:GetFSM():GetState(NewEducateFSM.SYSTEM.MAP):AddBuyCnt(slot4_1, slot5_1)

			slot2 = NewEducateDropHelper.HandleDrops(slot0.drop)

			slot0_1:sendNotification(GAME.NEW_EDUCATE_SHOPPING_DONE, {
				drops = slot2,
				isUpgradeEntry = slot6_1
			})
			pg.m02:sendNotification(GAME.NEW_EDUCATE_TRACK, NewEducateTrackCommand.BuildDataSite(slot9_1.id, slot9_1:GetGameCnt(), slot9_1:GetRoundData().round, 4, slot4_1))
			existCall(slot7_1, slot2)
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_Shopping: " .. slot0.result)
		end
	end)
end

return slot0
