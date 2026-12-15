local slot0_0
slot0_0 = class("IslandCoupleNpcWordTask", import("..IslandBaseUnit"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot2)

	slot0.id = slot1
	slot0.view = slot2
	slot0.delayTime = pg.island_set.couple_word_cd.key_value_int
	slot0.currPlayStory = nil
	slot0.members = {}
end

slot0_0.IsCurrentTask = function(slot0, slot1)
	return slot0.id == slot1 or table.contains(slot0.members, slot1)
end

slot0_0.Execute = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5
	slot0_1.stopping = false
	slot3 = slot0_1:GetView():GetUnitListByKey(IslandConst.UNIT_LIST_FOLLOW)
	slot0_1.callback = slot2
	slot4 = slot0_1:CollectWords(slot1, slot3)

	shuffle(slot4)

	slot5 = {}

	for slot9, slot10_1 in ipairs(slot4) do
		table.insert(slot5, function (slot0)
			slot0_1:PlayStory(slot10_1, slot0)
		end)
	end

	seriesAsyncExtend(slot5, function ()
		slot0_1:Stop(true)

		if slot0_1.callback then
			onNextTick(slot0_1.callback)
		end
	end)

	slot0_1.funcs = slot5
end

slot0_0.CollectWords = function(slot0, slot1, slot2)
	local slot3, slot9
	slot3 = {}

	for slot7, slot8 in ipairs(pg.island_couple_word.all) do
		slot9 = pg.island_couple_word[slot8]

		if slot9.type == 1 and slot0:CheckShipCouple(slot9.param, slot1) and slot0:IsHappen(slot9.weight) and slot0:CoupleShipInTeam(slot9.param, slot2) then
			table.insert(slot3, slot9.story)
		elseif slot9.type == 2 and table.contains(slot9.param, slot1) and slot0:IsHappen(slot9.weight) then
			table.insert(slot3, slot9.story)
		end
	end

	return slot3
end

slot0_0.CheckShipCouple = function(slot0, slot1, slot2)
	local slot3, slot4_1
	slot3 = slot0:GetView()
	slot3 = slot3:GetUnitModuleWithType(IslandConst.UNIT_LIST_FOLLOW, slot2)
	slot4_1 = slot3:GetDataVO()
	slot4_1 = slot4_1:GetShipId()

	return _.any(slot1, function (slot0)
		return slot0 == slot4_1
	end)
end

slot0_0.IsHappen = function(slot0, slot1)
	return math.random(0, 10000) <= slot1
end

slot0_0.CoupleShipInTeam = function(slot0, slot1, slot2_1)
	return _.all(slot1, function (slot0_2)
		return _.any(slot2_1, function (slot0)
			return slot0:GetDataVO():IsSameShip(slot0_2)
		end)
	end)
end

slot0_0.PlayStory = function(slot0_1, slot1, slot2_1)
	local slot4, slot6
	if slot0_1.stopping then
		slot2_1()

		return
	end

	slot4 = slot0_1:WarpStory(slot1, require("Mod.Island.CoupleWord." .. slot1))
	slot6 = IslandStory.New(slot4, slot0_1:GetView():GetAllUnits(), IslandStory.MODE_BUBBLE)

	if not slot0_1:IsVaildStory(slot6) then
		slot2_1()

		return
	end

	slot0_1:FullMembers(slot6)
	slot0_1:NotifiyCore(ISLAND_EVT.RAW_PLAY_BUBBLE, {
		info = slot4,
		callback = function ()
			slot0_1.members = {}

			slot0_1:AddDelayTimer(slot2_1)
		end
	})

	slot0_1.currPlayStory = slot4
end

slot0_0.FullMembers = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1.steps) do
		table.insert(slot0.members, slot6:GetUnitData().id)
	end
end

slot0_0.IsVaildStory = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1.steps) do
		slot7 = slot6:GetUnitData()

		if not slot0:GetView():GetUnitModuleWithType(slot7.type, slot7.id) then
			return false
		end
	end

	return true
end

slot0_0.WarpStory = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = {}
	slot4 = {}
	slot5 = {}

	for slot9, slot10 in ipairs(slot2) do
		slot5[slot10.characterId] = true

		table.insert(slot4, slot10)
	end

	for slot9, slot10 in pairs(slot5) do
		table.insert(slot3, {
			slot9,
			slot9,
			IslandConst.UNIT_LIST_FOLLOW
		})
	end

	return {
		mode = 9,
		id = slot1,
		map = slot3,
		scripts = slot4
	}
end

slot0_0.AddDelayTimer = function(slot0, slot1)
	slot0:RemoveTimer()

	slot0.timer = Timer.New(slot1, slot0.delayTime, 1)

	slot0.timer:Start()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Stop = function(slot0, slot1)
	if not slot1 then
		slot0.callback = nil

		slot0:StopBubbule()
	end

	slot0.stopping = true
	slot0.funcs = {}

	slot0:RemoveTimer()

	slot0.currPlayStory = nil
	slot0.members = nil
end

slot0_0.StopBubbule = function(slot0)
	if not slot0.currPlayStory then
		return
	end

	slot0:NotifiyCore(ISLAND_EVT.RAW_STOP_BUBBLE, {
		info = Clone(slot0.currPlayStory)
	})
end

return slot0_0
