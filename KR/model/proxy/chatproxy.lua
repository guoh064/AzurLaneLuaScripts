local slot0_0
slot0_0 = class("ChatProxy", import(".NetProxy"))
slot0_0.NEW_MSG = "ChatProxy public msg"

slot0_0.InjectPublic = function(slot0, slot1, slot2)
	local slot3, slot8, slot9
	if slot1.id == 0 then
		slot0.text = slot1.args[1] and slot1.args[1].string or ""

		return
	end

	slot3 = i18n("ad_" .. slot1.id)

	for slot7 = 1, #slot1.args do
		slot8 = slot1.args[slot7]
		slot9 = nil

		if slot8.type == PublicArg.TypePlayerName then
			slot9 = slot8.string
		elseif slot8.type == PublicArg.TypeShipId then
			slot10 = pg.ship_data_statistics[slot8.int]

			slot0:AddSprite("shiptype" .. slot7, GetSpriteFromAtlas("shiptype", shipType2print(slot10.type)))

			slot3 = string.gsub(slot3, "shipcolor" .. slot7, ItemRarity.Rarity2HexColor(slot10.rarity - 1))
			slot9 = slot10.name

			if slot2 then
				slot14 = false

				if PLATFORM_CODE == PLATFORM_JP then
					slot14, slot9 = contentWrap(slot9, 18, 1.65)
				end

				if slot14 then
					slot9 = slot9 .. "..." or slot9
				end
			end
		else
			slot9 = (slot8.type ~= PublicArg.TypeEquipId or pg.equip_data_statistics[slot8.int].name) and (slot8.type ~= PublicArg.TypeItemId or Item.getConfigData(slot8.int).name) and (slot8.type ~= PublicArg.TypeNums or slot8.int) and (slot8.type ~= PublicArg.TypeWorldBoss or slot8.string) and slot8.string
		end

		slot3 = string.gsub(slot3, "$" .. slot7, slot9)
	end

	slot0.text = slot3
end

slot0_0.InjectPublicMsg = function(slot0, slot1)
	local slot2, slot3, slot5, slot4_1
	slot2, slot3 = wordVer(slot0, {
		isReplace = true
	})
	slot4_1 = nil

	string.gsub(slot3, ChatConst.EmojiCodeMatch, function (slot0)
		slot4_1 = tonumber(slot0)
	end)

	if slot4_1 then
		slot5 = pg.emoji_template[slot4_1]

		if slot5 then
			slot3 = slot5.desc
		else
			slot4_1 = nil
		end
	end

	return {
		player = slot1,
		content = slot3,
		emojiId = slot4_1,
		timestamp = pg.TimeMgr.GetInstance():GetServerTime()
	}
end

slot0_0.register = function(slot0_1)
	slot0_1:on(50101, function (slot0)
		local slot1
		if slot0.type == ChatConst.CODE_BANED then
			pg.TipsMgr.GetInstance():ShowTips(slot0.content)
		elseif slot0.type == ChatConst.CODE_ACTOBSS_MSG_WORD then
			slot1 = {
				name = slot0.player.name,
				score = slot0.content
			}

			slot0_1:sendNotification(GAME.ACTIVITY_BOSS_MSG_ADDED, slot1)
			table.insert(slot0_1.actBossMsg, slot1)

			if #slot0_1.actBossMsg > 6 then
				table.remove(slot0_1.actBossMsg, 1)
			end
		else
			slot0_1:addNewMsg(ChatMsg.New(ChatConst.ChannelWorld, slot0_0.InjectPublicMsg(slot0.content, Player.New(slot0.player))))
		end
	end)
	slot0_1:on(50103, function (slot0)
		local slot1
		slot1 = {}

		for slot5, slot6 in ipairs(slot0.arg_list) do
			table.insert(slot1, PublicArg.New(slot6))
		end

		slot0_1:addNewMsg(ChatMsg.New(ChatConst.ChannelPublic, {
			id = slot0.ad_id,
			args = slot1,
			timestamp = pg.TimeMgr.GetInstance():GetServerTime()
		}))
	end)

	slot0_1.informs = {}
	slot0_1.actBossMsg = {}
end

slot0_0.addNewMsg = function(slot0, slot1)
	if slot1.id == 0 then
		slot0.top = slot1

		_.each(slot1.args, function (slot0)
			if slot0.string then
				pg.TipsMgr.GetInstance():ShowTips(slot0.string)
			end
		end)
	else
		table.insert(slot0.data, slot1)

		if #slot0.data > 100 then
			table.remove(slot0.data, 1)
		end
	end

	slot0:sendNotification(slot0_0.NEW_MSG, slot1)
end

slot0_0.UpdateMsg = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.data) do
		if slot6:IsSame(slot1.uniqueId) then
			slot0.data[slot5] = slot1
		end
	end
end

slot0_0.GetMessagesByUniqueId = function(slot0, slot1_1)
	return _.select(slot0.data, function (slot0)
		return slot0.uniqueId == slot1_1
	end)
end

slot0_0.clearMsg = function(slot0)
	slot0.data = {}
end

slot0_0.loadUsedEmoji = function(slot0_1)
	local slot2
	slot0_1.usedEmoji = {}
	slot2 = string.split(PlayerPrefs.GetString(ChatConst.EMOJI_SAVE_TAG .. getProxy(PlayerProxy):getRawData().id) or "", ":")

	if #slot2 > 0 then
		_.each(slot2, function (slot0)
			local slot1
			slot1 = string.split(slot0, "|")

			if #slot1 == 2 then
				slot0_1.usedEmoji[tonumber(slot1[1])] = tonumber(slot1[2])
			end
		end)
	end
end

slot0_0.saveUsedEmoji = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.usedEmoji) do
		table.insert(slot1, slot5 .. "|" .. slot6)
	end

	PlayerPrefs.SetString(ChatConst.EMOJI_SAVE_TAG .. getProxy(PlayerProxy):getRawData().id, table.concat(slot1, ":"))
end

slot0_0.getUsedEmoji = function(slot0)
	if not slot0.usedEmoji then
		slot0:loadUsedEmoji()
	end

	return slot0.usedEmoji
end

slot0_0.addUsedEmoji = function(slot0, slot1)
	local slot2
	slot2 = slot0:getUsedEmoji()
	slot2[slot1] = (slot2[slot1] or 0) + 1

	slot0:saveUsedEmoji()
end

slot0_0.loadUsedEmojiIcon = function(slot0)
	local slot2
	slot0.usedEmojiIcon = {}

	for slot4 = 1, 6 do
		slot0.usedEmojiIcon[slot4] = pg.emoji_small_template.all[slot4]
	end

	slot2 = string.split(PlayerPrefs.GetString(ChatConst.EMOJI_ICON_SAVE_TAG .. getProxy(PlayerProxy):getRawData().id) or "", ":")

	if #slot2 > 0 then
		for slot6, slot7 in ipairs(slot2) do
			slot0.usedEmojiIcon[slot6] = tonumber(slot7)
		end
	end
end

slot0_0.saveUsedEmojiIcon = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.usedEmojiIcon) do
		table.insert(slot1, slot6)
	end

	PlayerPrefs.SetString(ChatConst.EMOJI_ICON_SAVE_TAG .. getProxy(PlayerProxy):getRawData().id, table.concat(slot1, ":"))
end

slot0_0.getUsedEmojiIcon = function(slot0)
	if not slot0.usedEmojiIcon then
		slot0:loadUsedEmojiIcon()
	end

	return slot0.usedEmojiIcon
end

slot0_0.addUsedEmojiIcon = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0:getUsedEmojiIcon()
	slot3 = table.indexof(slot2, slot1, 1)

	if slot3 then
		table.remove(slot2, slot3)
	else
		table.remove(slot2, #slot2)
	end

	table.insert(slot2, 1, slot1)
	slot0:saveUsedEmojiIcon()
end

slot0_0.GetAllTypeChatMessages = function(slot0, slot1)
	local slot3, slot4, slot2_1, slot5_1, slot6_1, slot7_1
	slot2_1 = {}
	slot3 = getProxy(ChatProxy)

	if not slot3 then
		return
	end

	_.each(slot3:getRawData(), function (slot0)
		table.insert(slot2_1, slot0)
	end)

	slot4 = getProxy(GuildProxy)

	if slot4:getRawData() then
		_.each(slot4:getChatMsgs(), function (slot0)
			table.insert(slot2_1, slot0)
		end)
	end

	slot5_1 = getProxy(FriendProxy)

	_.each(slot5_1:getCacheMsgList(), function (slot0)
		table.insert(slot2_1, slot0)
	end)

	slot6_1 = _(slot2_1)
	slot6_1 = slot6_1:chain()
	slot6_1 = slot6_1:filter(function (slot0)
		return not slot5_1:isInBlackList(slot0.playerId)
	end)
	slot6_1 = slot6_1:sort(function (slot0, slot1)
		return slot0.timestamp < slot1.timestamp
	end)
	slot2_1 = slot6_1:value()
	slot6_1 = NotificationLayer.ChannelBits.recv
	slot7_1 = bit.lshift(1, ChatConst.ChannelAll)
	slot2_1 = _.filter(slot2_1, function (slot0)
		return slot6_1 == slot7_1 or bit.band(slot6_1, bit.lshift(1, slot0.type)) > 0
	end)
	slot2_1 = _.slice(slot2_1, #slot2_1 - slot1 + 1, slot1)

	return slot2_1
end

return slot0_0
