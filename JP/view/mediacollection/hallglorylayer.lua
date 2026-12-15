local slot0_0
slot0_0 = class("HallGloryLayer", import(".WorldMediaCollectionSubLayer"))
slot0_0.type = 4

slot0_0.getUIName = function(slot0)
	return "HallGloryUI"
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)

	slot0_1.AD = slot0_1._tf:Find("AD")
	slot0_1.progress = slot0_1.AD:Find("progress")
	slot0_1.memoryGroupList = slot0_1.AD:Find("ItemRect/Content"):GetComponent("LScrollRect")

	slot0_1.memoryGroupList.onInitItem = function(slot0)
		slot0_1:onInitMemoryGroup(slot0)
	end

	slot0_1.memoryGroupList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateMemoryGroup(slot0 + 1, slot1)
	end

	slot0_1.memoryGroups = _.map(pg.memory_group.all, function (slot0)
		return pg.memory_group[slot0]
	end)
	slot0_1.memories = {}

	slot0_1:MemoryFilter()

	slot0_1.memoryItems = {}
	slot0_1.loader = AutoLoader.New()

	setText(slot0_1.AD:Find("progress/Text"), i18n("memory_filter_option_2"))
end

slot0_0.MemoryFilter = function(slot0)
	local slot2, slot6
	table.clear(slot0.memoryGroups)

	for slot4, slot5 in ipairs(pg.memory_group.all) do
		slot6 = pg.memory_group[slot5]

		if slot6.type == slot0.type then
			table.insert(slot0.memoryGroups, slot6)
		end
	end

	slot0.memories = _.map(slot0.memoryGroups[1].memories, function (slot0)
		return pg.memory_template[slot0]
	end)
	slot0.memoryGroupList.enabled = true

	slot0.memoryGroupList:SetTotalCount(#slot0.memories / 3, 0)

	slot2 = _.reduce(slot0.memories, 0, function (slot0, slot1)
		if slot1.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot1.unlock_pre, true) then
			slot0 = slot0 + 1
		end

		return slot0
	end)
	slot0.contextData.memoryGroup = slot0.memoryGroups[1].id

	setText(slot0.AD:Find("progress/num"), slot2 .. "/" .. #slot0.memories)
end

slot0_0.onInitMemoryGroup = function(slot0_1, slot1)
	if slot0_1.exited then
		return
	end

	for slot5 = 1, 3 do
		local slot6_1
		slot6_1 = tf(slot1)
		slot6_1 = slot6_1:Find("item_" .. slot5)

		onButton(slot0_1, slot6_1:Find("BG/play"), function ()
			local slot0
			slot0 = slot0_1.memoryItems[slot6_1]

			if slot0 and (slot0.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot0.unlock_pre, true)) then
				slot0_1:PlayMemory(slot0)
			end
		end, SOUND_BACK)
	end
end

slot0_0.onUpdateMemoryGroup = function(slot0, slot1, slot2)
	local slot7, slot8, slot11, slot12, slot14, slot15, slot16
	for slot6 = 1, 3 do
		slot7 = slot0.memories[(slot1 - 1) * 3 + slot6]
		slot8 = tf(slot2):Find("item_" .. slot6)
		slot0.memoryItems[slot8] = slot7
		slot10 = slot7.title
		slot11 = slot7.title
		slot12 = slot7.condition
		slot13 = slot7.icon
		slot14 = slot7.year
		slot15 = slot7.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot7.unlock_pre, true)
		slot16 = ShipGroup.getDefaultShipConfig(slot7.ship_group)

		setActive(slot8:Find("BG/lock"), not slot15)
		setActive(slot8:Find("BG/headline"), slot15)
		setActive(slot8:Find("BG/play"), slot15)

		if slot15 then
			setText(slot8:Find("name_bg/name"), slot16.name)
			setText(slot8:Find("BG/lock/Text"), slot12)
			setText(slot8:Find("wire/yer"), slot14)
			setText(slot8:Find("BG/headline/Text"), slot11)
		else
			setText(slot8:Find("name_bg/name"), slot16.name)
			setText(slot8:Find("BG/headline/Text"), slot11)
			setText(slot8:Find("wire/yer"), slot14)
		end

		setText(slot8:Find("BG/lock/Text"), slot12)
		LoadImageSpriteAsync("MemoryIcon/" .. slot13, slot8:Find("BG/bg/bg/icon"), true)
	end
end

slot0_0.SetStoryMask = function(slot0, slot1)
	slot0.memoryMask = slot1
end

slot0_0.PlayMemory = function(slot0_1, slot1)
	local slot2, slot3
	if slot1.type == 1 then
		slot2 = findTF(slot0_1.memoryMask, "pic")

		if string.len(slot1.mask) > 0 then
			setActive(slot2, true)

			slot2:GetComponent(typeof(Image)).sprite = LoadSprite(slot1.mask)
		else
			setActive(slot2, false)
		end

		setActive(slot0_1.memoryMask, true)

		slot3 = pg.NewStoryMgr.GetInstance()

		slot3:Play(slot1.story, function ()
			setActive(slot0_1.memoryMask, false)
		end, true)
	elseif slot1.type == 2 then
		slot2 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot1.story)

		assert(slot2 and slot2 ~= 0, "Missing Story Stage ID: " .. (slot1.story or "NIL"))
		slot0_1:emit(WorldMediaCollectionMediator.BEGIN_STAGE, {
			memory = true,
			system = SYSTEM_PERFORM,
			stageId = slot2
		})
	end
end

return slot0_0
