local slot0_0
slot0_0 = class("ShipEquipView", import("...base.BaseSubView"))
slot0_0.UNLOCK_EQUIPMENT_SKIN_POS = {
	1,
	2,
	3,
	4,
	5
}

slot0_0.getUIName = function(slot0)
	return "ShipEquipView"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"ammo"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.OnInit = function(slot0)
	slot0:InitEquipment()
end

slot0_0.SetShareData = function(slot0, slot1)
	slot0.shareData = slot1
end

slot0_0.GetShipVO = function(slot0)
	if slot0.shareData and slot0.shareData.shipVO then
		return slot0.shareData.shipVO
	end

	return nil
end

slot0_0.UpdateUI = function(slot0)
	slot0:UpdateEquipments(slot0:GetShipVO())
end

slot0_0.InitEquipment = function(slot0)
	slot0.mainPanel = slot0._parentTf.parent
	slot0.equipRCon = slot0._parentTf:Find("equipment_r_container")
	slot0.equipLCon = slot0._parentTf:Find("equipment_l_container")
	slot0.equipBCon = slot0._parentTf:Find("equipment_b_container")
	slot0.equipmentR = slot0._tf:Find("equipment_r")
	slot0.equipmentL = slot0._tf:Find("equipment_l")
	slot0.equipmentB = slot0._tf:Find("equipment_b")
	slot0.equipmentR1 = slot0.equipmentR:Find("equipment/equipment_r1")
	slot0.equipmentR2 = slot0.equipmentR:Find("equipment/equipment_r2")
	slot0.equipmentR3 = slot0.equipmentR:Find("equipment/equipment_r3")
	slot0.equipmentL1 = slot0.equipmentL:Find("equipment/equipment_l1")
	slot0.equipmentL2 = slot0.equipmentL:Find("equipment/equipment_l2")
	slot0.equipSkinBtn = slot0.equipmentR:Find("equipment_skin_btn")
	slot0.equipmentB1 = slot0.equipmentB:Find("equipment")
	slot0.resource = slot0._tf:Find("resource")
	slot0.equipSkinLogicPanel = ShipEquipSkinLogicPanel.New(slot0._tf.gameObject)

	slot0.equipSkinLogicPanel:attach(slot0)

	slot1 = slot0.equipSkinLogicPanel

	slot1:setLabelResource(slot0.resource)
	setActive(slot0.equipSkinLogicPanel._go, true)
	setParent(slot0.equipmentR, slot0.equipRCon)
	setParent(slot0.equipmentL, slot0.equipLCon)
	setParent(slot0.equipmentB, slot0.equipBCon)
	setActive(slot0.equipmentR, true)
	setActive(slot0.equipmentL, true)
	setActive(slot0.equipmentB, true)
	setActive(slot0.equipSkinBtn, true)

	slot0.equipmentPanels = {
		slot0.equipmentR1,
		slot0.equipmentR2,
		slot0.equipmentR3,
		slot0.equipmentL1,
		slot0.equipmentL2
	}
	slot0.onSelected = false
end

slot0_0.InitEvent = function(slot0_1)
	onButton(slot0_1, slot0_1.equipSkinBtn, function ()
		local slot0, slot1
		slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot0_1:GetShipVO())

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(slot1)

			return
		end

		slot0_1:switch2EquipmentSkinPage()
	end)

	if slot0_1.contextData.isInEquipmentSkinPage then
		slot0_1.contextData.isInEquipmentSkinPage = nil

		triggerButton(slot0_1.equipSkinBtn)
	end
end

slot0_0.OnSelected = function(slot0, slot1)
	if slot1 then
		slot2 = {}
		slot3 = {}
		slot4 = {}

		slot5 = function(slot0, slot1_2)
			eachChild(slot0, function (slot0)
				table.insert(slot1_2, slot0)
			end)
		end

		slot5(slot0.equipmentR:Find("skin"), slot3)
		slot5(slot0.equipmentR:Find("equipment"), slot3)
		slot5(slot0.equipmentL:Find("skin"), slot2)
		slot5(slot0.equipmentL:Find("equipment"), slot2)
		slot5(slot0.equipmentB, slot4)
		table.insert(slot2, slot0.equipmentL:Find("equipment/equipment_l1"))
		slot0:OverlayPanel(slot0.equipRCon, {
			groupDelta = -1,
			pbList = slot3,
			overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
		})
		slot0:OverlayPanel(slot0.equipLCon, {
			groupDelta = -1,
			pbList = slot2,
			overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
		})
		slot0:OverlayPanel(slot0.equipBCon, {
			groupDelta = -1,
			pbList = slot4,
			overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
		})
	else
		slot0:UnOverlayPanel(slot0.equipRCon, slot0._parentTf)
		slot0:UnOverlayPanel(slot0.equipLCon, slot0._parentTf)
		slot0:UnOverlayPanel(slot0.equipBCon, slot0._parentTf)
	end

	slot0.onSelected = slot1
end

slot0_0.UpdateEquipments = function(slot0, slot1)
	local slot3
	slot2 = slot1:getActiveEquipments()

	for slot6, slot7 in ipairs(slot1.equipments) do
		slot0:UpdateEquipmentPanel(slot6, slot7, slot2[slot6])
	end

	if slot0.equipSkinLogicPanel then
		slot0.equipSkinLogicPanel:updateAll(slot1)
	end

	if slot0.contextData.openEquipUpgrade == true then
		slot0.contextData.openEquipUpgrade = false
		slot3 = 0

		for slot9, slot10 in ipairs(slot0:GetShipVO().equipments) do
			if slot10 then
				slot3 = slot3 + 1
			end
		end

		if slot3 > 0 then
			slot0:emit(ShipMainMediator.OPEN_EQUIP_UPGRADE, slot0:GetShipVO().id)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("fightfail_noequip"))
		end
	end

	setActive(slot0.equipmentB, slot1:IsSpweaponUnlock() and not LOCK_SP_WEAPON)
	slot0:UpdateSpWeaponPanel(slot1:GetSpWeapon())
end

slot0_0.UpdateEquipmentPanel = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot9, slot10, slot11, slot12, slot13, slot16, slot17, slot18, slot19, slot20, slot21, slot22, slot28, slot29, slot30, slot31, slot32, slot33, slot34, slot8_1
	slot4 = slot0_1.equipmentPanels[slot1_1]
	slot5 = findTF(slot4, "info")
	slot6 = findTF(slot4, "empty")
	slot7 = findTF(slot5, "efficiency")

	setActive(slot5, slot2)
	setActive(slot6, not slot2)

	slot8_1 = slot0_1:GetShipVO()
	slot9 = {}
	slot10 = {}
	slot11 = slot8_1:GetSpWeapon()

	if slot11 then
		for slot16, slot17 in ipairs(slot11:GetUpgradableSkillInfo()) do
			if slot17.unlock then
				table.insert(slot10, slot11:GetUpgradableSkillIds()[1][1])

				slot19 = ys.Battle.BattleDataFunction.GetBuffTemplate(slot17.skillId, slot17.lv)

				if slot19.shipInfoScene and slot19.shipInfoScene.equip then
					for slot23, slot24 in ipairs(slot19.shipInfoScene.equip) do
						table.insert(slot9, slot24)
					end
				end
			end
		end
	end

	for slot15, slot16 in pairs(slot8_1.skills) do
		if not table.contains(slot10, slot16.id) then
			slot17 = ys.Battle.BattleDataFunction.GetBuffTemplate(slot16.id, slot16.level)

			if slot17.shipInfoScene and slot17.shipInfoScene.equip then
				for slot21, slot22 in ipairs(slot17.shipInfoScene.equip) do
					table.insert(slot9, slot22)
				end
			end
		end
	end

	if slot11 and slot11:GetEffect() ~= 0 then
		slot13 = ys.Battle.BattleDataFunction.GetBuffTemplate(slot11:GetEffect(), 1)

		if slot13.shipInfoScene and slot13.shipInfoScene.equip then
			for slot17, slot18 in ipairs(slot13.shipInfoScene.equip) do
				table.insert(slot9, slot18)
			end
		end
	end

	slot12 = findTF(slot4, "panel_title/type")
	slot13 = findTF(slot4, "skin_icon")

	if slot13 then
		setActive(slot13, slot2 and slot2:hasSkin())
	end

	slot12:GetComponent(typeof(Text)).text = EquipType.LabelToName(EquipType.Types2Title(slot1_1, slot8_1.configId))

	if slot2 then
		setActive(slot7, not slot2:isDevice())

		if not slot2:isDevice() then
			slot16 = pg.ship_data_statistics[slot8_1.configId]
			slot17 = slot8_1:getEquipProficiencyByPos(slot1_1)
			slot18 = slot17 and slot17 * 100
			slot18 = slot18 or 0
			slot19 = false

			if not (slot8_1:getFlag("inWorld") and slot0_1.contextData.fromMediatorName == WorldMediator.__cname and WorldConst.FetchWorldShip(slot8_1.id):IsBroken()) then
				for slot24, slot25 in ipairs(slot9) do
					print(slot0_1:equipmentCheck(slot25), slot0_1.equipmentEnhance(slot25, slot2))

					if slot0_1:equipmentCheck(slot25) and slot0_1.equipmentEnhance(slot25, slot2) then
						slot18 = slot18 + slot25.number
						slot19 = true
					end
				end
			end

			if slot18 - calcFloor(slot18) > 1e-09 then
				slot18 = string.format("%.1f", slot18)
				GetComponent(findTF(slot7, "Text"), typeof(Text)).fontSize = 45
			else
				GetComponent(findTF(slot7, "Text"), typeof(Text)).fontSize = 50
			end

			setButtonText(slot7, slot19 and setColorStr(slot18 .. "%", COLOR_GREEN) or slot18 .. "%")
		end

		updateEquipment(slot5:Find("IconTpl"), slot2)

		slot17 = slot2:getConfig("name")

		if slot2:getConfig("ammo_icon")[1] then
			setActive(findTF(slot5, "cont/icon_ammo"), true)
			setImageSprite(findTF(slot5, "cont/icon_ammo"), GetSpriteFromAtlas("ammo", slot2:getConfig("ammo_icon")[1]))
		else
			setActive(findTF(slot5, "cont/icon_ammo"), false)
		end

		setScrollText(slot0_1.equipmentPanels[slot1_1]:Find("info/cont/name_mask/name"), slot17)

		slot18 = slot5:Find("attrs")

		eachChild(slot18, function (slot0)
			setActive(slot0, false)
		end)

		slot19 = underscore.filter(slot2:GetPropertiesInfo().attrs, function (slot0)
			return not slot0.type or slot0.type ~= AttributeType.AntiSiren
		end)
		slot20 = slot2:getConfig("skill_id")
		slot21 = slot20[1]
		slot21 = slot21 and slot20[1][1]

		if slot21 and true then
			slot22 = slot2:isDevice() and {
				1,
				2,
				5
			}

			if not slot22 then
				slot22 = {
					1,
					4,
					2,
					3
				}
			end
		end

		for slot26, slot27 in ipairs(slot22) do
			slot28 = slot18:Find("attr_" .. slot27)
			slot29 = findTF(slot28, "panel")
			slot30 = findTF(slot28, "lock")

			setActive(slot28, true)

			if slot27 == 5 then
				setText(slot29:Find("values/value"), "")

				slot31 = getSkillName(slot21)

				if PLATFORM_CODE == PLATFORM_US and string.len(slot31) > 15 then
					GetComponent(slot29:Find("values/value_1"), typeof(Text)).fontSize = 24
				end

				setText(slot29:Find("values/value_1"), getSkillName(slot21))
				setActive(slot30, false)
			elseif #slot19 > 0 then
				slot31 = table.remove(slot19, 1)

				if slot2:isAircraft() and slot31.type == AttributeType.CD then
					slot31 = slot8_1:getAircraftReloadCD()
				end

				slot32, slot33 = Equipment.GetInfoTrans(slot31, slot8_1)

				setText(slot29:Find("tag"), slot32)

				slot34 = string.split(tostring(slot33), "/")

				if #slot34 >= 2 then
					setText(slot29:Find("values/value"), slot34[1] .. "/")
					setText(slot29:Find("values/value_1"), slot34[2])
				else
					setText(slot29:Find("values/value"), slot33)
					setText(slot29:Find("values/value_1"), "")
				end

				setActive(slot30, false)
			else
				setText(slot29:Find("tag"), "")
				setText(slot29:Find("values/value"), "")
				setText(slot29:Find("values/value_1"), "")
				setActive(slot30, true)
			end
		end

		onButton(slot0_1, slot4, function ()
			slot0_1:emit(BaseUI.ON_EQUIPMENT, {
				type = EquipmentInfoMediator.TYPE_SHIP,
				shipId = slot8_1.id,
				pos = slot1_1
			})
		end, SFX_UI_DOCKYARD_EQUIPADD)
	else
		onButton(slot0_1, slot4, function ()
			local slot0, slot1
			if slot8_1 then
				slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot8_1)

				if not slot0 then
					pg.TipsMgr.GetInstance():ShowTips(slot1)

					return
				end

				slot0_1:emit(ShipMainMediator.ON_SELECT_EQUIPMENT, slot1_1)
			end
		end, SFX_UI_DOCKYARD_EQUIPADD)
	end
end

slot0_0.setEquipDescVisible = function(slot0, slot1)
	local slot6, slot8
	if not slot0.equipmentPanels then
		return
	end

	for slot5 = 1, #slot0.equipmentPanels do
		slot6 = slot0.equipmentPanels[slot5]

		if slot6 then
			slot8 = GetComponent(slot6:Find("info/cont/name_mask/name"), typeof(ScrollText))

			if slot8 then
				slot8:SetVisible(slot1)
			end
		end
	end
end

slot0_0.equipmentCheck = function(slot0, slot1)
	local slot2, slot3, slot4, slot7, slot8, slot9, slot10
	if not slot0:GetShipVO() then
		return false
	end

	slot2 = slot1.check_type
	slot3 = slot1.check_indexList
	slot4 = slot1.check_label

	if not slot2 and not slot3 and not slot4 then
		return true
	end

	slot5 = false
	slot6 = {}
	slot7 = Clone(slot0:GetShipVO().equipments)

	if slot3 then
		slot8 = #slot7

		while slot8 > 0 do
			if not table.contains(slot3, slot8) then
				table.remove(slot7, slot8)
			end

			slot8 = slot8 - 1
		end
	end

	if slot2 then
		slot8 = #slot7

		while slot8 > 0 do
			slot9 = slot7[slot8]

			if not slot9 or not table.contains(slot2, slot9:getConfig("type")) then
				table.remove(slot7, slot8)
			end

			slot8 = slot8 - 1
		end
	end

	if slot4 then
		slot8 = #slot7

		while slot8 > 0 do
			slot9 = slot7[slot8]

			if slot9 then
				slot10 = 1

				for slot14, slot15 in ipairs(slot4) do
					if not table.contains(slot9:getConfig("label"), slot15) then
						slot10 = slot10 * 0
					end
				end

				if slot10 == 0 then
					table.remove(slot7, slot8)
				end
			else
				table.remove(slot7, slot8)
			end

			slot8 = slot8 - 1
		end
	end

	return #slot7 > 0
end

slot0_0.equipmentEnhance = function(slot0, slot1)
	slot2 = 1
	slot3 = slot1:getConfig("label")

	if slot0.label then
		slot2 = 1

		for slot7, slot8 in ipairs(slot0.label) do
			if not table.contains(slot3, slot8) then
				slot2 = 0

				break
			end
		end
	end

	return slot2 == 1
end

slot0_0.UpdateSpWeaponPanel = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot7, slot10, slot11, slot12, slot14, slot15, slot5_1
	slot2 = slot0_1.equipmentB1
	slot3 = findTF(slot2, "info")
	slot4 = findTF(slot2, "empty")

	setActive(slot3, slot1_1)
	setActive(slot4, not slot1_1)

	slot5_1 = slot0_1:GetShipVO()

	assert(slot5_1)

	if slot1_1 then
		local slot8_1
		UpdateSpWeaponSlot(slot3, slot1_1, {
			20,
			20,
			20,
			20
		})

		slot6 = slot3:Find("attrs")

		eachChild(slot6, function (slot0)
			setActive(slot0, false)
		end)

		slot7 = underscore.filter(slot1_1:GetPropertiesInfo().attrs, function (slot0)
			return not slot0.type or slot0.type ~= AttributeType.AntiSiren
		end)

		for slot11 = 1, 2 do
			slot12 = slot6:GetChild(slot11 - 1)

			setActive(slot12, true)

			if #slot7 > 0 then
				slot14, slot15 = Equipment.GetInfoTrans(table.remove(slot7, 1), slot5_1)

				setText(slot12:Find("tag"), slot14)
				setText(slot12:Find("values/value"), slot15)
				setText(slot12:Find("values/value_1"), "")
			end
		end

		Canvas.ForceUpdateCanvases()

		slot8_1 = slot3:Find("cont");

		(function ()
			local slot0, slot1
			slot0 = slot8_1:GetChild(0)

			setText(slot0:Find("tag"), i18n("spweapon_ui_effect_tag"))

			slot1 = slot1_1:GetEffect()

			setActive(slot0, slot1 and slot1 > 0)

			if not slot1 or slot1 <= 0 then
				return
			end

			setScrollText(slot0:Find("value/Text"), getSkillName(slot1))
		end)()

		slot10 = function(slot0)
			local slot1
			slot1 = slot8_1:GetChild(1)

			setText(slot1:Find("tag"), i18n("spweapon_ui_skill_tag"))
			setActive(slot1, slot0 and slot0 > 0)

			if not slot0 or slot0 <= 0 then
				return
			end

			setScrollText(slot1:Find("value/Text"), getSkillName(slot0))
		end

		slot11 = slot1_1:GetActiveUpgradableSkillList(slot5_1)

		if #slot11 == 0 then
			setActive(slot8_1:GetChild(1), false)
		else
			slot10(slot11[1].mapSkillID)
		end

		onButton(slot0_1, slot2, function ()
			slot0_1:emit(BaseUI.ON_SPWEAPON, {
				type = SpWeaponInfoLayer.TYPE_SHIP,
				shipId = slot5_1.id
			})
		end, SFX_UI_DOCKYARD_EQUIPADD)

		return
	end

	onButton(slot0_1, slot2, function ()
		local slot0, slot1
		if slot5_1 then
			slot0, slot1 = ShipStatus.ShipStatusCheck("onModify", slot5_1)

			if not slot0 then
				pg.TipsMgr.GetInstance():ShowTips(slot1)

				return
			end

			slot0_1:emit(ShipMainMediator.ON_SELECT_SPWEAPON)
		end
	end, SFX_UI_DOCKYARD_EQUIPADD)
end

slot0_0.switch2EquipmentSkinPage = function(slot0)
	if slot0.equipSkinLogicPanel:isTweening() then
		return
	end

	slot0.equipSkinLogicPanel:doSwitchAnim(slot0.contextData.isInEquipmentSkinPage)

	slot0.contextData.isInEquipmentSkinPage = not slot0.contextData.isInEquipmentSkinPage

	setActive(slot0.equipSkinBtn:Find("unsel"), not slot0.contextData.isInEquipmentSkinPage)
	setActive(slot0.equipSkinBtn:Find("sel"), slot0.contextData.isInEquipmentSkinPage)
	slot0.equipSkinLogicPanel:updateAll(slot0:GetShipVO())
end

slot0_0.OnDestroy = function(slot0)
	setParent(slot0.equipmentR, slot0._tf)
	setParent(slot0.equipmentL, slot0._tf)
	setParent(slot0.equipmentB, slot0._tf)

	slot0.shareData = nil
end

return slot0_0
