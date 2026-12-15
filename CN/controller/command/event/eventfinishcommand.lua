local slot0_0
slot0_0 = class("EventFinishCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0, slot1)
	local slot2, slot6, slot7, slot8, slot9, slot3_1, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.id
	slot4_1 = slot2.callback
	slot5_1 = slot2.onConfirm
	slot6 = getProxy(EventProxy)
	slot7 = slot6:getEventInfo(slot3_1)
	slot8, slot9 = slot6:CanFinishEvent(slot7)

	if not slot8 then
		if slot9 then
			pg.TipsMgr.GetInstance():ShowTips(slot9)
		end

		if slot4_1 then
			slot4_1()
		end

		return
	end

	if slot7:IsActivityType() then
		slot0:sendNotification(GAME.ACT_COLLECTION_EVENT_OP, {
			arg2 = 0,
			cmd = ActivityConst.COLLETION_EVENT_OP_SUBMIT,
			arg1 = slot3_1,
			arg_list = {},
			callBack = slot4_1,
			onConfirm = slot5_1
		})
	else
		slot6:SendEventRequest(13005, {
			id = slot3_1
		}, 13006, function (slot0)
			if slot0.result == 0 then
				getProxy(EventProxy):getEventInfo(slot3_1):SavePrevFormation()
				slot0_0.OnFinish(slot3_1, slot0, slot5_1)

				if slot4_1 then
					slot4_1()
				end
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("event_finish_fail", slot0.result))

				if slot4_1 then
					slot4_1()
				end
			end
		end)
	end
end

slot0_0.OnFinish = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot13, slot14, slot11_1
	pg.TipsMgr.GetInstance():ShowTips(i18n("event_finish_success"))

	slot3 = getProxy(EventProxy)
	slot4 = {}
	slot5 = {}

	if slot1.exp > 0 then
		slot6 = getProxy(BayProxy)

		for slot11, slot12 in ipairs(slot3:getEventInfo(slot0).shipIds) do
			slot13 = slot6:getShipById(slot12)

			if slot13 then
				slot14 = Clone(slot13)

				slot14:addExp(slot1.exp)
				slot6:updateShip(slot14)
				table.insert(slot4, slot13)
				table.insert(slot5, slot14)
			end
		end
	end

	slot6 = PlayerConst.addTranDrop(slot1.drop_list)
	slot7 = getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_EVENT)

	if slot7 then
		slot8 = slot7:getConfig("config_client").shopActID

		if slot8 then
			local slot9_1
			slot9_1 = getProxy(ShopsProxy)
			slot9_1 = slot9_1:getActivityShopById(slot8)
			slot9_1 = slot9_1:GetResList()[1]

			_.each(slot6, function (slot0)
				if slot0.type == slot9_1.type and slot0.id == slot9_1.id then
					slot0.catchupActTag = true
				end
			end)
			table.sort(slot6, CompareFuncs({
				function (slot0)
					return slot0.catchupActTag and 1 or 0
				end
			}))
		end
	end

	slot8 = getProxy(PlayerProxy)
	slot9 = slot8:getData()
	slot9.collect_attack_count = slot9.collect_attack_count + 1

	slot8:updatePlayer(slot9)

	slot10 = slot3:getEventInfo(slot0)
	slot11_1 = {
		{
			id = slot0
		}
	}

	_.each(slot1.new_collection, function (slot0)
		table.insert(slot11_1, EventInfo.New(slot0))
	end)
	slot3:updateInfoList(slot11_1)
	pg.m02:sendNotification(GAME.EVENT_SHOW_AWARDS, {
		eventId = slot0,
		oldShips = slot4,
		newShips = slot5,
		awards = slot6,
		isCri = slot1.is_cri > 0,
		onConfirm = slot2
	})
end

return slot0_0
