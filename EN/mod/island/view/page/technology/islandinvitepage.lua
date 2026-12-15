slot0 = class("IslandInvitePage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandInviteUI"
end

slot0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot2 = slot0_1._tf

	setText(slot2:Find("top/title/Text"), i18n("island_invite_title"))

	slot1 = slot0_1._tf
	slot0_1.contentText = slot1:Find("Text")

	setText(slot0_1.contentText, "")

	slot1 = slot0_1._tf
	slot0_1.prevBtn = slot1:Find("bottom/left_arr")
	slot1 = slot0_1._tf
	slot0_1.nextBtn = slot1:Find("bottom/right_arr")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("bottom/scroll/content")
	slot0_1.scrollrect = slot1:GetComponent("LScrollRect")
	slot0_1.scrollrect.isNewLoadingMethod = true

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("top/back"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevBtn, function ()
		slot0_1:OnPrev()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextBtn, function ()
		slot0_1:OnNext()
	end, SFX_PANEL)

	slot0_1.cards = {}
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(IslandCharacterAgency.ADD_SHIP, slot0.Flush)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(IslandCharacterAgency.ADD_SHIP, slot0.Flush)
end

slot0.OnShow = function(slot0)
	slot0.triggerFirstCard = true
	slot0.selectedId = nil

	slot0:Flush()
end

slot0.Flush = function(slot0)
	slot0.triggerFirstCard = true
	slot0.displays = {}

	for slot6, slot7 in ipairs(getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetInviteList()) do
		table.insert(slot0.displays, IslandInvitation.New(slot7))
	end

	slot0.scrollrect:SetTotalCount(#slot0.displays)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandInviteShipCard.New(slot1)

	onButton(slot0_1, slot2_1.frameTF, function ()
		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateSelected(nil)
		end

		slot0_1.selectedId = slot2_1.item.shipId

		slot2_1:UpdateSelected(slot0_1.selectedId)
	end, SFX_PANEL)
	slot0_1:AddDrag(slot2_1.frameTF, function ()
		slot0_1:emit(IslandMediator.INVITE_SHIP, slot2_1.item.shipId)
	end)

	slot0_1.cards[slot1] = slot2_1
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1], slot0.selectedId)

	slot2.name = slot3.item.shipId

	if slot0.triggerFirstCard and slot1 == 0 then
		slot0.triggerFirstCard = nil

		triggerButton(slot3.frameTF)
	end
end

slot0.AddDrag = function(slot0, slot1_1, slot2_1, slot3_1)
	local slot4, slot5_1, slot6_1, slot7_1, slot8_1
	slot4 = GetOrAddComponent(slot1_1, "EventTriggerListener")
	slot5_1 = nil
	slot6_1 = 0
	slot7_1 = 50
	slot8_1 = slot1_1.rect.height / 2

	slot4:AddPointDownFunc(function ()
		slot6_1 = 0
		slot5_1 = nil
	end)
	slot4:AddDragFunc(function (slot0, slot1)
		local slot2
		slot2 = slot1.position

		if not slot5_1 then
			slot5_1 = slot2
		end

		slot6_1 = slot2.y - slot5_1.y

		if slot6_1 > 0 then
			setLocalPosition(slot1_1, {
				x = 0,
				y = slot6_1 - slot8_1
			})
		else
			setLocalPosition(slot1_1, {
				x = 0,
				y = -slot8_1
			})
		end
	end)
	slot4:AddPointUpFunc(function (slot0, slot1)
		setLocalPosition(slot1_1, {
			x = 0,
			y = -slot8_1
		})

		if slot7_1 < slot6_1 then
			existCall(slot2_1)
		else
			existCall(slot3_1)
		end
	end)
end

slot0.GetCommodityIndex = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6.shipId == slot1 then
			return slot5
		end
	end
end

slot0.OnPrev = function(slot0)
	local slot1
	if not slot0.selectedId then
		return
	end

	slot1 = slot0:GetCommodityIndex(slot0.selectedId)

	if slot1 - 1 > 0 then
		slot0:TriggerCommodity(slot1, -1)
	end
end

slot0.OnNext = function(slot0)
	local slot1
	if not slot0.selectedId then
		return
	end

	slot1 = slot0:GetCommodityIndex(slot0.selectedId)

	if slot1 + 1 <= #slot0.displays then
		slot0:TriggerCommodity(slot1, 1)
	end
end

slot0.TriggerCommodity = function(slot0, slot1, slot2)
	slot3 = slot0.displays[slot1].shipId
	slot4 = slot0.displays[slot1 + slot2].shipId
	slot5, slot6 = nil

	for slot10, slot11 in pairs(slot0.cards) do
		if slot11._tf.gameObject.name ~= "-1" then
			if slot11.item.shipId == slot4 then
				slot5 = slot11
			elseif slot11.item.shipId == slot3 then
				slot6 = slot11
			end
		end
	end

	if slot5 then
		triggerButton(slot5.frameTF)
	end

	if slot5 and slot6 then
		slot0:CheckCardBound(slot5, slot6, slot2 > 0, slot1 + slot2)
	end
end

slot0.CheckCardBound = function(slot0, slot1, slot2, slot3, slot4)
	local slot5
	slot5 = getBounds(slot0.scrollrect.gameObject.transform)

	if slot3 then
		if getBounds(slot2._tf).size.x < math.ceil(getBounds(slot1._tf):GetMax().x - slot5:GetMax().x) then
			slot0.scrollrect:SetNormalizedPosition(slot0.scrollrect.value - (slot0.scrollrect:HeadIndexToValue(slot4 - 1) - slot0.scrollrect:HeadIndexToValue(slot4)), 0)
		end
	else
		slot6 = getBounds(slot1._tf)

		if getBounds(slot1._tf.parent):GetMin().x < slot5:GetMin().x and slot6:GetMin().x < slot5:GetMin().x then
			slot0.scrollrect:SetNormalizedPosition(slot0.scrollrect:HeadIndexToValue(slot4 - 1), 0)
		end
	end
end

slot0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.scrollrect)
end

return slot0
