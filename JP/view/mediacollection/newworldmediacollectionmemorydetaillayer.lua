local slot0_0
slot0_0 = class("NewWorldMediaCollectionMemoryDetailLayer", import(".WorldMediaCollectionSubLayer"))

slot0_0.getUIName = function(slot0)
	return "NewWorldMediaCollectionMemoryDetailUI"
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	assert(slot0.viewParent, "Need assign ViewParent for " .. slot0.__cname)

	slot0.memoryItemList = slot0._tf:Find("AD/task/ItemRect"):GetComponent("LScrollRect")
	slot0.memoryItems = {}
	slot0.loader = AutoLoader.New()

	setText(slot0._tf:Find("AD/task/ProgressDesc"), i18n("activity_permanent_progress"))
end

slot0_0.onInitMemoryItem = function(slot0, slot1)
	if slot0.exited then
		return
	end
end

slot0_0.onUpdateMemoryItem = function(slot0_1, slot1, slot2, slot3, slot4_1, slot5, slot6)
	local slot8, slot9, slot10, slot13, slot7_1
	if slot0_1.exited then
		return
	end

	slot7_1 = slot0_1.memories
	slot7_1 = slot7_1 and slot0_1.memories[slot1]
	slot0_1.memoryItems[slot2] = slot7_1
	slot8 = tf(slot2)
	slot9 = slot7_1.task
	slot10 = getProxy(TaskProxy)

	setText(slot8:Find("lock_bg/lockname"), slot7_1.condition)
	setText(slot8:Find("on/taskname"), slot7_1.title)
	setText(slot8:Find("on/num"), string.format("%02d", slot1))
	setText(slot8:Find("deblocking/Text"), i18n("memory_unlock"))
	setText(slot8:Find("lock_bg/go/name"), i18n("memory_goto"))

	if slot1 == 1 and not slot3 and slot5 < slot1 and slot0_1.groupInfo.id ~= 501 then
		setActive(slot8:Find("deblocking"), true)
		setActive(slot8:Find("lock_bg"), true)
		setActive(slot8:Find("lock_bg/lock"), false)
		setActive(slot8:Find("on"), false)
	else
		setActive(slot8:Find("deblocking"), false)
		setActive(slot8:Find("lock_bg"), slot5 < slot1)
		setActive(slot8:Find("lock_bg/go"), not slot3 and slot1 == slot5 + 1)

		slot13 = slot8

		setActive(slot8.Find(slot13, "lock_bg/lock"), slot3 or slot1 > slot5 + 1)
		setActive(slot8:Find("on"), slot1 <= slot5)
	end

	onButton(slot0_1, slot8:Find("lock_bg/go"), function ()
		slot0_1:emit(WorldMediaCollectionMediator.GO_TASK)
	end, SOUND_BACK)
	onButton(slot0_1, slot8:Find("deblocking"), function ()
		local slot0
		if slot0_1.isFoldState then
			return
		end

		slot0 = slot0_1

		slot0:emit(WorldMediaCollectionMediator.TRIGGER_PERSONAL_TASK, slot4_1, function ()
			slot0_1:ShowSubMemories(slot0_1.groupInfo, slot0_1.memoryID)
		end)
	end, SOUND_BACK)
	onButton(slot0_1, slot8:Find("on/play"), function ()
		if slot7_1 and (slot7_1.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot7_1.unlock_pre, true)) then
			slot0_1:PlayMemory(slot7_1)
		end
	end, SOUND_BACK)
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

		slot3:ReViewPlay(slot1.story, function ()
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

slot0_0.ShowSubMemories = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot10, slot13, slot14, slot4_1, slot6_1, slot9_1, slot11_1, slot12_1
	slot0_1.groupInfo = slot1
	slot0_1.memoryID = slot2
	slot0_1.contextData.memoryGroup = slot1.id
	slot0_1.memories = _.map(slot1.memories, function (slot0)
		return pg.memory_template[slot0]
	end)
	slot3 = getProxy(CollectionProxy)
	slot4_1 = slot1.ship_group
	slot6_1 = slot4_1
	slot5 = ShipGroup.getDefaultShipConfig(slot6_1)
	slot6_1 = slot3 and slot3.shipGroups[slot4_1] == nil

	setText(slot0_1._tf:Find("AD/icon_bg/painting/name_bg/name"), slot5.name)
	SetActive(slot0_1._tf:Find("AD/icon_bg/painting/name_bg/off"), slot6_1)
	setPaintingPrefabAsync(slot0_1._tf:Find("AD/icon_bg/painting"), pg.ship_skin_template[slot5.skin_id].painting, "duihua", function (slot0)
		slot0_1.rtPaint = slot0
	end)

	slot9_1 = 0
	slot0_1.memoryIds = _.map(slot1.memories, function (slot0)
		local slot1, slot2, slot3
		slot1 = pg.memory_template[slot0].number
		slot2 = slot1 and slot1 > 0

		if not slot2 then
			slot3 = slot9_1 + 1
			slot9_1 = slot3
		end

		return slot2 and slot1 or slot9_1
	end)
	slot10 = 0

	if slot2 then
		slot11_1 = 0

		for slot15 = 1, #slot0_1.memories do
			if slot0_1.memories[slot15].id == slot2 then
				slot11_1 = slot15

				break
			end
		end

		if slot11_1 > 0 then
			slot13 = slot0_1.memoryItemsGrid.cellSize.y + slot0_1.memoryItemsGrid.spacing.y
			slot14 = slot0_1.memoryItemsGrid.constraintCount
			slot10 = Mathf.Clamp01((slot13 * math.floor((slot11_1 - 1) / slot14) + slot0_1.memoryItemList.paddingFront) / (slot13 * math.ceil(#slot0_1.memories / slot14) - slot0_1.memoryItemViewport.rect.height))
		end
	end

	slot11_1 = #slot0_1.memories
	slot12_1 = _.reduce(slot0_1.memories, 0, function (slot0, slot1)
		if slot1.is_open == 1 or pg.NewStoryMgr.GetInstance():IsPlayed(slot1.story, true) then
			slot0 = slot0 + 1
		end

		return slot0
	end)

	setText(slot0_1._tf:Find("AD/task/ProgressText"), slot12_1 .. "/" .. slot11_1)
	setText(slot0_1._tf:Find("AD/task/headline_bg/headline_name"), slot1.title)

	slot0_1.memoryItemList.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateMemoryItem(slot0 + 1, slot1, slot6_1, slot4_1, slot12_1, slot11_1)
	end

	slot0_1.memoryItemList:SetTotalCount(#slot0_1.memories, slot10)
end

slot0_0.CleanList = function(slot0)
	slot0.memories = nil

	slot0.memoryItemList:SetTotalCount(0)
end

slot0_0.UpdateView = function(slot0)
end

return slot0_0
