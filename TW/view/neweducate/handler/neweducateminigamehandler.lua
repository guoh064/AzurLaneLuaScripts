slot0 = class("NewEducateMinigameHandler")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0.games = {}
	slot0.view = slot2
end

slot0.Play = function(slot0_1, slot1, slot2_1)
	local slot3, slot4
	setActive(slot0_1._go, true)

	slot0_1.config = pg.child2_minigame[slot1]
	slot3 = slot0_1.config.view_name

	if not slot0_1.games[slot3] then
		slot0_1.games[slot3] = _G[slot3].New(slot0_1._tf)

		slot0_1.games[slot3]:RegisterView(slot0_1.view)
	end

	slot4 = slot0_1.games[slot3]

	slot4:ExecuteAction("Show", slot1, function (slot0)
		slot2_1(slot0_1:GetNextId(slot0))
	end)
end

slot0.GetNextId = function(slot0, slot1)
	local slot2
	if type(slot1) ~= "number" then
		slot1 = 0
	end

	slot2 = slot0.config.result_data

	for slot6, slot7 in ipairs(slot2) do
		if slot7[1][1] <= slot1 and slot7[1][2] <= slot1 then
			return slot7[2][1]
		end
	end

	return slot2[#slot2][2][1]
end

slot0.Reset = function(slot0)
	setActive(slot0._go, false)
end

slot0.Destroy = function(slot0)
	for slot4, slot5 in pairs(slot0.games) do
		slot5:Destroy()
	end
end

return slot0
