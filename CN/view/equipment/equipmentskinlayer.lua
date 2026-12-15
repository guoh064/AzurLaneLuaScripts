local slot0_0
slot0_0 = class("EquipmentSkinLayer", import("..base.BaseUI"))
slot0_0.DISPLAY = 1
slot0_0.REPLACE = 2

slot0_0.getUIName = function(slot0)
	return "EquipmentSkinInfoUI"
end

slot0_0.setShip = function(slot0, slot1)
	slot0.shipVO = slot1
end

slot0_0.init = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.displayPanel = slot0._tf:Find("display")

	setActive(slot0.displayPanel, false)

	slot0.displayActions = slot0.displayPanel:Find("actions")
	slot0.skinViewOnShipTF = slot0._tf:Find("replace/equipment_on_ship")
	slot0.skinViewTF = slot0._tf:Find("replace/equipment")
	slot0.replacePanel = slot0._tf:Find("replace")

	setActive(slot0.replacePanel, false)
end

slot0_0.didEnter = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1._tf:Find("display/top/btnBack"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.replacePanel:Find("actions/cancel_button"), function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.replacePanel:Find("actions/action_button_2"), function ()
		if not slot0_1.contextData.oldShipInfo then
			slot0_1:emit(EquipmentSkinMediator.ON_EQUIP)
		else
			slot0_1:emit(EquipmentSkinMediator.ON_EQUIP_FORM_SHIP)
		end
	end, SFX_PANEL)

	slot1 = slot0_1.contextData.mode
	slot1 = slot1 or slot0_0.DISPLAY

	if slot1 == slot0_0.REPLACE and slot0_1.shipVO then
		slot0_1:initReplace()
	elseif slot1 == slot0_0.DISPLAY then
		slot0_1:initDisplay()
	end
end

slot0_0.initDisplay = function(slot0_1)
	setActive(slot0_1.displayPanel, true)
	setActive(slot0_1.replacePanel, false)

	if slot0_1.shipVO then
		slot0_1:initDisplay4Ship()
	else
		eachChild(slot0_1.displayActions, function (slot0)
			local slot1
			slot1 = slot0.gameObject.name == "confirm"

			setActive(slot0, slot1)

			if slot1 then
				onButton(slot0_1, slot0, function ()
					slot0_1:emit(slot0_0.ON_CLOSE)
				end, SFX_PANEL)
			end
		end)
	end

	slot0_1:updateSkinView(slot0_1.displayPanel, slot0_1.contextData.skinId)
end

slot0_0.initDisplay4Ship = function(slot0_1)
	eachChild(slot0_1.displayActions, function (slot0)
		local slot1_2
		slot1_2 = slot0.gameObject.name

		setActive(slot0, slot1_2 ~= "confirm")
		onButton(slot0_1, slot0, function ()
			if slot1_2 == "unload" then
				slot0_1:emit(EquipmentSkinMediator.ON_UNEQUIP)
			elseif slot1_2 == "replace" then
				slot0_1:emit(EquipmentSkinMediator.ON_SELECT)
			end
		end, SFX_PANEL)
	end)
end

slot0_0.initReplace = function(slot0)
	local slot3
	setActive(slot0.displayPanel, false)
	setActive(slot0.replacePanel, true)

	slot3 = slot0.contextData.skinId

	slot0:updateSkinView(slot0.skinViewOnShipTF, slot0.shipVO:getEquipSkin(slot0.contextData.pos) or 0)

	if slot0.contextData.oldShipInfo then
		slot0:updateSkinView(slot0.skinViewTF, slot3, slot0.contextData.oldShipInfo)
	else
		slot0:updateSkinView(slot0.skinViewTF, slot3)
	end
end

slot0_0.updateSkinView = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5, slot6, slot7, slot9, slot11, slot12, slot13
	slot4 = slot2_1 ~= 0
	slot5 = slot1:Find("empty")
	slot6 = slot1:Find("info")

	if slot5 then
		setActive(slot5, not slot4)
	end

	setActive(slot6, slot4)

	slot1:GetComponent(typeof(Image)).enabled = slot4

	if slot4 then
		slot7 = pg.equip_skin_template[slot2_1]

		assert(slot7, "miss config equip_skin_template >> " .. slot2_1)

		slot9 = slot1:Find("info/display_panel/desc"):GetComponent(typeof(Text))
		slot1:Find("info/display_panel/name_container/name"):GetComponent(typeof(Text)).text = slot7.name
		slot9.text = slot7.desc

		setScrollText(slot1:Find("info/display_panel/equip_type/mask/Text"), table.concat(_.map(slot7.equip_type, function (slot0)
			return EquipType.Type2Name2(slot0)
		end), ","))

		slot11 = slot1:Find("info/play_btn")

		setActive(slot11, true)
		onButton(slot0_1, slot11, function ()
			slot0_1:emit(EquipmentSkinMediator.ON_PREVIEW, slot2_1)
		end, SFX_PANEL)

		slot13 = slot1:Find("info/equip")

		updateDrop(slot13, Drop.New({
			type = DROP_TYPE_EQUIPMENT_SKIN,
			id = slot2_1
		}))

		slot12 = slot1:Find("info/head")

		if slot12 then
			setActive(slot12, slot3)

			if slot3 then
				assert(slot3.id, "old ship id is nil")
				assert(slot3.pos, "old ship pos is nil")

				slot13 = getProxy(BayProxy):getShipById(slot3.id)

				if slot13 then
					setImageSprite(slot12:Find("Image"), LoadSprite("qicon/" .. slot13:getPainting()))
				end
			end
		end
	end
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.UIMain)
end

return slot0_0
