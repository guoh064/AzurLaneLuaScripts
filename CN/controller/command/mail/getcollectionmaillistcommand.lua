slot0 = class("GetCollectionMailListCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot3_1, slot4_1, slot5_1
	slot3_1 = slot1:getBody().callback
	slot4_1 = getProxy(MailProxy)

	if slot4_1.collectionIds then
		return
	end

	slot4_1.collectionIds = {}
	slot5_1 = nil

	slot5_1 = function(slot0_2)
		local slot3
		slot3 = pg.ConnectionMgr.GetInstance()

		slot3:Send(30004, {
			index_begin = #slot4_1.collectionIds + 1,
			index_end = #slot4_1.collectionIds + SINGLE_MAIL_REQUIRE_SIZE
		}, 30005, function (slot0)
			local slot1
			slot1 = underscore.map(slot0.mail_list, function (slot0)
				return BaseMail.New(slot0)
			end)

			slot4_1:AddCollectionMails(slot1)

			if #slot1 < SINGLE_MAIL_REQUIRE_SIZE then
				slot0_2()
			else
				slot5_1(slot0_2)
			end
		end)
	end

	slot5_1(function ()
		existCall(slot3_1)
		slot0_1:sendNotification(GAME.GET_COLLECTION_MAIL_LIST_DONE)
	end)
end

return slot0
