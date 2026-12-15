local slot0_0
slot0_0 = class("IslandSelectableOpView", import("Mod.Island.Core.View.IslandASynLoadAndCacheSubView"))

slot0_0.GetUIName = function(slot0)
	return "IslandSelectableOpUI"
end

slot0_0.SetUIParent = function(slot0, slot1)
	return slot0:GetView().topContainer
end

slot0_0.FirstFlush = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.frameTr = slot1:Find("list")
	slot1 = slot0_1._tf
	slot0_1.cotainer = slot1:Find("list/content")
	slot1 = slot0_1._tf
	slot0_1.tpl = slot1:Find("list/content/item")
	slot1 = slot0_1.cotainer
	slot0_1.gridLayoutGroup = slot1:GetComponent(typeof(GridLayoutGroup))
	slot0_1.uiItemList = UIItemList.New(slot0_1.cotainer, slot0_1.tpl)
	slot2 = slot0_1._tf
	slot0_1.descPanle = IslandSelectableDescPanel.New(slot2:Find("desc"), slot0_1:IsShowItemCount())

	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.descPanle:IsShowing() then
			slot0_1.descPanle:Hide()

			return
		end

		slot0_1:Dispose()
	end, SFX_PANEL)
end

slot0_0.Filter = function(slot0, slot1)
	local slot2
	slot2 = {}

	for slot6, slot7 in ipairs(slot1) do
		assert(isa(slot7, IslandItem), "v is not a IslandItem")

		if slot7:GetCount() > 0 then
			table.insert(slot2, slot7)
		end
	end

	slot0:Sort(slot2)

	return slot2
end

slot0_0.Sort = function(slot0, slot1)
	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3
		slot2 = slot0:GetRarity()
		slot3 = slot1:GetRarity()

		if slot2 == slot3 then
			return slot1.id < slot0.id
		else
			return slot3 < slot2
		end
	end)
end

slot0_0.Flush = function(slot0_1)
	slot0_1.selectedId = slot0_1:GetSelectedId()
	slot0_1.displays = slot0_1:Filter(slot0_1:GetDisplayData())

	seriesAsync({
		function (slot0)
			slot0_1:PreloadList(slot0)
		end
	}, function ()
		slot0_1:UpdateLayout()
		slot0_1:UpdateList()
	end)
end

slot0_0.PreloadList = function(slot0_1, slot1)
	local slot2, slot3
	slot2 = slot0_1.displays

	if #slot2 <= 5 then
		slot1()

		return
	end

	slot3 = {}

	for slot7_1, slot8 in ipairs(slot2) do
		table.insert(slot3, function (slot0)
			cloneTplTo(slot0_1.tpl, slot0_1.cotainer)

			if slot7_1 % 3 == 0 then
				onNextTick(slot0)
			else
				slot0()
			end
		end)
	end

	seriesAsync(slot3, slot1)
end

slot0_0.UpdateLayout = function(slot0)
	local slot4
	slot0.gridLayoutGroup.constraintCount = math.min(#slot0.displays, slot0:GetMaxHrzCnt())
	slot4 = slot0:GetTargetTr()
	slot0.frameTr.position = slot0_0.TrPosition2LocalPos(slot4.parent, slot0.frameTr.parent, slot4.position)
end

slot0_0.TrPosition2LocalPos = function(slot0, slot1, slot2)
	if slot0 == slot1 then
		return slot2
	else
		slot4 = slot1:InverseTransformPoint(slot0:TransformPoint(slot2))

		return Vector3(slot4.x, slot4.y, 0)
	end
end

slot0_0.UpdateList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.displays

	slot0_1.uiItemList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot2, slot1_1[slot1 + 1])
		end
	end)
	slot0_1.uiItemList:align(#slot1_1)
	slot0_1:UpdateSelected()
end

slot0_0.UpdateItem = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot3_1
	assert(isa(slot2_1, IslandItem), "islandItem is not a IslandItem")
	updateCustomDrop(slot1_1, Drop.New({
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot2_1.id,
		count = slot2_1:GetCount()
	}))
	setActive(slot1_1:Find("icon_bg/count_bg"), slot0_1:IsShowItemCount())

	slot3_1 = false

	onButton(slot0_1, slot1_1, function ()
		if slot3_1 then
			slot3_1 = false

			return
		end

		slot0_1.selectedId = slot2_1.id

		slot0_1:UpdateSelected()
		slot0_1:OnSelected(slot2_1.id)
		slot0_1:Dispose()
	end, SFX_PANEL)

	slot4 = GetOrAddComponent(slot1_1, typeof(UILongPressTrigger))
	slot5 = slot4.onLongPressed

	slot5:RemoveAllListeners()

	slot5 = slot4.onLongPressed

	slot5:AddListener(function ()
		slot3_1 = true

		slot0_1.descPanle:Show(slot1_1.position, slot2_1)
	end)
end

slot0_0.UpdateSelected = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = slot0_1.displays
	slot2 = slot0_1.uiItemList

	slot2:eachActive(function (slot0, slot1)
		setActive(slot1:Find("select"), slot0_1.selectedId == slot1_1[slot0 + 1].id)
	end)
end

slot0_0.OnHide = function(slot0)
	slot1 = slot0.descPanle

	slot1:Hide()

	slot0.selectedId = nil
	slot1 = slot0.uiItemList

	slot1:each(function (slot0, slot1)
		GetOrAddComponent(slot1, typeof(UILongPressTrigger)).onLongPressed:RemoveAllListeners()
	end)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.descPanle then
		slot0.descPanle:Dispose()

		slot0.descPanle = nil
	end
end

slot0_0.GetDisplayData = function(slot0)
	assert(false, "over write me")
end

slot0_0.GetTargetTr = function(slot0)
	assert(false, "over write me")
end

slot0_0.IsShowItemCount = function(slot0)
	return true
end

slot0_0.GetSelectedId = function(slot0)
	return 0
end

slot0_0.OnSelected = function(slot0, slot1)
end

slot0_0.GetMaxHrzCnt = function(slot0)
	return 7
end

return slot0_0
