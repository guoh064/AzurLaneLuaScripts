slot0 = class("DeleteCollectionMailCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot5, slot2_1, slot3_1
	slot2_1 = slot1:getBody()
	slot3_1 = getProxy(MailProxy)

	if slot3_1:getCollecitonMail(slot2_1) == nil then
		print("邮件不存在: " .. slot2_1)

		return
	end

	slot5 = pg.ConnectionMgr.GetInstance()

	slot5:Send(30008, {
		mail_id = slot2_1
	}, 30009, function (slot0)
		if slot0.result == 0 then
			slot3_1:removeCollectionMail(slot2_1)
			slot0_1:sendNotification(GAME.DELETE_COLLECTION_MAIL_DONE, slot2_1)
		else
			pg.TipsMgr.GetInstance():ShowTips(errorTip("", slot0.result))
		end
	end)
end

return slot0
