slot0 = class("NewEducateRefreshChoiceCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3, slot7, slot4_1, slot5_1
	slot2 = slot1:getBody()
	slot3 = slot2.id
	slot4_1 = slot2.idx
	slot5_1 = getProxy(NewEducateProxy):GetCurChar()

	if slot5_1:GetResByType(NewEducateChar.RES_TYPE.REFRESH_CHOICE) <= 0 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("common_no_resource"))

		return
	end

	slot7 = pg.ConnectionMgr.GetInstance()

	slot7:Send(29105, {
		id = slot3,
		index = slot4_1
	}, 29106, function (slot0)
		local slot2, slot3, slot6
		if slot0.result == 0 then
			slot2 = getProxy(NewEducateProxy):GetCurChar():GetFSM():GetPriorityState()

			slot2:UpdataData(slot0.cache)

			slot3 = getProxy(NewEducateProxy)
			slot6 = slot5_1

			slot3:Cost({
				number = 1,
				type = NewEducateConst.DROP_TYPE.RES,
				id = slot6:GetResIdByType(NewEducateChar.RES_TYPE.REFRESH_CHOICE)
			})
			slot0_1:sendNotification(GAME.NEW_EDUCATE_REFRESH_CHOICE_DONE, {
				idx = slot4_1,
				newId = slot2:GetChoices()[slot4_1]
			})
		else
			pg.TipsMgr.GetInstance():ShowTips("NewEducate_RefreshChoice_Error: " .. slot0.result)
		end
	end)
end

return slot0
