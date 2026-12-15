slot0 = class("EventFlushCommand", pm.SimpleCommand)

slot0.execute = function(slot0, slot1)
	local slot3, slot2_1
	slot2_1 = getProxy(EventProxy)

	if slot2_1:IsFlushing() then
		return
	end

	slot2_1:SetFlushing(true)

	slot3 = pg.ConnectionMgr.GetInstance()

	slot3:Send(13009, {
		type = 0
	}, 13010, function (slot0)
		slot2_1:SetFlushing(false)

		if slot0.result == 0 then
			slot2_1:SetDirty(false)
			slot2_1:updateAll(slot0.collection_list)
		else
			slot2_1:SetDirty(true)
			pg.TipsMgr.GetInstance():ShowTips(errorTip("event_flush_fail", slot0.result))
		end
	end)
end

return slot0
