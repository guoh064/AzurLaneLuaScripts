local slot0_0
slot0_0 = class("FormationSuggestionCardItem", import("view.base.BasePanel"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0._go = slot1.gameObject

	slot0_0.super.Ctor(slot0, slot0._go)

	slot0._parentClass = slot2
	slot0.isLeading = slot3

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	onButton(slot0_1, slot0_1.uiBtn, function ()
		if slot0_1.id == nil or type(slot0_1.id) == "string" or pg.chapter_suggestion_char[slot0_1.id] == nil then
			return
		end

		slot0_1:emit(FormationSuggestionScene.OPEN_SHIP_INFO, slot0_1.id)
	end, SFX_PANEL)

	slot0_1.shipView = FormationSuggestionShipItem.New(tf(slot0_1.uiContentGo), slot0_1)
end

slot0_0.didEnter = function(slot0)
end

slot0_0.SetData = function(slot0, slot1, slot2)
	slot0.id = slot1

	if slot1 == nil then
		slot0:ShowLock(true)

		return
	end

	slot0:ShowLock(false)

	if slot1 == 0 then
		slot0:ShowEmpty()

		return
	end

	if type(slot1) == "string" then
		slot0:ShowBundle()

		return
	end

	if pg.chapter_suggestion_char[slot1] == nil then
		slot0:ShowAnyType()

		return
	end

	slot0:ShowShip(slot2 == 1)
end

slot0_0.ShowLock = function(slot0, slot1)
	setActive(slot0.uiLockGo, slot1)
	setActive(slot0.uiUnLockGo, not slot1)
end

slot0_0.ShowEmpty = function(slot0)
	setActive(slot0.uiAnyGo, false)
	setActive(slot0.uiEmptyGo, true)
	setActive(slot0.uiContentGo, false)
end

slot0_0.ShowBundle = function(slot0)
	local slot2
	setActive(slot0.uiAnyGo, true)
	setActive(slot0.uiEmptyGo, true)
	setActive(slot0.uiContentGo, false)

	slot1 = ShipType.BundleList[slot0.id]
	slot6 = shipType2print
	slot7 = slot1[1]

	setImageSprite(slot0.uiAnyTypeImage, GetSpriteFromAtlas("shiptype", slot6(slot7)))

	slot2 = ""

	for slot6, slot7 in ipairs(slot1) do
		if slot6 > 1 then
			slot2 = slot2 .. "/"
		end

		slot2 = slot2 .. pg.ship_data_by_type[slot7].type_name
	end

	setScrollText(slot0.uiAnyText, i18n("formation_suggestion_any_type_ship", slot2))
end

slot0_0.ShowAnyType = function(slot0)
	setActive(slot0.uiAnyGo, true)
	setActive(slot0.uiEmptyGo, true)
	setActive(slot0.uiContentGo, false)
	setImageSprite(slot0.uiAnyTypeImage, GetSpriteFromAtlas("shiptype", shipType2print(slot0.id)))
	setScrollText(slot0.uiAnyText, i18n("formation_suggestion_any_type_ship", pg.ship_data_by_type[slot0.id].type_name))
end

slot0_0.ShowShip = function(slot0, slot1)
	setActive(slot0.uiAnyGo, false)
	setActive(slot0.uiEmptyGo, false)
	setActive(slot0.uiContentGo, true)
	slot0.shipView:SetData(slot0.id, slot1, slot0.isLeading)
end

slot0_0.willExit = function(slot0)
	slot0.shipView:willExit()

	slot0.shipView = nil

	slot0:detach()
end

return slot0_0
