local slot0_0
slot0_0 = class("NewBackYardShipInfoLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "NewBackYardShipInfoUI"
end

slot0_0.init = function(slot0)
	slot0.descTxt = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.counterTxt = slot0._tf:Find("frame/top/value/Text"):GetComponent(typeof(Text))
	slot0.cardContainer = slot0._tf:Find("frame/panel")
	slot0.closeBtn = slot0._tf:Find("frame/top/close")
	slot1 = slot0._tf
	slot0.mainPanel = slot1:Find("frame")
	slot0.toggles = {
		[DormShip.FLOOR_2] = slot0._tf:Find("frame/top/rest"),
		[DormShip.FLOOR_1] = slot0._tf:Find("frame/top/train")
	}
	slot0.animations = {
		[DormShip.FLOOR_2] = slot0._tf:Find("frame/top/rest"):GetComponent(typeof(Animation)),
		[DormShip.FLOOR_1] = slot0._tf:Find("frame/top/train"):GetComponent(typeof(Animation))
	}
	slot0.animationName = {
		[DormShip.FLOOR_2] = {
			"anim_backyard_shipinfo_rest_Select",
			"anim_backyard_shipinfo_rest_unSelect"
		},
		[DormShip.FLOOR_1] = {
			"anim_backyard_shipinfo_train_Select",
			"anim_backyard_shipinfo_train_unSelect"
		}
	}
	slot0.addShipTpl = slot0.cardContainer:Find("AddShipTpl")
	slot0.extendShipTpl = slot0.cardContainer:Find("ExtendShipTpl")
	slot1 = slot0.cardContainer
	slot0.shipCardTpl = slot1:Find("ShipCardTpl")
	slot0.cards = {
		{},
		{},
		{}
	}

	table.insert(slot0.cards[1], BackYardShipCard.New(slot0.shipCardTpl, slot0.event))
	table.insert(slot0.cards[2], BackYardEmptyCard.New(slot0.addShipTpl, slot0.event))
	table.insert(slot0.cards[3], BackYardExtendCard.New(slot0.extendShipTpl, slot0.event))
	setText(slot0._tf:Find("frame/desc1"), i18n("backyard_longpress_ship_tip"))
	setText(slot0._tf:Find("frame/top/rest/Text"), i18n("courtyard_label_rest"))
	setText(slot0._tf:Find("frame/top/train/Text"), i18n("courtyard_label_train"))
	setText(slot0._tf:Find("frame/top/rest/Text_un"), i18n("courtyard_label_rest"))
	setText(slot0._tf:Find("frame/top/train/Text_un"), i18n("courtyard_label_train"))
end

slot0_0.didEnter = function(slot0_1)
	local slot3, slot1_1, slot6_1, slot2_1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)

	slot1_1 = Color.New(0.2235294, 0.227451, 0.2352941, 1)
	slot6_1 = 1
	slot2_1 = Color.New(0.5137255, 0.5137255, 0.5137255, slot6_1)

	for slot6_1, slot7_1 in pairs(slot0_1.toggles) do
		onToggle(slot0_1, slot7_1, function (slot0)
			local slot1, slot2, slot3
			if slot0 then
				slot0_1:SwitchToPage(slot6_1)
			end

			slot1 = slot7_1:Find("icon"):GetComponent(typeof(Image))
			slot2 = slot0 and slot1_1
			slot1.color = slot2 or slot2_1
			slot2 = slot0_1.animationName[slot6_1]
			slot3 = slot0 and 1 or 2

			slot0_1.animations[slot6_1]:Play(slot2[slot3])
			print(slot2[slot3])
		end, SFX_PANEL)
	end

	slot3 = getProxy(DormProxy)
	slot3 = slot3:getRawData()

	setActive(slot0_1.toggles[2], slot3:isUnlockFloor(2))
	onNextTick(function ()
		local slot0
		if slot0_1.exited then
			return
		end

		slot0 = slot0_1.contextData.type or DormShip.FLOOR_1

		for slot5, slot6 in ipairs({
			DormShip.FLOOR_1,
			DormShip.FLOOR_2
		}) do
			triggerToggle(slot0_1.toggles[slot6], slot6 == slot0)
		end
	end)
end

slot0_0.GetCardTypeCnt = function(slot0, slot1)
	local slot2, slot3
	slot2 = getProxy(DormProxy):getRawData()
	slot3 = 0
	slot4 = 0
	slot5 = 0

	if slot1 == DormShip.FLOOR_1 then
		slot3 = slot2.exp_pos
		slot4 = slot2:getConfig("training_ship_number")
	elseif slot1 == DormShip.FLOOR_2 then
		slot3 = slot2.rest_pos
		slot4 = slot2:getConfig("fix_ship_number")
	end

	slot6 = slot2:GetFloorShipCnt(slot1)

	return {
		slot6,
		slot3 - slot6,
		slot4 - slot3
	}
end

slot0_0.SwitchToPage = function(slot0, slot1)
	if slot0.type == slot1 then
		return
	end

	slot0.type = slot1

	slot0:UpdateSlots()

	if slot1 == DormShip.FLOOR_1 then
		slot0.descTxt.text = i18n("backyard_traning_tip")
	elseif slot1 == DormShip.FLOOR_2 then
		slot0.descTxt.text = i18n("backyard_rest_tip")
	end
end

slot0_0.UpdateSlots = function(slot0)
	local slot1, slot2
	slot1 = slot0.type
	slot2 = slot0:GetCardTypeCnt(slot1)
	slot4 = getProxy(DormProxy):getRawData():GetBayShipOnFloor(slot1)
	slot5 = 0
	slot6 = {}

	for slot10, slot11 in ipairs(slot2) do
		for slot16, slot17 in ipairs(slot0:GetTypeCards(slot10, slot11)) do
			slot17:Flush(slot1, slot4[slot16])
			slot17:SetSiblingIndex(slot5 + 1)
		end
	end

	slot0.counterTxt.text = slot2[1] .. "/" .. slot2[2] + slot2[1]
end

slot0_0.GetTypeCards = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot1]

	for slot7 = #slot3, slot2 - 1 do
		table.insert(slot3, slot3[1]:Clone())
	end

	for slot7 = #slot3, slot2 + 1, -1 do
		slot3[slot7]:Disable()
	end

	slot4 = {}

	for slot8 = 1, slot2 do
		slot9 = slot3[slot8]

		slot9:Enable()

		slot4[slot8] = slot9
	end

	return slot4
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in ipairs(slot0.cards) do
		for slot9, slot10 in ipairs(slot5) do
			slot10:Dispose()
		end
	end
end

return slot0_0
