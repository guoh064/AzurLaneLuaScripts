local slot0_0
slot0_0 = class("WorldMediaCollectionFileGroupLayer", import(".WorldMediaCollectionSubLayer"))

slot0_0.getUIName = function(slot0)
	return "WorldMediaCollectionFileGroupUI"
end

slot0_0.OnInit = function(slot0_1)
	slot0_1.scroll = slot0_1._tf:Find("ScrollRect")
	slot0_1.scrollComp = slot0_1.scroll:GetComponent("LScrollRect")

	setActive(slot0_1.scroll:Find("Item"), false)

	slot0_1.content = slot0_1.scroll:Find("Viewport/Content")
	slot0_1.progressText = slot0_1.scroll:Find("ProgressText")
	slot0_1.emptyTip = slot0_1._tf:Find("EmptyTip")
	slot0_1.fileGroups = {}

	slot0_1.scrollComp.onUpdateItem = function(slot0, ...)
		slot0_1:OnUpdateFileGroup(slot0 + 1, ...)
	end

	slot0_1.scrolling = false
	slot0_1.blurFlag = nil

	setText(slot0_1.scroll:Find("ProgressDesc"), i18n("world_collection_3"))

	slot0_1.loader = AutoLoader.New()
end

slot0_0.UpdateGroupList = function(slot0_1)
	local slot4, slot1_1, slot2_1, slot3_1
	slot1_1 = nowWorld():GetCollectionProxy()

	table.clear(slot0_1.fileGroups)

	slot2_1 = 0
	slot3_1 = 0

	_.each(pg.world_collection_file_group.all, function (slot0)
		local slot1, slot2
		slot1 = pg.world_collection_file_group[slot0]
		slot2 = _.reduce(slot1.child, 0, function (slot0, slot1)
			if slot1_1:IsUnlock(slot1) then
				slot0 = slot0 + 1
			end

			return slot0
		end)

		if slot2 > 0 then
			table.insert(slot0_1.fileGroups, slot1)
		end

		slot2_1 = slot2_1 + #slot1.child
		slot3_1 = slot3_1 + slot2
	end)

	slot4 = #slot0_1.fileGroups == 0

	setActive(slot0_1.emptyTip, slot4)

	if slot4 then
		slot0_1:BlurTip()
	else
		slot0_1:UnBlurTip()
	end

	setActive(slot0_1.scroll, not slot4)
	slot0_1.scrollComp:SetTotalCount(#slot0_1.fileGroups)
	setText(slot0_1.progressText, slot3_1 .. "/" .. slot2_1)
end

slot0_0.BlurTip = function(slot0)
	slot0:OverlayPanel(slot0.emptyTip, {
		groupDelta = -1,
		pbList = {
			slot0.emptyTip:Find("EmptyTip")
		}
	})
	slot0.emptyTip:SetSiblingIndex(0)

	slot0.blurFlag = true
end

slot0_0.UnBlurTip = function(slot0)
	if slot0.blurFlag then
		slot0:UnOverlayPanel(slot0.emptyTip, slot0._tf)
	end

	slot0.blurFlag = nil
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)

	if slot0.blurFlag then
		slot0:BlurTip()
	end
end

slot0_0.Hide = function(slot0)
	LeanTween.cancel(go(slot0.content))
	slot0.scrollComp:SetDraggingStatus(false)
	slot0.scrollComp:StopMovement()

	slot0.scrolling = false

	slot0:UnBlurTip()
	slot0_0.super.Hide(slot0)
end

slot0_0.OnUpdateFileGroup = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot3_1
	if slot0_1.exited then
		return
	end

	slot3_1 = slot0_1.fileGroups[slot1]

	assert(slot3_1, "Not Initialize FileGroup Index " .. slot1)

	slot4 = tf(slot2)

	setText(slot4:Find("FileIndex"), slot3_1.id_2)
	slot0_1.loader:GetSprite("ui/WorldMediaCollectionFileUI_atlas", slot3_1.type, slot4:Find("BG"))

	slot11 = "FileTitle"

	slot0_1.loader:GetSprite("CollectionFileTitle/" .. slot3_1.name_abbreviate, "", slot4:Find(slot11), true)

	slot5 = nowWorld():GetCollectionProxy()
	slot6 = 0
	slot7 = #slot3_1.child

	for slot11, slot12 in ipairs(slot3_1.child) do
		if slot5:IsUnlock(slot12) then
			slot6 = slot6 + 1
		end
	end

	setText(slot4:Find("FileProgress"), slot6 .. "/" .. slot7)

	slot8 = slot0_1.scroll.rect.width
	slot9 = slot0_1.scroll
	slot9 = slot9:Find("Item").rect.width
	slot10 = slot0_1.content
	slot10 = slot10:GetComponent(typeof(HorizontalLayoutGroup))
	slot11 = slot10.padding.left
	slot12 = slot10.spacing

	onButton(slot0_1, slot4, function ()
		slot0_1.viewParent:OpenDetailLayer(slot3_1.id, true)
	end, SFX_PANEL)
end

return slot0_0
