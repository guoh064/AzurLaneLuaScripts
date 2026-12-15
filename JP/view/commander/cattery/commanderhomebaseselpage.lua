slot0 = class("CommanderHomeBaseSelPage", import("view.base.BaseSubView"))

slot0.OnLoaded = function(slot0)
	slot0.scrollrect = slot0._tf:Find("scrollrect"):GetComponent("LScrollRect")
	slot0.okBtn = slot0._tf:Find("ok_button")

	setActive(slot0._tf, true)
end

slot0.OnInit = function(slot0_1)
	slot0_1.cards = {}

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = CommanderCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		slot0_1:OnSelected(slot2_1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot1 + 1

	slot3:update(slot0.displays[slot4])
	setActive(slot3._tf:Find("line"), slot4 % 4 == 1)
end

slot0.Update = function(slot0)
	local slot1, slot4, slot2_1
	slot0:Show()

	slot1 = getProxy(CommanderProxy):getData()
	slot0.displays = {}

	for slot5, slot6 in pairs(slot1) do
		table.insert(slot0.displays, slot6)
	end

	slot2_1 = getProxy(FleetProxy)
	slot2_1 = slot2_1:getCommandersInFleet()

	table.sort(slot0.displays, function (slot0, slot1)
		local slot2, slot3
		slot2 = table.contains(slot2_1, slot0.id) and 1 or 0
		slot3 = table.contains(slot2_1, slot1.id) and 1 or 0

		if slot2 == slot3 then
			return slot1.level < slot0.level
		else
			return slot3 < slot2
		end
	end)

	slot4 = 8 - #slot0.displays

	for slot8 = 1, slot4 do
		table.insert(slot0.displays, false)
	end

	slot0.scrollrect:SetTotalCount(#slot0.displays, -1)
end

slot0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:clear()
	end
end

slot0.OnSelected = function(slot0)
end

return slot0
