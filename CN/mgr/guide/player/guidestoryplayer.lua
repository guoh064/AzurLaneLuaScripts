slot0 = class("GuideStoryPlayer", import(".GuidePlayer"))

slot0.OnExecution = function(slot0_1, slot1, slot2)
	local slot3, slot4
	slot3 = slot1:GetStories()
	slot4 = {}

	setActive(slot0_1._tf, false)

	for slot8, slot9_1 in ipairs(slot3) do
		table.insert(slot4, function (slot0)
			pg.NewStoryMgr.GetInstance():Play(slot9_1, slot0, true)
		end)
	end

	table.insert(slot4, function (slot0)
		setActive(slot0_1._tf, true)
		pg.m02:sendNotification(GAME.START_GUIDE)
		slot0()
	end)
	seriesAsync(slot4, slot2)
end

return slot0
