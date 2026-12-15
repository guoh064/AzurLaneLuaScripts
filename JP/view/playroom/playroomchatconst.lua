local slot0_0, slot1_0, slot2_0
slot0_0 = class("PlayRoomChatConst")
slot0_0.CHANNEL_PLAYROOM = 1
slot0_0.CHANNEL_WORLD = 2
slot0_0.CHANNEL_FRIEND = 4
slot0_0.CHANNEL_GUILD = 8
slot1_0 = {
	slot0_0.CHANNEL_PLAYROOM,
	slot0_0.CHANNEL_WORLD,
	slot0_0.CHANNEL_FRIEND,
	slot0_0.CHANNEL_GUILD
}
slot2_0 = {
	i18n("match_ui_chat"),
	i18n("channel_name_2"),
	i18n("island_friend"),
	i18n("channel_name_5")
}
slot0_0.CHANNEL_ALL = IndexConst.BitAll(slot1_0)
slot0_0.CHANNELS = {}

table.insert(slot0_0.CHANNELS, slot0_0.CHANNEL_ALL)

for slot6, slot7 in ipairs(slot1_0) do
	table.insert(slot0_0.CHANNELS, slot7)
end

slot0_0.CHANNEL2CN = function(slot0)
	if slot0 == slot0_0.CHANNEL_ALL then
		return i18n("channel_name_1")
	end

	return slot2_0[table.indexof(slot1_0, slot0)]
end

slot0_0.SEND_CHANNELS = {
	slot0_0.CHANNEL_PLAYROOM,
	slot0_0.CHANNEL_WORLD,
	slot0_0.CHANNEL_GUILD
}

return slot0_0
