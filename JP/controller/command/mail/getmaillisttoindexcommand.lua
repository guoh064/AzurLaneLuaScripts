slot0 = class("GetMailListToIndexCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot3_1, slot4_1, slot5_1, slot6_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.index
	slot4_1 = slot2.callback
	slot5_1 = getProxy(MailProxy)
	slot6_1 = nil

	slot6_1 = function(slot0_2)
		local slot1, slot2, slot3, slot4
		slot1 = 1
		slot2 = getProxy(MailProxy)
		slot2, slot3 = slot2:GetNextIndex()
		slot4 = pg.ConnectionMgr.GetInstance()

		slot4:Send(30002, {
			type = 1,
			index_begin = slot2,
			index_end = slot3
		}, 30003, function (slot0)
			local slot2
			slot2 = slot5_1

			slot2:AddNextMails(underscore.map(slot0.mail_list, function (slot0)
				return Mail.New(slot0)
			end))

			if #slot5_1.ids < slot3_1 then
				slot6_1(slot0_2)
			else
				slot0_2()
			end
		end)
	end

	slot6_1(function ()
		existCall(slot4_1)
		slot0_1:sendNotification(GAME.GET_MAIL_LIST_TO_INDEX_DONE)
	end)
end

return slot0
