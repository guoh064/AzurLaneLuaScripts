local slot0_0
slot0_0 = class("CatterySettlementPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CatterySettlementPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.painting = slot0._tf:Find("painting")
	slot0.uilist = UIItemList.New(slot0._tf:Find("frame/commanders"), slot0._tf:Find("frame/commanders/tpl"))

	setText(slot0._tf:Find("dialogue/label/Text1"), i18n("cattery_settlement_dialogue_1"))
	setText(slot0._tf:Find("dialogue/label/Text3"), i18n("cattery_settlement_dialogue_2"))
	setText(slot0._tf:Find("dialogue/label1/Text1"), i18n("cattery_settlement_dialogue_3"))
	setText(slot0._tf:Find("dialogue/label1/Text3"), i18n("cattery_settlement_dialogue_4"))

	slot0.timeTxt = slot0._tf:Find("dialogue/label/Text2"):GetComponent(typeof(Text))
	slot0.expTxt = slot0._tf:Find("dialogue/label1/Text2"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("comfirm")
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Destroy()
	end, SFX_PANEL)

	slot0_1.cards = {}
	slot1 = slot0_1.uilist

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCommander(slot2, slot0_1.displays[slot1 + 1])
		end
	end)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.home = slot1

	slot0:SetPainting()
	slot0:UpdateCommanders()
	slot0:UpdateDialogue()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance()._normalUIMain)
end

slot0_0.GetFlagShip = function(slot0)
	return Ship.New({
		id = 999,
		configId = 312011
	})
end

slot0_0.SetPainting = function(slot0)
	slot0:ReturnPainting()

	slot2 = slot0:GetFlagShip():getPainting()
	slot0.paintingName = slot2

	setPaintingPrefabAsync(slot0.painting, slot2, "jiesuan")
end

slot0_0.UpdateCommanders = function(slot0)
	local slot2
	slot2 = slot0.home:GetCatteries()
	slot0.displays = {}

	for slot6, slot7 in pairs(slot2) do
		table.insert(slot0.displays, slot7)
	end

	table.sort(slot0.displays, function (slot0, slot1)
		return slot1:GetCommanderId() < slot0:GetCommanderId()
	end)
	slot0.uilist:align(#slot0.displays)
end

slot0_0.UpdateCommander = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot1]

	if not slot3 then
		slot3 = CatterySettlementCard.New(slot1)
		slot0.cards[slot1] = slot3
	end

	slot3:Update(slot2, slot2:GetCacheExp())
	slot3:Action(function ()
	end)
end

slot0_0.UpdateDialogue = function(slot0)
	local slot3, slot4, slot10
	slot3 = 0
	slot4 = 0

	for slot8, slot9 in pairs(slot0.home:GetCatteries()) do
		slot3 = slot3 + slot9:GetCacheExp()
		slot10 = slot9:GetCacheExpTime()

		if slot4 < slot10 then
			slot4 = slot10
		end
	end

	slot0.timeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot4)
	slot0.expTxt.text = slot3
end

slot0_0.ReturnPainting = function(slot0)
	if slot0.paintingName then
		retPaintingPrefab(slot0.painting, slot0.paintingName)

		slot0.paintingName = nil
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0:ReturnPainting()

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0:Hide()

	slot0.cards = nil
end

return slot0_0
