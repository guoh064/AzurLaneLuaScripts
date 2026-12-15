local slot0_0
slot0_0 = class("MailProxy", import(".NetProxy"))
slot0_0.MAIL_TOTAL = "mail total"
slot0_0.MAIL_OPENNED = "mail openned"
slot0_0.MAIL_ATTACHMENT_TAKEN = "mail attachment taken"
slot0_0.UPDATE_ATTACHMENT_COUNT = "UPDATE_ATTACHMENT_COUNT"
slot0_0.DEAL_CMD_LIST = {
	"read",
	"important",
	"unimportant",
	"delete",
	"attachment",
	"overflow",
	"move"
}
slot0_0.MailMessageBoxType = {
	OverflowConfirm = 3,
	ReDropConfirm = 5,
	ShowTips = 2,
	ReceiveAward = 1,
	RewardStoreroom = 4
}

slot0_0.register = function(slot0_1)
	slot0_1.data = {}
	slot0_1.total = 0
	slot0_1.totalExist = 0
	slot0_1.totalExistMailId = nil
	slot0_1.ids = {}
	slot0_1.importantIds = nil
	slot0_1.rareIds = nil
	slot0_1.collectionData = {}
	slot0_1.collectionIds = nil

	slot0_1:on(30001, function (slot0)
		slot0_1:unpdateUnreadCount(slot0.unread_number)
		slot0_1:updateTotal(slot0.total_number)
	end)
end

slot0_0.getMail = function(slot0, slot1)
	if slot0.data[slot1] ~= nil then
		return slot0.data[slot1]:clone()
	end
end

slot0_0.updateMail = function(slot0, slot1)
	assert(isa(slot1, Mail), "should be an instance of Mail")

	slot0.data[slot1.id] = slot1:clone()
end

slot0_0.removeMail = function(slot0, slot1)
	slot0.total = slot0.total - 1

	if slot0.totalExist > 0 and slot1 <= slot0.totalExistMailId then
		slot0.totalExist = slot0.totalExist - 1

		table.removebyvalue(slot0.ids, slot1)
	end

	if slot0.data[slot1] then
		if slot0.importantIds and slot0.data[slot1].importantFlag then
			table.removebyvalue(slot0.importantIds, slot1)
		end

		if slot0.rareIds and slot0.data[slot1]:IsRare() then
			table.removebyvalue(slot0.rareIds, slot1)
		end
	end

	slot0.data[slot1] = nil
end

slot0_0.getCollecitonMail = function(slot0, slot1)
	if slot0.collectionData[slot1] then
		return slot0.collectionData[slot1]:clone()
	end
end

slot0_0.updateCollectionMail = function(slot0, slot1)
	assert(isa(slot1, BaseMail), "should be an instance of BaseMail")

	slot0.collectionData[slot1.id] = slot1:clone()
end

slot0_0.removeCollectionMail = function(slot0, slot1)
	assert(slot0.collectionData[slot1] ~= nil, "mail should exist")

	slot0.collectionData[slot1] = nil

	table.removebyvalue(slot0.collectionIds, slot1)
end

slot0_0.DealMailOperation = function(slot0_1, slot1_1, slot2)
	switch(slot2, {
		read = function ()
			slot0_1._existUnreadCount = slot0_1._existUnreadCount - 1

			if slot0_1.data[slot1_1] then
				slot0_1.data[slot1_1]:setReadFlag(true)
			end
		end,
		important = function ()
			if slot0_1.data[slot1_1] then
				slot0_1.data[slot1_1]:setImportantFlag(true)

				if slot0_1.importantIds then
					table.dichotomyInsert(slot0_1.importantIds, slot1_1)
				end
			end
		end,
		unimportant = function ()
			if slot0_1.data[slot1_1] then
				slot0_1.data[slot1_1]:setImportantFlag(false)

				if slot0_1.importantIds then
					table.removebyvalue(slot0_1.importantIds, slot1_1)
				end
			end
		end,
		delete = function ()
			slot0_1:removeMail(slot1_1)
		end,
		attachment = function ()
			if slot0_1.data[slot1_1] then
				slot0_1.data[slot1_1]:setAttachFlag(true)
				slot0_1.data[slot1_1]:setReadFlag(true)
			end
		end,
		overflow = function ()
		end,
		move = function ()
			if slot0_1.data[slot1_1] then
				slot0_1:removeMail(slot1_1)
				slot0_1:updateCollectionMail(slot0_1.data[slot1_1])

				if slot0_1.collectionIds then
					table.dichotomyInsert(slot0_1.collectionIds, slot1_1)
				end
			end
		end
	})
end

slot0_0.IsDirty = function(slot0)
	return slot0.totalExist < slot0.total
end

slot0_0.GetNewIndex = function(slot0)
	return slot0.total - math.min(slot0.total - slot0.totalExist, SINGLE_MAIL_REQUIRE_SIZE) + 1, slot0.total
end

slot0_0.GetNextIndex = function(slot0)
	slot2 = slot0.totalExist - #slot0.ids

	return slot2 - math.min(slot0.totalExist - #slot0.ids, SINGLE_MAIL_REQUIRE_SIZE) + 1, slot2
end

slot0_0.AddNewMails = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		slot0:updateMail(slot8)

		if slot8.importantFlag then
			table.insert(slot2, slot8.id)
		end

		if slot8:IsRare() then
			table.insert(slot3, slot8.id)
		end
	end

	slot0.ids = table.mergeArray(slot0.ids, underscore.map(slot1, function (slot0)
		return slot0.id
	end))

	if #slot2 > 0 and slot0.importantIds then
		slot0.importantIds = table.mergeArray(slot0.importantIds, slot2)
	end

	if #slot3 > 0 and slot0.rareIds then
		slot0.rareIds = table.mergeArray(slot0.rareIds, slot3)
	end

	slot0.totalExist = slot0.total

	if slot0.totalExist > 0 then
		slot0.totalExistMailId = slot0.ids[#slot0.ids]
	end
end

slot0_0.AddNextMails = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0:updateMail(slot6)
	end

	slot0.ids = table.mergeArray(underscore.map(slot1, function (slot0)
		return slot0.id
	end), slot0.ids)
end

slot0_0.SetImportantMails = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0:updateMail(slot6)
	end

	slot0.importantIds = underscore.map(slot1, function (slot0)
		return slot0.id
	end)
end

slot0_0.SetRareMails = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0:updateMail(slot6)
	end

	slot0.rareIds = underscore.map(slot1, function (slot0)
		return slot0.id
	end)
end

slot0_0.AddCollectionMails = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0:updateCollectionMail(slot6)
	end

	slot0.collectionIds = table.mergeArray(slot0.collectionIds, underscore.map(slot1, function (slot0)
		return slot0.id
	end))
end

slot0_0.GetMails = function(slot0_1, slot1)
	return underscore.map(slot1, function (slot0)
		return slot0_1.data[slot0]
	end)
end

slot0_0.GetCollectionMails = function(slot0_1, slot1)
	return underscore.map(slot1, function (slot0)
		return slot0_1.collectionData[slot0]
	end)
end

slot0_0.GetMailsAttachments = function(slot0, slot1)
	local slot2, slot8
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		slot8 = slot0.data[slot7]

		if not slot8.attachFlag then
			for slot12, slot13 in ipairs(slot8.attachments) do
				table.insert(slot2, Clone(slot13))
			end
		end
	end

	return PlayerConst.MergeSameDrops(slot2)
end

slot0_0.GetUnreadCount = function(slot0)
	return slot0._existUnreadCount
end

slot0_0.unpdateUnreadCount = function(slot0, slot1)
	slot0._existUnreadCount = slot1

	slot0:sendNotification(slot0_0.UPDATE_ATTACHMENT_COUNT)
end

slot0_0.updateTotal = function(slot0, slot1)
	slot0.total = slot1

	slot0:sendNotification(slot0_0.MAIL_TOTAL, slot0.total)
end

return slot0_0
