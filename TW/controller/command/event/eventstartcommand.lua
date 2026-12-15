local slot0_0
slot0_0 = class("EventStartCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0_1, slot1)
	local slot8, slot9, slot10, slot11, slot12, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1
	slot3_1 = slot1:getBody().event
	slot4_1 = slot3_1.id
	slot5_1 = slot3_1.shipIds
	slot6_1 = getProxy(EventProxy)
	slot7_1 = slot3_1:IsActivityType()

	if not slot7_1 and not slot6_1:CanStartEvent() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("event_fleet_busy"))
		slot6_1:FlushIfDirty()

		return
	end

	slot8, slot9 = slot6_1:CanJoinEvent(slot3_1)

	if not slot8 then
		if slot9 then
			pg.TipsMgr.GetInstance():ShowTips(slot9)
		end

		return
	end

	slot10 = function()
		if slot7_1 then
			slot0_1:sendNotification(GAME.ACT_COLLECTION_EVENT_OP, {
				arg2 = 0,
				cmd = ActivityConst.COLLETION_EVENT_OP_JOIN,
				arg1 = slot4_1,
				arg_list = slot5_1,
				event = slot3_1
			})
		else
			slot6_1:SendEventRequest(13003, {
				id = slot4_1,
				ship_id_list = slot5_1
			}, 13004, function (slot0)
				if slot0.result == 0 then
					slot0_0.OnStart(slot3_1)
				else
					pg.TipsMgr.GetInstance():ShowTips(errorTip("event_start_fail", slot0.result))
				end
			end)
		end
	end

	slot11 = slot3_1:getOilConsume()

	if slot11 > 0 then
		slot12 = pg.MsgboxMgr.GetInstance()

		slot12:ShowMsgBox({
			content = i18n("event_oil_consume", slot11),
			onYes = slot10
		})
	else
		slot10()
	end
end

slot0_0.OnStart = function(slot0)
	local slot1
	pg.TipsMgr.GetInstance():ShowTips(i18n("event_start_success"))

	slot1 = getProxy(EventProxy)
	slot2 = getProxy(PlayerProxy)
	slot3 = slot2:getData()

	slot3:consume({
		oil = slot0:getOilConsume()
	})
	slot2:updatePlayer(slot3)

	slot0.finishTime = pg.TimeMgr.GetInstance():GetServerTime() + slot0.template.collect_time

	slot1:updateInfoList({
		slot0
	})
end

return slot0_0
