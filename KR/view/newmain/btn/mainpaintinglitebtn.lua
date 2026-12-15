local slot0_0
slot0_0 = class("MainPaintingLiteBtn", import(".MainBaseBtn"))

slot0_0.Ctor = function(slot0_1, slot1, slot2)
	slot0_0.super.Ctor(slot0_1, slot1, slot2)
	setActive(slot0_1._tf, false)
	pg.DelegateInfo.New(slot0_1)
	slot0_1:bind(NewMainScene.ENTER_SILENT_VIEW, function ()
		slot0_1:changeLitOn(false)
	end)
	onButton(slot0_1, findTF(slot0_1._tf, "btn"), function ()
		slot0_1:OnClickBtn()
	end)

	SpinePaintingConst.painting_lit_action_callback = function()
		if slot0_1._litUI then
			slot0_1._litUI:SetVisible(slot0_1._liteOn and not SpinePaintingConst.spine_painting_action)
		end
	end

	slot0_1:changeLitOn(false)
end

slot0_0.OnClick = function(slot0)
end

slot0_0.OnClickBtn = function(slot0)
	slot0:changeLitOn(not slot0._liteOn)
end

slot0_0.changeLitOn = function(slot0, slot1)
	slot0._liteOn = slot1
	SpinePaintingConst.painting_lit_opening = slot0._liteOn

	if slot0._litUI then
		slot0._litUI:SetVisible(slot0._liteOn and not SpinePaintingConst.spine_painting_action)
	end

	slot0:updateUI()
end

slot0_0.Flush = function(slot0, slot1)
	slot0:FlushUI()
end

slot0_0.FlushUI = function(slot0)
	local slot1, slot3
	slot1 = getProxy(PlayerProxy):getRawData():GetFlagShip()
	slot0._paintingName = slot1:getPainting()
	slot0._shipId = slot1.id
	slot2 = getProxy(SettingsProxy):getCharacterSetting(slot1.id, SHIP_FLAG_SP)
	SpinePaintingConst.painting_lit_value = SpinePaintingDrag.GetPaintingLite(slot0._paintingName, slot0._shipId)
	slot3 = SpinePaintingConst.painting_lit_data[slot0._paintingName] and SpinePaintingConst.painting_lit_data[slot0._paintingName].classes
	slot3 = slot3 or "MainPaintingLitUI"
	slot4 = nil

	if slot3 and _G[slot3] then
		slot4 = _G[slot3]
	end

	if slot1:isLightSkin() and slot2 then
		if slot0._litUI and slot0._litUI:GetSkinId() ~= slot1:getSkinId() then
			slot0._litUI:Dispose()

			slot0._litUI = nil
		end

		if not slot0._litUI then
			slot0._litUI = slot4.New(slot0._tf, slot0)

			slot0._litUI:SetShip(slot1)
		end

		setActive(slot0._tf, true)
		slot0:changeLitOn(false)
	else
		setActive(slot0._tf, false)
	end

	if slot0._litUI then
		slot0._litUI:Flush()
	end

	slot0:updateUI()
end

slot0_0.updateUI = function(slot0)
	setActive(findTF(slot0._tf, "btn/on"), slot0._liteOn)
	setActive(findTF(slot0._tf, "btn/off"), not slot0._liteOn)

	if slot0._litUI then
		slot0._litUI:Update()
	end
end

slot0_0.IsFixed = function(slot0)
	return true
end

slot0_0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0_0.super.Dispose(slot0)
end

return slot0_0
