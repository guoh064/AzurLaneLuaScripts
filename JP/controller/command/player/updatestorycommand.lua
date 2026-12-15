slot0 = class("UpdateStoryCommand", pm.SimpleCommand)

slot0.execute = function(slot0_1, slot1)
	local slot2, slot9, slot10, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	slot2 = slot1:getBody()
	slot3_1 = slot2.storyId
	slot4_1 = slot2.callback

	assert(type(slot3_1) == "string")

	if not pg.ConnectionMgr.GetInstance():getConnection() or not pg.ConnectionMgr.GetInstance():isConnected() then
		return
	end

	if not getProxy(PlayerProxy) then
		return
	end

	slot5_1 = pg.NewStoryMgr.GetInstance()
	slot6_1 = {}

	slot7_1 = function(slot0_2, slot1_2)
		local slot2
		slot2 = pg.ConnectionMgr.GetInstance()

		slot2:Send(11017, {
			story_id = slot0_2
		}, 11018, function (slot0)
			slot5_1:SetPlayedFlag(slot0_2)
			table.insertto(slot6_1, PlayerConst.addTranDrop(slot0.drop_list))

			if slot1_2 then
				slot1_2()
			end
		end)
	end

	slot8_1 = function(slot0, slot1)
		local slot4, slot2_2, slot3_2
		slot2_2, slot3_2 = slot5_1:StoryName2StoryId(slot0)
		slot4 = {}

		if slot2_2 and slot2_2 > 0 and not slot5_1:GetPlayedFlag(slot2_2) then
			table.insert(slot4, function (slot0)
				slot7_1(slot2_2, slot0)
			end)
		end

		if slot3_2 and slot3_2 > 0 and not slot5_1:GetPlayedFlag(slot3_2) then
			table.insert(slot4, function (slot0)
				slot7_1(slot3_2, slot0)
			end)
		end

		parallelAsync(slot4, slot1)
	end

	slot9 = slot5_1:StoryLinkNames(slot3_1)
	slot9 = slot9 or {}

	table.insert(slot9, slot3_1)

	slot10 = {}

	for slot14, slot15_1 in ipairs(slot9) do
		table.insert(slot10, function (slot0)
			slot8_1(slot15_1, slot0)
		end)
	end

	seriesAsync(slot10, function ()
		existCall(slot4_1)
		slot0_1:sendNotification(GAME.STORY_UPDATE_DONE, {
			storyName = slot3_1,
			awards = slot6_1
		})
	end)
end

return slot0
