local slot0_0
slot0_0 = class("WorldMediaCollectionRecordDetailLayer", import(".WorldMediaCollectionSubLayer"))
slot0_0.TypeStory = 1
slot0_0.TypeBattle = 2

slot0_0.getUIName = function(slot0)
	return "WorldMediaCollectionMemoryDetailUI"
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	assert(slot0_1.viewParent, "Need assign ViewParent for " .. slot0_1.__cname)
	setActive(slot0_1._tf:Find("ItemRect/TitleRecord"), true)
	setActive(slot0_1._tf:Find("ItemRect/TitleMemory"), false)

	slot0_1.recordItemList = slot0_1._tf:Find("ItemRect"):GetComponent("LScrollRect")

	slot0_1.recordItemList.onInitItem = function(slot0)
		slot0_1:OnInitRecordItem(slot0)
	end

	slot0_1.recordItemList.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateRecordItem(slot0 + 1, slot1)
	end

	slot0_1.recordItems = {}

	setActive(tf(slot0_1.recordItemList):Find("Item"), false)

	slot0_1.loader = AutoLoader.New()

	setText(slot0_1._tf:Find("ItemRect/ProgressDesc"), i18n("world_collection_2"))
end

slot0_0.OnInitRecordItem = function(slot0_1, slot1_1)
	if slot0_1.exited then
		return
	end

	onButton(slot0_1, slot1_1, function ()
		local slot0, slot1
		slot0 = slot0_1.recordItems[slot1_1]
		slot1 = nowWorld():GetCollectionProxy()

		if slot0 and slot0_1.CheckRecordIsUnlock(slot0) then
			slot0_1:PlayMemory(slot0)
		end
	end, SOUND_BACK)
end

slot0_0.OnUpdateRecordItem = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	if slot0_1.exited then
		return
	end

	slot3_1 = slot0_1.records
	slot3_1 = slot3_1 and slot0_1.records[slot1]

	assert("Not Initialize RecordGroups ID: " .. (slot0_1.contextData.recordGroup or "NIL"))

	slot0_1.recordItems[slot2] = slot3_1
	slot4 = tf(slot2)

	if slot0_1.CheckRecordIsUnlock(slot3_1) then
		setActive(slot4:Find("normal"), true)
		setActive(slot4:Find("lock"), false)

		slot4:Find("normal/title"):GetComponent(typeof(Text)).text = slot3_1.name

		slot0_1.loader:GetSpriteQuiet("memoryicon/" .. slot3_1.icon, "", slot4:Find("normal"))
		setText(slot4:Find("normal/id"), string.format("#%u", slot3_1.group_ID))
	else
		setActive(slot4:Find("normal"), false)
		setActive(slot4:Find("lock"), true)
		setText(slot4:Find("lock/condition"), slot3_1.condition)
	end

	onButton(slot0_1, slot4, function ()
		if not slot0_1.CheckRecordIsUnlock(slot3_1) then
			return
		end

		slot0_1:PlayMemory(slot3_1)
	end, SFX_PANEL)
end

slot0_0.SetStoryMask = function(slot0, slot1)
	slot0.memoryMask = slot1
end

slot0_0.PlayMemory = function(slot0_1, slot1)
	local slot2, slot3
	if slot1.type == slot0_0.TypeBattle then
		slot2 = pg.NewStoryMgr.GetInstance():StoryName2StoryId(slot1.story)

		slot0_1:emit(WorldMediaCollectionMediator.BEGIN_STAGE, {
			memory = true,
			system = SYSTEM_PERFORM,
			stageId = slot2
		})
	else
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
	end
end

slot0_0.ShowRecordGroup = function(slot0_1, slot1)
	local slot2
	slot0_1.contextData.recordGroup = slot1
	slot2 = WorldCollectionProxy.GetCollectionRecordGroupTemplate(slot1)

	assert("Missing Record Group Config ID: " .. (slot1 or "NIL"))

	slot0_1.records = _.map(slot2.child, function (slot0)
		return WorldCollectionProxy.GetCollectionTemplate(slot0)
	end)

	slot0_1.recordItemList:SetTotalCount(#slot0_1.records, 0)
	setText(slot0_1._tf:Find("ItemRect/ProgressText"), _.reduce(slot0_1.records, 0, function (slot0, slot1)
		if slot0_1.CheckRecordIsUnlock(slot1) then
			slot0 = slot0 + 1
		end

		return slot0
	end) .. "/" .. #slot0_1.records)
end

slot0_0.CheckRecordIsUnlock = function(slot0)
	return nowWorld():GetCollectionProxy():IsUnlock(slot0.id) or pg.NewStoryMgr.GetInstance():IsPlayed(slot0.story, true)
end

slot0_0.CleanList = function(slot0)
	slot0.records = nil

	slot0.recordItemList:SetTotalCount(0)
end

return slot0_0
