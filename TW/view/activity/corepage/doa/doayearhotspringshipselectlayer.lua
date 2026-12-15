local slot0_0, slot1_0
slot0_0 = class("DOAYearHotSpringShipSelectLayer", import("view.base.BaseUI"))
slot1_0 = import("view.activity.BackHills.NewYearFestival.NewYearHotSpringFormationCard")

slot0_0.getUIName = function(slot0)
	return "DOAYearHotSpringShipSelectUI"
end

slot0_0.init = function(slot0)
	slot0.counterTxt = slot0._tf:Find("frame/top/value/Text"):GetComponent(typeof(Text))
	slot0.cardContainer = slot0._tf:Find("frame/panel")
	slot0.mainPanel = slot0._tf:Find("frame")
	slot0.addShipTpl = slot0.cardContainer:Find("AddShipTpl")
	slot0.extendShipTpl = slot0.cardContainer:Find("ExtendShipTpl")
	slot0.shipCardTpl = slot0.cardContainer:Find("ShipCardTpl")

	setActive(slot0.addShipTpl, false)
	setActive(slot0.extendShipTpl, false)
	setActive(slot0.shipCardTpl, false)

	slot0.cardContainer = slot0.cardContainer:Find("Scroll View/Content")
	slot0.shipCards = {}

	setText(slot0._tf:Find("frame/desc"), i18n("hotspring_tip1"))
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	slot0_1._tf:Find("BG"):SetSiblingIndex(0)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)

	slot1 = function(slot0)
		setActive(slot0_1._tf:Find("frame/panel/ArrowRight"), slot0.x < 0.01)
		setActive(slot0_1._tf:Find("frame/panel/ArrowLeft"), slot0.x > 0.99)
	end

	onScroll(slot0_1, slot0_1.cardContainer.parent, slot1)
	slot1({
		x = 0
	})
	slot0_1:BlurPanel(slot0_1._tf)
	slot0_1:UpdateSlots()
end

slot0_0.UpdateSlots = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1.activity
	slot2_1 = 0
	slot3_1 = 0

	slot0_1:CleanCards()
	_.each(_.range(1, slot1_1:GetTotalSlotCount()), function (slot0)
		local slot1, slot2, slot3
		slot1 = slot1_1:GetShipIds()[slot0]
		slot1 = slot1 or 0
		slot2 = math.clamp(slot0 - slot1_1:GetSlotCount(), 0, 2)
		slot3 = slot1 > 0 and getProxy(BayProxy):RawGetShipById(slot1)

		slot0_1:AddCard(slot0, slot2, slot3)

		slot2_1 = slot2_1 + (slot2 == 0 and 1 or 0)
		slot3_1 = slot3_1 + (slot3 and 1 or 0)
	end)

	slot0_1.counterTxt.text = slot3_1 .. "/" .. slot2_1
end

slot0_0.AddCard = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot5, slot6, slot7, slot8, slot9
	slot4 = nil

	if slot2 == 0 and slot3_1 then
		slot4 = cloneTplTo(slot0_1.shipCardTpl, slot0_1.cardContainer)
		slot5 = slot4:Find("content")
		slot6 = slot1_0.New(go(slot4))

		onButton(slot0_1, slot5, function ()
			slot0_1:emit(DOAYearHotSpringShipSelectMediator.OPEN_CHUANWU, slot1_1, slot3_1)
		end, SFX_PANEL)

		slot7 = GetOrAddComponent(slot5, typeof(UILongPressTrigger))

		slot7.onLongPressed:RemoveAllListeners()
		slot7.onLongPressed:AddListener(function ()
			if not slot3_1 then
				return
			end

			slot0_1:emit(DOAYearHotSpringShipSelectMediator.LOOG_PRESS_SHIP, slot1_1, slot3_1)
		end)
		slot6:update(slot3_1)

		slot8 = slot3_1:getRecoverEnergyPoint() + slot0_1.activity:GetEnergyRecoverAddition()
		slot9 = 0

		if slot3_1.state == Ship.STATE_REST or slot3_1.state == Ship.STATE_TRAIN then
			if slot3_1.state == Ship.STATE_TRAIN then
				slot8 = slot8 + Ship.BACKYARD_1F_ENERGY_ADDITION
			elseif slot3_1.state == Ship.STATE_REST then
				slot8 = slot8 + Ship.BACKYARD_2F_ENERGY_ADDITION
			end

			for slot13, slot14 in ipairs(BuffHelper.GetBackYardEnergyBuffs()) do
				slot9 = slot9 + tonumber(slot14:getConfig("benefit_effect"))
			end
		end

		slot6:updateProps1({
			{
				i18n("word_lv"),
				slot3_1.level
			},
			{
				i18n("word_nowenergy"),
				slot3_1.energy
			},
			{
				i18n("word_energy_recov_speed"),
				setColorStr(10 * slot8, COLOR_GREEN) .. (slot9 > 0 and setColorStr("+" .. 10 * slot9, COLOR_GREEN) or "") .. "/h"
			}
		})
		setActive(slot6.propsTr, false)
		setActive(slot6.propsTr1, true)
		table.insert(slot0_1.shipCards, {
			info = slot6,
			longpressedTigger = slot7
		})
	else
		slot4 = cloneTplTo(slot0_1.extendShipTpl, slot0_1.cardContainer)
		slot5 = slot4:Find("content")

		setActive(slot5:Find("label/add"), slot2 == 0)
		setActive(slot5:Find("label/unlock"), slot2 == 1)
		setActive(slot5:Find("label/lock"), slot2 == 2)
		setActive(slot5:Find("mask"), slot2 == 2)

		if slot2 == 0 then
			onButton(slot0_1, slot5, function ()
				slot0_1:emit(DOAYearHotSpringShipSelectMediator.OPEN_CHUANWU, slot1_1)
			end, SFX_PANEL)
		elseif slot2 == 1 then
			onButton(slot0_1, slot5, function ()
				slot0_1:emit(DOAYearHotSpringShipSelectMediator.EXTEND, slot1_1)
			end, SFX_PANEL)
		elseif slot2 == 2 then
			-- Nothing
		end
	end

	setActive(slot4, true)
end

slot0_0.CleanCards = function(slot0)
	_.each(slot0.shipCards, function (slot0)
		slot0.longpressedTigger.onLongPressed:RemoveAllListeners()
		slot0.info:clear()
	end)

	slot0.shipCards = {}

	removeAllChildren(slot0.cardContainer)
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	slot0:CleanCards()
end

return slot0_0
