slot0 = class("NewEducateUpgradeNormalSiteCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	slot3_1 = slot1
	slot2 = slot1.getBody(slot3_1)
	slot3_1 = slot2 and slot2.callback
	slot4_1 = slot2.id
	slot5_1 = slot2.normalId

	if getProxy(NewEducateProxy):GetCurChar():GetFSM():CheckPriorityStystem() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("child2_priority_tip"))

		return
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(29070, {
		id = slot4_1,
		work_id = slot5_1
	}, 29071, function (slot0)
		local slot4
		if slot0.result == 0 then
			local slot1_2
			slot1_2 = pg.child2_site_normal[slot5_1]
			slot4 = getProxy(NewEducateProxy)
			slot4 = slot4:GetCurChar()

			slot4:UpdateNormalType2Id(slot1_2.type, underscore.detect(pg.child2_site_normal.get_id_list_by_character[slot4_1], function (slot0)
				local slot1
				slot1 = pg.child2_site_normal[slot0]

				return slot1.type == slot1_2.type and slot1.site_lv == slot1_2.site_lv + 1
			end))
			existCall(slot3_1)

			return
		end

		pg.TipsMgr.GetInstance():ShowTips("NewEducate_UpgradeNormalSite: " .. slot0.result)
	end)
end

return slot0
