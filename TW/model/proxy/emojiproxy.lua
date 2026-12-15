local slot0_0
slot0_0 = class("EmojiProxy", import(".NetProxy"))
slot0_0.NEW_EMOJI_SAVE_TAG = "new_emoji_save_tag_"

slot0_0.register = function(slot0)
	slot0._initedTag = false
	slot0._emojiIDList = {}
	slot0._newIDList = {}
end

slot0_0.getInitedTag = function(slot0)
	return slot0._initedTag
end

slot0_0.setInitedTag = function(slot0)
	slot0._initedTag = true
end

slot0_0.getNewEmojiIDLIst = function(slot0)
	return Clone(slot0._newIDList)
end

slot0_0.addToEmojiIDLIst = function(slot0, slot1)
	if table.indexof(slot0._emojiIDList, slot1, 1) then
		return
	end

	table.insert(slot0._emojiIDList, slot1)
end

slot0_0.saveNewEmojiIDList = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0._newIDList) do
		table.insert(slot1, slot6)
	end

	PlayerPrefs.SetString(slot0_0.NEW_EMOJI_SAVE_TAG .. getProxy(PlayerProxy):getRawData().id, table.concat(slot1, ":"))
end

slot0_0.loadNewEmojiIDList = function(slot0)
	local slot2
	slot0._newIDList = {}
	slot2 = string.split(PlayerPrefs.GetString(slot0_0.NEW_EMOJI_SAVE_TAG .. getProxy(PlayerProxy):getRawData().id) or "", ":")

	if #slot2 > 0 then
		for slot6, slot7 in pairs(slot2) do
			table.insert(slot0._newIDList, tonumber(slot7))
		end
	end
end

slot0_0.addNewEmojiID = function(slot0, slot1)
	if table.indexof(slot0._emojiIDList, slot1, 1) then
		return
	end

	table.insert(slot0._emojiIDList, slot1)
	table.insert(slot0._newIDList, slot1)
	slot0:saveNewEmojiIDList()
end

slot0_0.removeNewEmojiID = function(slot0, slot1)
	local slot2
	slot2 = table.indexof(slot0._newIDList, slot1, 1)

	if not slot2 then
		assert(false, "new emoji list does not exit this emojiID:" .. slot1)
	else
		table.remove(slot0._newIDList, slot2)
	end

	slot0:saveNewEmojiIDList()
end

slot0_0.fliteNewEmojiDataByType = function(slot0)
	local slot1, slot7, slot8
	slot1 = {}

	for slot5, slot6 in pairs(slot0._newIDList) do
		slot7 = pg.emoji_template[slot6]
		slot8 = slot7.type[1]

		if not slot1[slot8] then
			slot1[slot8] = {
				slot7
			}
		else
			table.insert(slot1[slot8], slot7)
		end
	end

	return slot1
end

slot0_0.getEmojiDataByType = function(slot0, slot1)
	local slot2, slot8
	slot2 = {}

	for slot6, slot7 in pairs(slot0._emojiIDList) do
		slot8 = pg.emoji_template[slot7]

		if table.contains(slot8.type, slot1) then
			table.insert(slot2, slot8)
		end
	end

	return slot2
end

slot0_0.getExEmojiDataByType = function(slot0, slot1)
	local slot2, slot8
	slot2 = {}

	for slot6, slot7 in pairs(slot0._emojiIDList) do
		if not table.contains(slot0._newIDList, slot7) then
			slot8 = pg.emoji_template[slot7]

			if table.contains(slot8.type, slot1) then
				table.insert(slot2, slot8)
			end
		end
	end

	return slot2
end

return slot0_0
