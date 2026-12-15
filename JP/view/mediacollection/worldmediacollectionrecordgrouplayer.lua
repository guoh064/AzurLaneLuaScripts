local slot0_0, slot1_0
slot0_0 = class("WorldMediaCollectionRecordGroupLayer", import(".WorldMediaCollectionTemplateLayer"))

slot0_0.getUIName = function(slot0)
	return "WorldMediaCollectionRecordGroupUI"
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.scroll = slot1:Find("ScrollRect")
	slot1 = slot0_1.scroll
	slot0_1.scrollComp = slot1:GetComponent("LScrollRect")
	slot2 = slot0_1.scroll

	setActive(slot2:Find("Item"), false)

	slot1 = slot0_1.scroll
	slot0_1.content = slot1:Find("Viewport/Content")
	slot1 = slot0_1.scroll
	slot0_1.progressText = slot1:Find("ProgressText")
	slot1 = slot0_1._tf
	slot0_1.recordTogGroup = slot1:Find("Toggles")
	slot2 = slot0_1.recordTogGroup
	slot2 = slot0_1.recordTogGroup
	slot2 = slot0_1.recordTogGroup
	slot2 = slot0_1.recordTogGroup
	slot0_1.recordToggles = {
		slot2:Find("0"),
		slot2:Find("1"),
		slot2:Find("2"),
		slot2:Find("3")
	}
	slot0_1.recordFilterIndex = {
		false,
		false,
		false
	}

	_.each(pg.world_collection_record_group.all, function (slot0)
		slot0_1.recordFilterIndex[pg.world_collection_record_group[slot0].type] = true
	end)

	slot1 = #slot0_1.recordFilterIndex
	slot2 = nil

	for slot6 = 1, #slot0_1.recordFilterIndex do
		local slot7_1
		setActive(slot0_1.recordToggles[1 + slot6], slot0_1.recordFilterIndex[slot6])

		slot7_1 = slot0_1.recordFilterIndex[slot6]

		if not slot7_1 then
			slot1 = slot1 - 1
		else
			slot2 = slot2 or slot6 + 1
		end
	end

	setActive(slot0_1.recordToggles[1], slot1 > 1)

	slot3 = slot0_1.contextData.toggle
	slot3 = slot3 or (slot1 <= 1 and slot2 or 1)
	slot0_1.contextData.toggle = nil

	triggerToggle(slot0_1.recordToggles[slot3], true)
	slot0_1:SwitchRecordFilter(slot3)

	for slot7_1, slot8 in ipairs(slot0_1.recordToggles) do
		onToggle(slot0_1, slot8, function (slot0)
			if not slot0 then
				return
			end

			slot0_1:SwitchRecordFilter(slot7_1)
			slot0_1:RecordFilter()
		end, SFX_UI_TAG)
	end

	slot0_1.scrollComp.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateGroup(slot0 + 1, slot1)
	end

	slot0_1.recordGroups = {}

	slot0_1:OverlayPanel(slot0_1.recordTogGroup, {
		overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
	})

	slot0_1.loader = AutoLoader.New()

	setText(slot0_1.scroll:Find("ProgressDesc"), i18n("world_collection_3"))
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	setActive(slot0.recordTogGroup, true)
end

slot0_0.Hide = function(slot0)
	LeanTween.cancel(go(slot0.content))
	slot0.scrollComp:SetDraggingStatus(false)
	slot0.scrollComp:StopMovement()

	slot0.scrolling = false

	slot0_0.super.Hide(slot0)
	setActive(slot0.recordTogGroup, false)
	slot0_0.super.Hide(slot0)
end

slot1_0 = {
	"img_zhuxian",
	"img_zhixian",
	"img_shoujijilu"
}

slot0_0.OnUpdateGroup = function(slot0_1, slot1, slot2)
	local slot4, slot6, slot7, slot8, slot9, slot12, slot13, slot14, slot15, slot16, slot3_1
	if slot0_1.exited then
		return
	end

	slot3_1 = slot0_1.recordGroups[slot1]

	assert(slot3_1, "Not Initialize FileGroup Index " .. slot1)

	slot4 = tf(slot2)

	setText(slot4:Find("FileIndex"), slot3_1.id)

	slot6 = GetPerceptualSize(slot3_1.name_abbreviate)
	slot7 = nil
	slot8 = slot4:Find("NameRect/FileName1"):GetComponent(typeof(Text))
	slot8.fontSize = slot6 <= 4 and 32 or slot6 <= 6 and 28 or 24
	slot8.text = slot3_1.name_abbreviate

	slot0_1.loader:GetSprite("ui/WorldMediaCollectionRecordUI_atlas", slot1_0[slot3_1.type], slot4:Find("BG"))

	slot9 = nowWorld():GetCollectionProxy()

	setText(slot4:Find("FileProgress"), _.reduce(slot3_1.child, 0, function (slot0, slot1)
		local slot2
		slot2 = WorldCollectionProxy.GetCollectionTemplate(slot1)

		if slot2 and WorldMediaCollectionRecordDetailLayer.CheckRecordIsUnlock(slot2) then
			slot0 = slot0 + 1
		end

		return slot0
	end) .. "/" .. #slot3_1.child)

	slot12 = slot0_1.scroll.rect.width
	slot13 = slot0_1.scroll:Find("Item").rect.width
	slot14 = slot0_1.content:GetComponent(typeof(HorizontalLayoutGroup))
	slot15 = slot14.padding.left
	slot16 = slot14.spacing

	onButton(slot0_1, slot4, function ()
		slot0_1.viewParent:ShowRecordGroup(slot3_1.id)
	end, SFX_PANEL)
end

slot0_0.SwitchRecordFilter = function(slot0, slot1)
	if slot1 == 1 then
		slot0.recordFilterIndex = {
			true,
			true,
			true
		}
	else
		for slot5 in ipairs(slot0.recordFilterIndex) do
			slot0.recordFilterIndex[slot5] = slot1 - 1 == slot5
		end
	end
end

slot0_0.RecordFilter = function(slot0_1)
	local slot1_1, slot2_1
	table.clear(slot0_1.recordGroups)

	slot1_1 = 0
	slot2_1 = 0

	_.each(pg.world_collection_record_group.all, function (slot0)
		local slot1
		slot1 = pg.world_collection_record_group[slot0]
		slot1_1 = slot1_1 + #slot1.child
		slot2_1 = slot2_1 + _.reduce(slot1.child, 0, function (slot0, slot1)
			local slot2
			slot2 = WorldCollectionProxy.GetCollectionTemplate(slot1)

			if slot2 and WorldMediaCollectionRecordDetailLayer.CheckRecordIsUnlock(slot2) then
				slot0 = slot0 + 1
			end

			return slot0
		end)

		if slot0_1.recordFilterIndex[slot1.type] then
			table.insert(slot0_1.recordGroups, slot1)
		end
	end)
	setText(slot0_1.progressText, slot2_1 .. "/" .. slot1_1)
	table.sort(slot0_1.recordGroups, function (slot0, slot1)
		return slot0.id < slot1.id
	end)
	slot0_1.scrollComp:SetTotalCount(#slot0_1.recordGroups)
end

return slot0_0
