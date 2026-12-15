slot0 = class("BuildShipBluePrintCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot4, slot7, slot8, slot9, slot10, slot11, slot13, slot14, slot15, slot3_1, slot5_1, slot6_1, slot12_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4 = slot2.hideTip
	slot5_1 = getProxy(TechnologyProxy)
	slot6_1 = slot5_1:getBluePrintById(slot3_1)
	slot7, slot8 = slot6_1:isFinishPrevTask()

	if not slot8 then
		pg.TipsMgr.GetInstance():ShowTips("without finish pre task")

		return
	end

	slot9 = slot5_1:getColdTime()
	slot10 = pg.TimeMgr.GetInstance():GetServerTime()

	if slot10 < slot9 then
		slot11 = slot9 - slot10

		if slot11 < 0 then
			slot11 = 0
		end

		slot12_1 = math.floor(slot11 / 86400)
		slot13 = nil

		if slot12_1 > 0 then
			slot13 = i18n("time_remaining_tip") .. slot12_1 .. i18n("word_date")
		else
			slot14 = math.floor(slot11 / 3600)

			if slot14 > 0 then
				slot13 = i18n("time_remaining_tip") .. slot14 .. i18n("word_hour")
			else
				slot15 = math.floor(slot11 / 60)
				slot13 = slot15 > 0 and i18n("time_remaining_tip") .. slot15 .. i18n("word_minute") or i18n("time_remaining_tip") .. slot11 .. i18n("word_second")
			end
		end

		pg.TipsMgr.GetInstance():ShowTips(i18n("blueprint_cannot_build_tip", slot13))

		return
	end

	slot11 = {}
	slot12_1 = slot5_1:getBuildingBluePrint()

	if slot12_1 then
		table.insert(slot11, function (slot0_2)
			local slot3
			slot3 = pg.MsgboxMgr.GetInstance()

			slot3:ShowMsgBox({
				content = i18n("cannot_build_multiple_printblue", slot12_1:getShipVO():getConfig("name"), slot6_1:getShipVO():getConfig("name")),
				onYes = function ()
					slot0_1:sendNotification(GAME.STOP_BLUEPRINT, {
						id = slot12_1.id,
						callback = slot0_2
					})
				end
			})
		end)
	else
		table.insert(slot11, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				content = i18n("blueprint_build_time_tip"),
				onYes = slot0
			})
		end)
	end

	seriesAsync(slot11, function ()
		local slot0
		slot0 = pg.ConnectionMgr.GetInstance()

		slot0:Send(63200, {
			blueprint_id = slot3_1
		}, 63201, function (slot0)
			if slot0.result == 0 then
				slot5_1:updateColdTime()
				slot6_1:start(slot0.time)
				slot5_1:updateBluePrint(slot6_1)
				slot0_1:sendNotification(GAME.BUILD_SHIP_BLUEPRINT_DONE)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("printblue_build_erro") .. slot0.result)
			end
		end)
	end)
end

return slot0
