local slot0_0
slot0_0 = class("SelectSkinLayer", import(".SkinAtlasScene"))
slot0_0.MODE_SELECT = 1
slot0_0.MODE_VIEW = 2

slot0_0.getUIName = function(slot0)
	return "SelectSkinUI"
end

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
	pg.UIMgr.GetInstance():OverlayPanel(slot0._tf)

	slot0.msgBox = SelectSkinMsgbox.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0)
	slot0_0.super.didEnter(slot0)
end

slot0_0.GetSkinList = function(slot0, slot1, slot2)
	local slot3, slot4, slot10
	slot3 = slot0.contextData.selectableSkinList or {}
	slot4 = {}

	for slot8, slot9 in ipairs(slot3) do
		slot10 = slot9:ToShipSkin()

		if (slot1 == slot0_0.PAGE_ALL or slot10:IsType(slot1)) and not slot10:IsDefault() and slot10:IsMatchKey(slot2) and slot0:MatchIndex(slot10) then
			table.insert(slot4, slot9)
		end
	end

	return slot4
end

slot0_0.SortDisplay = function(slot0, slot1)
	table.sort(slot1, function (slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot0:GetTimeLimitWeight()
		slot3 = slot1:GetTimeLimitWeight()

		if slot2 == slot3 then
			slot4 = slot0:GetOwnWeight()
			slot5 = slot1:GetOwnWeight()

			if slot4 == slot5 then
				return slot1.skinId < slot0.skinId
			else
				return slot5 < slot4
			end
		else
			return slot3 < slot2
		end
	end)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = SelectSkinCard.New(slot1)

	onButton(slot0_1, slot2_1._tf, function ()
		if slot0_1.contextData.mode == slot0_0.MODE_VIEW then
			return
		end

		slot0_1:Check(slot2_1.skin)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	if not slot0.cards[slot2] then
		slot0:OnInitItem(slot2)
	end

	slot4 = slot0.displays[slot1 + 1]

	slot0.cards[slot2]:Update(slot4:ToShipSkin(), slot1 + 1, slot4:IsTimeLimit(), slot4:OwnSkin())
end

slot0_0.Check = function(slot0_1, slot1_1)
	local slot3
	if getProxy(ShipSkinProxy):hasSkin(slot1_1.id) then
		return
	end

	slot3 = slot0_1.contextData.itemId

	slot0_1.msgBox:ExecuteAction("Show", {
		content = i18n("skin_exchange_confirm", Item.getConfigData(slot3).name, slot1_1.skinName),
		leftDrop = {
			count = 1,
			type = DROP_TYPE_ITEM,
			id = slot3
		},
		rightDrop = {
			count = 1,
			type = DROP_TYPE_SKIN,
			id = slot1_1.id
		},
		onYes = function ()
			slot0_1.contextData.OnConfirm(slot1_1.id)
			slot0_1:closeView()
		end
	})
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0.msgBox:Destroy()
	slot0_0.super.willExit(slot0)
end

return slot0_0
