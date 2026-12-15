local slot0_0
slot0_0 = class("PlayerVitaeEducateShipCard", import(".PlayerVitaeEducateBaseCard"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.paintingTr = slot1:Find("ship_icon/painting")
	slot0.nameTxt = slot1:Find("detail/name_bg/name_mask/name"):GetComponent("ScrollText")
end

slot0_0.Flush = function(slot0_1)
	local slot2, slot3
	slot0_1:Clear()
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(PlayerVitaeMediator.ON_SEL_EDUCATE_CHAR)
	end, SFX_PANEL)

	slot2 = VirtualEducateCharShip.New(getProxy(PlayerProxy):getRawData():GetEducateCharacter())
	slot3 = slot0_1:GetLoader()

	slot3:GetPaintingPrefab({
		slot0_1.paintingTr,
		slot2:getPainting(),
		"biandui"
	}, true, nil)
	slot0_1.nameTxt:SetText(slot2.name)

	slot0_1.ship = slot2
end

slot0_0.Clear = function(slot0)
	if slot0.ship then
		slot0:GetLoader():RemoveInst(slot0.paintingTr)
	end

	removeOnButton(slot0._tf)
end

return slot0_0
