slot0 = class("EducateMapSiteCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot6, slot7, slot9, slot4_1, slot5_1, slot8_1
	slot2 = slot1:getBody()
	slot3 = slot2 and slot2.callback
	slot4_1 = slot2.optionVO
	slot5_1 = slot4_1.id
	slot6 = slot4_1:GetCost()
	slot7 = getProxy(EducateProxy):GetCharData()
	slot8_1 = {}

	if #slot6 > 0 then
		for slot12, slot13 in ipairs(slot6) do
			assert(slot13[1] == EducateConst.DROP_TYPE_RES, "child_site_option的cost只支持资源类型，请检查id:" .. slot5_1)

			if slot7[EducateChar.RES_ID_2_NAME[slot13[2]]] < slot13[3] then
				pg.TipsMgr.GetInstance():ShowTips(i18n("child_no_resource"))

				return
			end

			table.insert(slot8_1, {
				id = slot13[2],
				num = slot13[3]
			})
		end
	end

	slot9 = pg.ConnectionMgr.GetInstance()

	slot9:Send(27004, {
		siteid = slot2.siteId,
		optionid = slot5_1
	}, 27005, function (slot0)
		if slot0.result == 0 then
			EducateHelper.UpdateDropsData(slot0.drops)
			EducateHelper.UpdateDropsData(slot0.event_drops)
			getProxy(EducateProxy):ReduceResForCosts(slot8_1)
			slot4_1:ReduceCnt()
			getProxy(EducateProxy):UpdateOptionData(slot4_1)
			slot0_1:sendNotification(GAME.EDUCATE_MAP_SITE_DONE, {
				optionId = slot5_1,
				drops = slot0.drops,
				eventDrops = slot0.event_drops,
				events = slot0.events,
				branchId = slot0.branch_id
			})
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate map site error: ", slot0.result))
		end
	end)
end

return slot0
