local slot0_0
slot0_0 = class("IslandPostProdPanel", import("view.base.BaseSubView"))
slot0_0.ScrollValue = 0

slot0_0.getUIName = function(slot0)
	return "IslandPostProdPanel"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot2 = slot0_1._tf

	setActive(slot2:Find("tpl"), false)

	slot1 = slot0_1._tf
	slot1 = slot1:Find("view")
	slot0_1.scrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.selectPanel = IslandDelegationSelectPanel.New(slot0_1._tf, slot0_1.event, setmetatable({
		isPost = true,
		ShowMsgBox = function (slot0, slot1)
			slot0_1.contextData:ShowMsgBox(slot1)
		end
	}, {
		__index = slot0_1.contextData
	}))
end

slot0_0.OnInit = function(slot0)
	local slot1
	slot0.placeIds = pg.island_set.post_manage_produce.key_value_varchar
	slot0.cards = {}
	slot0.flushAll = true
	slot1 = slot0.scrollRect.onValueChanged

	slot1:RemoveAllListeners()
	pg.DelegateInfo.Add(slot0, slot1)
	slot1:AddListener(function (slot0)
		slot0_0.ScrollValue = slot0.y
	end)
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = IslandPostPlaceCard.New(slot1)
end

slot0_0.OnUpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4
	slot3 = slot0_1.cards[slot2]

	if not slot3 then
		slot0_1:OnInitItem(slot1, slot2)

		slot3 = slot0_1.cards[slot2]
	end

	slot4 = slot0_1.placeIds[slot1 + 1]

	if slot4 then
		slot3:Update(slot4, function (slot0)
			slot0_1:OpenSelectPanel(slot0)
		end)
	end
end

slot0_0.Show = function(slot0)
	slot0.super.Show(slot0)

	if slot0.flushAll then
		slot0:Flush()
	end

	slot0.flushAll = false

	slot0.scrollRect:ScrollTo(slot0_0.ScrollValue)
end

slot0_0.Flush = function(slot0)
	slot0.buildingAgency = getProxy(IslandProxy):GetIsland():GetBuildingAgency()
	slot0.buildings = slot0.buildingAgency:GetBuildings()

	slot0.scrollRect:SetTotalCount(#slot0.placeIds, -1)

	if slot0.selectPanel:isShowing() then
		slot0.selectPanel:ExecuteAction("Flush")
	end
end

slot0_0.FlushSlot = function(slot0, slot1)
	slot2 = pg.island_production_slot[slot1].place

	for slot6, slot7 in pairs(slot0.cards) do
		if slot7.id == slot2 then
			slot7:UpdateSlot(slot1)
		end
	end

	if slot0.selectPanel:isShowing() then
		slot0.selectPanel:ExecuteAction("Flush")
	end
end

slot0_0.OpenSelectPanel = function(slot0, slot1)
	slot0.selectPanel:ExecuteAction("Show", slot1)
end

slot0_0.Hide = function(slot0)
	slot0.super.Hide(slot0)
	slot0.selectPanel:ExecuteAction("Hide")
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollRect)

	if slot0.selectPanel then
		slot0.selectPanel:Destroy()

		slot0.selectPanel = nil
	end

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}
end

return slot0_0
