slot0 = class("StartCampTecCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot7, slot8, slot3_1, slot4_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.tecID
	slot4_1 = slot2.levelID
	slot5 = pg.TimeMgr.GetInstance():DescCDTime(pg.fleet_tech_template[slot4_1].time)
	slot6_1 = getProxy(TechnologyNationProxy)
	slot7 = slot6_1:getStudyingTecItem()

	if slot7 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("technology_uplevel_error_studying", pg.fleet_tech_group[slot7].name))

		return
	end

	slot8 = pg.MsgboxMgr.GetInstance()

	slot8:ShowMsgBox({
		content = i18n("technology_uplevel_error_no_res", pg.fleet_tech_template[slot4_1].cost, slot5, math.fmod(slot2.levelID, 1000) - 1, math.fmod(slot2.levelID, 1000)),
		onYes = function ()
			local slot1
			if getProxy(PlayerProxy):getData().gold < pg.fleet_tech_template[slot4_1].cost then
				pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_gold"))

				return
			end

			slot1 = pg.ConnectionMgr.GetInstance()

			slot1:Send(64001, {
				tech_group_id = slot3_1,
				tech_id = slot4_1
			}, 64002, function (slot0)
				local slot2, slot3
				if slot0.result == 0 then
					slot6_1:updateTecItem(slot3_1, nil, slot4_1, pg.TimeMgr.GetInstance():GetServerTime() + pg.fleet_tech_template[slot4_1].time)
					slot6_1:setTimer()
					slot0_1:sendNotification(TechnologyConst.START_TEC_BTN_SUCCESS, slot3_1)
					slot6_1:refreshRedPoint()
					slot0_1:sendNotification(TechnologyConst.UPDATE_REDPOINT_ON_TOP)

					slot2 = getProxy(PlayerProxy)
					slot3 = slot2:getData()

					slot3:consume({
						[id2res(1)] = pg.fleet_tech_template[slot4_1].cost
					})
					slot2:updatePlayer(slot3)
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("coloring_cell", slot0.result))
				end
			end)
		end
	})
end

return slot0
