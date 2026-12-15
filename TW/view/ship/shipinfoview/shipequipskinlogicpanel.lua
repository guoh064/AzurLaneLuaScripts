local slot0, slot1_0
slot0 = class("ShipEquipSkinLogicPanel", import("...base.BasePanel"))
slot1_0 = 0.2

slot0.init = function(slot0)
	local slot5
	slot0.equipmentTFs = {
		slot0._tf:Find("equipment_r/skin/equipment_r1"),
		slot0._tf:Find("equipment_r/skin/equipment_r2"),
		slot0._tf:Find("equipment_r/skin/equipment_r3"),
		slot0._tf:Find("equipment_l/skin/equipment_l1"),
		slot0._tf:Find("equipment_l/skin/equipment_l2")
	}
	slot4 = "equipment_l/equipment/equipment_l2"
	slot0.equipmentNormalTFs = {
		slot0._tf:Find("equipment_r/equipment/equipment_r1"),
		slot0._tf:Find("equipment_r/equipment/equipment_r2"),
		slot0._tf:Find("equipment_r/equipment/equipment_r3"),
		slot0._tf:Find("equipment_l/equipment/equipment_l1"),
		slot0._tf:Find(slot4)
	}
	slot0.spweaponNormalTF = slot0._tf:Find("equipment_b/equipment")
	slot0.equipmentR = slot0._tf:Find("equipment_r/equipment")
	slot0.equipmentL = slot0._tf:Find("equipment_l/equipment")
	slot0.skinR = slot0._tf:Find("equipment_r/skin")
	slot0.skinL = slot0._tf:Find("equipment_l/skin")
	slot0.infoPanel = slot0.equipmentTFs[1]:Find("info")
	slot0.inSkinPage = true

	for slot4 = 1, 3 do
		setText(findTF(slot0.skinR, "equipment_r" .. slot4 .. "/info/equip/info/unMatch/txt"), i18n("equipskin_typewrong"))
		setText(findTF(slot0.skinR, "equipment_r" .. slot4 .. "/info/equip/info/unMatch/forbid_en"), i18n("equipskin_typewrong_en"))
		setText(findTF(slot0.skinR, "equipment_r" .. slot4 .. "/info/equip/add/Text"), i18n("equipskin_add"))
		setText(findTF(slot0.skinR, "equipment_r" .. slot4 .. "/info/forbid"), i18n("equipskin_none"))
	end

	for slot4 = 1, 2 do
		slot5 = slot0.equipmentTFs[3 + slot4]

		if IsNil(slot5:Find("info")) then
			slot6 = cloneTplTo(slot0.infoPanel, slot5, "info")
		end

		setActive(findTF(slot0.skinL, "equipment_l" .. slot4 .. "/forbid"), false)
		setText(findTF(slot0.skinL, "equipment_l" .. slot4 .. "/info/equip/info/unMatch/txt"), i18n("equipskin_typewrong"))
		setText(findTF(slot0.skinL, "equipment_l" .. slot4 .. "/info/equip/info/unMatch/forbid_en"), i18n("equipskin_typewrong_en"))
		setText(findTF(slot0.skinL, "equipment_l" .. slot4 .. "/info/equip/add/Text"), i18n("equipskin_add"))
		setText(findTF(slot0.skinL, "equipment_l" .. slot4 .. "/info/forbid"), i18n("equipskin_none"))
	end

	for slot4 = 1, #slot0.equipmentNormalTFs do
		setText(findTF(slot0.equipmentNormalTFs[slot4], "empty/tip"), i18n("equip_add"))
	end

	setText(findTF(slot0.spweaponNormalTF, "empty/tip"), i18n("equip_add"))
end

slot0.setLabelResource = function(slot0, slot1)
	slot0.resource = slot1
end

slot0.doSwitchAnim = function(slot0, slot1)
	if slot0:isTweening() then
		return
	end

	slot0.inSkinPage = slot1

	slot0:doAnim(slot0.equipmentR, slot0.skinR)
	slot0:doAnim(slot0.equipmentL, slot0.skinL)
end

slot0.isTweening = function(slot0)
	if LeanTween.isTweening(go(slot0.equipmentR)) or LeanTween.isTweening(go(slot0.skinR)) or LeanTween.isTweening(go(slot0.equipmentL)) or LeanTween.isTweening(go(slot0.skinL)) then
		return true
	end

	return false
end

slot0.doAnim = function(slot0, slot1, slot2)
	local slot7, slot8, slot9, slot5_1, slot6_1
	slot5_1 = slot1:GetComponent(typeof(CanvasGroup))
	slot6_1 = slot2:GetComponent(typeof(CanvasGroup))

	LeanTween.moveLocal(go(slot1), slot2.localPosition, slot1_0)
	LeanTween.moveLocal(go(slot2), slot1.localPosition, slot1_0)

	slot7 = 0.8
	slot8 = 1

	if not slot0.inSkinPage then
		slot8 = 0.8
		slot7 = 1
	end

	LeanTween.value(go(slot1), slot7, slot8, slot1_0):setOnUpdate(System.Action_float(function (slot0)
		slot5_1.alpha = slot0
	end))
	LeanTween.value(go(slot2), slot8, slot7, slot1_0):setOnUpdate(System.Action_float(function (slot0)
		slot6_1.alpha = slot0
	end))

	slot6_1.blocksRaycasts = not slot0.inSkinPage
	slot5_1.blocksRaycasts = slot0.inSkinPage
	slot9 = slot0.inSkinPage
	slot9 = not slot9 and slot2 or slot1

	slot9:SetAsLastSibling()
end

slot0.updateAll = function(slot0, slot1)
	local slot7, slot8
	if slot1 then
		for slot5, slot6 in ipairs(slot0.equipmentTFs) do
			if not not table.contains(ShipEquipView.UNLOCK_EQUIPMENT_SKIN_POS, slot5) then
				slot0:updateEquipmentTF(slot1, slot5)
			end

			slot8 = slot6:Find("shadow")

			if slot8 then
				setActive(slot8, slot0.inSkinPage)
			end
		end

		for slot5, slot6 in ipairs(slot0.equipmentNormalTFs) do
			slot7 = slot6:Find("shadow")

			if slot7 then
				setActive(slot7, not slot0.inSkinPage)
			end
		end
	end
end

slot0.updateEquipmentTF = function(slot0, slot1, slot2)
	local slot3, slot6, slot11
	slot0.shipVO = slot1

	if slot1 then
		slot3 = slot0.equipmentTFs[slot2]

		removeOnButton(slot3)

		slot4 = slot1:getEquip(slot2)
		slot5 = slot1:getEquipSkin(slot2)
		slot6 = slot3:Find("info")

		if IsNil(slot6) then
			slot6 = cloneTplTo(slot0.infoPanel, slot3, "info")
		end

		slot3:Find("panel_title/type"):GetComponent(typeof(Text)).text = EquipType.LabelToName(EquipType.Types2Title(slot2, slot0.shipVO.configId))

		setActive(slot3:Find("unequip"), false)

		slot10 = slot1:getCanEquipSkin(slot2)

		setActive(slot6:Find("forbid"), not slot10)

		slot11 = slot6:Find("equip")

		setActive(slot11, slot10)

		if slot10 then
			slot0:updateEquipmentPanel(slot11, slot2)
		end
	end
end

slot0.updateEquipmentPanel = function(slot0_1, slot1, slot2_1)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	if not slot0_1.shipVO:getCanEquipSkin(slot2_1) then
		return
	end

	slot4 = slot0_1.shipVO:getEquipSkin(slot2_1) ~= 0
	slot5 = slot0_1.shipVO:getEquip(slot2_1)
	slot6 = slot0_1.shipVO:getEquipSkin(slot2_1)
	slot7 = false

	if slot6 ~= 0 then
		if slot5 then
			if not table.contains(pg.equip_skin_template[slot6].equip_type, slot5:getType()) then
				slot7 = true
			end
		else
			slot7 = true
		end
	end

	slot8 = slot1:Find("add")
	slot9 = slot1:Find("info")
	slot10 = slot9:Find("unMatch")
	slot11 = slot9:Find("desc")

	setActive(slot9, slot4)
	setActive(slot8, not slot4)
	setActive(slot10, slot7)
	setActive(slot11, not slot7)

	if slot4 then
		slot0_1:updateSkinInfo(slot9, slot6)
		onButton(slot0_1, slot0_1.equipmentTFs[slot2_1], function ()
			slot0_1:emit(ShipMainMediator.ON_SELECT_EQUIPMENT_SKIN, slot2_1)
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot8:Find("icon"), function ()
			slot0_1:emit(ShipMainMediator.ON_SELECT_EQUIPMENT_SKIN, slot2_1)
		end, SFX_PANEL)
	end
end

slot0.updateSkinInfo = function(slot0, slot1, slot2)
	local slot5
	slot3 = pg.equip_skin_template[slot2]

	assert(slot3, "miss config equip_skin_template >>" .. slot2)
	setText(slot1:Find("desc"), slot3.desc)
	setText(slot1:Find("cont/name_mask/name"), shortenString(slot3.name, 10))

	slot5 = slot1:Find("IconTpl")

	updateDrop(slot5, {
		type = DROP_TYPE_EQUIPMENT_SKIN,
		id = slot2
	})
end

return slot0
