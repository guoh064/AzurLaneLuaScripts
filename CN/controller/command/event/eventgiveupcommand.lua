local slot0_0
slot0_0 = class("EventGiveUpCommand", pm.SimpleCommand)

slot0_0.execute = function(slot0, slot1)
	local slot4, slot3_1
	slot3_1 = slot1:getBody().id
	slot4 = getProxy(EventProxy)

	if slot4:getEventInfo(slot3_1):IsActivityType() then
		slot0:sendNotification(GAME.ACT_COLLECTION_EVENT_OP, {
			arg2 = 0,
			cmd = ActivityConst.COLLETION_EVENT_OP_GIVE_UP,
			arg1 = slot3_1,
			arg_list = {}
		})
	else
		slot4:SendEventRequest(13007, {
			id = slot3_1
		}, 13008, function (slot0)
			if slot0.result == 0 then
				slot0_0.OnCancel(slot3_1)
			else
				pg.TipsMgr.GetInstance():ShowTips(errorTip("event_giveup_fail", slot0.result))
			end
		end)
	end
end

slot0_0.OnCancel = function(slot0)
	pg.TipsMgr.GetInstance():ShowTips(i18n("event_giveup_success"))

	slot1 = getProxy(EventProxy)
	slot2 = slot1:getEventInfo(slot0)
	slot2.finishTime = 0
	slot2.shipIds = {}

	slot1:updateInfoList({
		slot2
	})
end

return slot0_0
