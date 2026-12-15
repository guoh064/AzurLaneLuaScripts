local slot0_0
slot0_0 = class("MainChangeSkinView", import("...base.MainBaseView"))

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	local slot3
	slot0_0.super.Ctor(slot0_1, slot1, slot2)

	slot0_1._changeSkinToggle = ChangeSkinToggle.New(findTF(slot1, "toggleUI"))
	slot3 = slot0_1._changeSkinToggle

	slot3:SetAsmrTurnning(true)

	slot0_1.inChange = false
	slot0_1._parentTF = slot0_1._tf.parent
	slot0_1._anchoredPosition = slot0_1._tf.anchoredPosition

	onButton(slot0_1, findTF(slot0_1._tf, "click"), function ()
		if slot0_1.inChange then
			return
		end

		if slot0_1._changeSkinToggle:IsAsmrSkin() then
			getProxy(SettingsProxy):setCharacterSetting(slot0_1._flagShip.id, SHIP_FLAG_L2D, true)
			getProxy(SettingsProxy):setCharacterSetting(slot0_1._flagShip.id, SHIP_FLAG_SP, true)
		end

		slot0_1.inChange = true

		slot0_1.event:emit(NewMainMediator.CHANGE_SKIN_TOGGLE, {
			skin_id = slot0_1._flagShip:getSkinId()
		})
	end, SFX_CONFIRM)
end

slot0_0.Init = function(slot0, slot1)
	slot0._flagShip = slot1

	slot0:updateUI()
end

slot0_0.Refresh = function(slot0, slot1)
	slot0.inChange = false
	slot0._flagShip = slot1

	slot0:updateUI()
end

slot0_0.updateUI = function(slot0)
	local slot1, slot2
	slot1 = slot0._flagShip:getSkinId()
	slot2 = ShipSkin.GetChangeSkinGroupId(slot1)

	if not slot2 then
		setActive(slot0._tf, false)
	else
		setActive(slot0._tf, true)
	end

	if slot0._changeSkinToggle and slot2 and slot2 > 0 then
		slot0._changeSkinToggle:setShipData(slot1, slot0._flagShip:GetShipPhantomMark())
	end

	if slot0._asmrTurnningParent then
		if ShipSkin.GetChangeSkinCustomDataId(slot1, "asmr") == 1 and true or false then
			setParent(slot0._tf, slot0._asmrTurnningParent)

			slot0._tf.anchoredPosition = Vector2(0, 0)
		else
			setParent(slot0._tf, slot0._parentTF)

			slot0._tf.anchoredPosition = slot0._anchoredPosition
		end
	end
end

slot0_0.SetAsmrTurnningParent = function(slot0, slot1)
	slot0._asmrTurnningParent = slot1
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)

	slot0._asmrTurnningParent = nil
end

return slot0_0
