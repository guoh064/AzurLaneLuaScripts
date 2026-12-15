slot0 = class("GetMailListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot5, slot6, slot7, slot8, slot3_1, slot4_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.cmd
	slot4_1 = slot2.callback
	slot5, slot6, slot7 = switch(slot3_1, {
		new = function ()
			return 1, getProxy(MailProxy):GetNewIndex()
		end,
		next = function ()
			return 1, getProxy(MailProxy):GetNextIndex()
		end,
		important = function ()
			return 2, 0, 0
		end,
		rare = function ()
			return 3, 0, 0
		end
	})

	if slot7 < slot6 then
		warning("without mail can require")

		return
	end

	slot8 = pg.ConnectionMgr.GetInstance()

	slot8:Send(30002, {
		type = slot5,
		index_begin = slot6,
		index_end = slot7
	}, 30003, function (slot0)
		local slot1_2
		slot1_2 = underscore.map(slot0.mail_list, function (slot0)
			return Mail.New(slot0)
		end)

		switch(slot3_1, {
			new = function ()
				getProxy(MailProxy):AddNewMails(slot1_2)
			end,
			next = function ()
				getProxy(MailProxy):AddNextMails(slot1_2)
			end,
			important = function ()
				getProxy(MailProxy):SetImportantMails(slot1_2)
			end,
			rare = function ()
				getProxy(MailProxy):SetRareMails(slot1_2)
			end
		})
		existCall(slot4_1)
		slot0_1:sendNotification(GAME.GET_MAIL_LIST_DONE)
	end)
end

return slot0
