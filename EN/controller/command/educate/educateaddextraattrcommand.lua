slot0 = class("EducateAddExtraAttrCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3, slot2_1
	slot2_1 = slot1:getBody()
	slot3 = slot2_1 and slot2_1.callback

	pg.ConnectionMgr.GetInstance():Send(27039, {
		attr_id = slot2_1.id
	}, 27040, function (slot0)
		if slot0.result == 0 then
			getProxy(EducateProxy):AddExtraAttr(slot2_1.id)
			slot0_1:sendNotification(GAME.EDUCATE_ADD_EXTRA_ATTR_DONE)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("educate add extra attr error: ", slot0.result))
		end
	end)
end

return slot0
