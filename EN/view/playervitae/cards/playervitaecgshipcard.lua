local slot0_0
slot0_0 = class("PlayerVitaeCgShipCard", import(".PlayerVitaeEducateBaseCard"))

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0_0.super.Ctor(slot0, slot1, slot2)

	slot0.paintingTr = slot1:Find("ship_icon/painting")
	slot0.nameTxt = slot1:Find("detail/name_bg/name_mask/name"):GetComponent("ScrollText")
end

slot0_0.Flush = function(slot0_1)
	local slot1, slot2, slot3, slot6, slot4_1
	slot0_1:Clear()
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(PlayerVitaeMediator.ON_SEL_CG_CHAR)
	end, SFX_PANEL)

	slot1 = getProxy(PlayerProxy)
	slot1 = slot1:getRawData()
	slot2 = VirtualCgCharShip.New(slot1:GetCgCharacter())
	slot3 = slot2:getPrefab()
	slot4_1 = slot0_1.nameTxt

	slot4_1:SetText(slot2.name)

	slot0_1.ship = slot2
	slot6 = slot0_1.ship
	slot4_1 = "cgpaintingvitaeicon/" .. string.lower(slot6:getPrefab())

	SplitPackConst.DownloadByLuaArr({
		slot4_1
	}, function ()
		LoadSpriteAsync(slot4_1, "", function (slot0)
			if not IsNil(slot0_1.paintingTr) then
				slot0_1.paintingTr:GetComponent("Image").sprite = slot0
			end
		end)
	end)
end

slot0_0.Clear = function(slot0)
	if slot0.ship then
		-- Nothing
	end

	removeOnButton(slot0._tf)
end

return slot0_0
