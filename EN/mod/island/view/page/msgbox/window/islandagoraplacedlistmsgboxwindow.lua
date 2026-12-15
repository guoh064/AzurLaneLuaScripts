local slot0_0, slot1_0
slot0_0 = class("IslandAgoraPlacedListMsgboxWindow", import(".IslandCommonMsgboxWindow"))

slot0_0.getUIName = function(slot0)
	return "IslandAgoraPlacedInfoMsgBox"
end

slot1_0 = function(slot0)
	local slot2_1, slot3_1, slot4_1, slot5_1
	slot2_1 = slot0.transform
	slot2_1 = slot2_1:Find("icon")
	slot2_1 = slot2_1:GetComponent(typeof(Image))
	slot3_1 = slot0.transform
	slot3_1 = slot3_1:Find("name")
	slot3_1 = slot3_1:GetComponent(typeof(Text))
	slot4_1 = slot0.transform
	slot4_1 = slot4_1:Find("count")
	slot4_1 = slot4_1:GetComponent(typeof(Text))
	slot5_1 = slot0.transform
	slot5_1 = slot5_1:Find("capacity")
	slot5_1 = slot5_1:GetComponent(typeof(Text))

	return {
		go = slot0,
		Update = function (slot0)
			slot3_1.text = slot0.name
			slot4_1.text = "X" .. slot0.count
			slot5_1.text = slot0.capacity

			LoadSpriteAsync("island/IslandFurnitureIcon/" .. slot0.icon, "", function (slot0)
				slot2_1.sprite = slot0
			end)
		end
	}
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot0_0.super.OnLoaded(slot0_1)

	slot2 = slot0_1._tf

	setText(slot2:Find("list/titles/1"), i18n("island_label_furniture"))

	slot2 = slot0_1._tf

	setText(slot2:Find("list/titles/2"), i18n("island_label_furniture_cnt"))

	slot2 = slot0_1._tf

	setText(slot2:Find("list/titles/3"), i18n("island_label_furniture_capacity"))

	slot1 = slot0_1._tf
	slot1 = slot1:Find("capacity")
	slot0_1.capacityTxt = slot1:GetComponent(typeof(Text))
	slot1 = slot0_1._tf
	slot1 = slot1:Find("list/scrollrect")
	slot0_1.scrollRect = slot1:GetComponent("LScrollRect")

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1.cards = {}
end

slot0_0.FlushBtn = function(slot0, slot1)
end

slot0_0.OnShow = function(slot0)
	local slot1
	slot0.settings.content = i18n("island_label_furniture_tip")

	slot0_0.super.OnShow(slot0)

	slot1 = slot0.settings.list

	slot0:UpdateCapacity(slot1, slot0.settings.totalCnt)
	slot0:UpdateList(slot1)
end

slot0_0.UpdateCapacity = function(slot0, slot1, slot2)
	local slot3
	slot3 = 0

	for slot7, slot8 in ipairs(slot1) do
		slot3 = slot3 + slot8.capacity
	end

	slot0.capacityTxt.text = i18n("island_label_furniture_capacity_display") .. slot3 .. "/" .. slot2
end

slot0_0.OnInitItem = function(slot0, slot1)
	slot0.cards[slot1] = slot1_0(slot1)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	if not slot0.cards[slot2] then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3.Update(slot0.settings.list[slot1 + 1])
end

slot0_0.UpdateList = function(slot0, slot1)
	slot0.scrollRect:SetTotalCount(#slot1)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)
	ClearLScrollrect(slot0.scrollRect)
end

return slot0_0
