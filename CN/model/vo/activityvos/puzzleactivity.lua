local slot0_0
slot0_0 = class("PuzzleActivity", import("model.vo.Activity"))
slot0_0.CMD_COMPLETE = 1
slot0_0.CMD_ACTIVATE = 2
slot0_0.CMD_UNLCOK_TIP = 3
slot0_0.CMD_EARN_EXTRA = 4
slot0_0.CONFIG_ID_TYPE = {
	EASTER_EGG = 3,
	PUZZLE = 1
}

slot0_0.GetPicturePuzzleIds = function(slot0)
	local slot2
	slot1 = slot0.id
	slot2 = pg.activity_event_picturepuzzle[slot1]

	assert(slot2, "Can't Find activity_event_picturepuzzle 's ID : " .. (slot1 or "NIL"))

	slot3 = Clone(slot2.pickup_picturepuzzle)

	table.insertto(slot3, slot2.drop_picturepuzzle)

	return slot3
end

slot0_0.readyToAchieve = function(slot0)
	local slot2
	slot2 = pg.activity_event_picturepuzzle[slot0.id]

	if slot0:getConfig("config_id") == PuzzleActivity.CONFIG_ID_TYPE.EASTER_EGG then
		return slot0.data1 == 0 and #slot0.data2_list >= #slot2.pickup_picturepuzzle
	end

	return slot0_0.super.readyToAchieve(slot0)
end

return slot0_0
