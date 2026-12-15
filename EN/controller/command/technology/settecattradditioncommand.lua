slot0 = class("SetTecAttrAdditionCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.sendList
	slot4_1 = slot2.onSuccess
	slot5 = {
		techset_list = slot3_1
	}

	print("64009 Set Attr Addition")

	if Application.isEditor then
		print_r(slot3_1)
	end

	slot6 = pg.ConnectionMgr.GetInstance()

	slot6:Send(64009, slot5, 64010, function (slot0)
		if slot0.result == 0 then
			getProxy(TechnologyNationProxy):initSetableAttrAddition(slot3_1)
			slot0_1:sendNotification(TechnologyConst.SET_TEC_ATTR_ADDITION_FINISH, {
				onSuccess = slot4_1
			})
			pg.TipsMgr.GetInstance():ShowTips(i18n("attrset_save_success"))
		else
			pg.TipsMgr.GetInstance():ShowTips("64009 Error Code:" .. slot0.result)
		end
	end)
end

return slot0
