local slot0, slot1_0
slot0 = class("EquipmentSkinPanel", import("..base.BasePanel"))
slot1_0 = 0.2

slot0.init = function(slot0)
	slot0.equipmentTFs = {
		slot0._tf:Find("equipment_r/skin/equipment_r1"),
		slot0._tf:Find("equipment_r/skin/equipment_r2"),
		slot0._tf:Find("equipment_r/skin/equipment_r3"),
		slot0._tf:Find("equipment_l/skin/equipment_l1"),
		slot0._tf:Find("equipment_l/skin/equipment_l2")
	}
	slot0.equipmentNormalTFs = {
		slot0._tf:Find("equipment_r/equipment/equipment_r1"),
		slot0._tf:Find("equipment_r/equipment/equipment_r2"),
		slot0._tf:Find("equipment_r/equipment/equipment_r3"),
		slot0._tf:Find("equipment_l/equipment/equipment_l1"),
		slot0._tf:Find("equipment_l/equipment/equipment_l2")
	}
	slot0.equipmentR = slot0._tf:Find("equipment_r/equipment")
	slot0.equipmentL = slot0._tf:Find("equipment_l/equipment")
	slot0.skinR = slot0._tf:Find("equipment_r/skin")
	slot0.skinL = slot0._tf:Find("equipment_l/skin")

	setActive(slot0.skinR, not LOCK_EQUIP_SKIN)
	setActive(slot0.skinL, not LOCK_EQUIP_SKIN)

	slot0.infoPanel = slot0.equipmentTFs[1]:Find("info")
	slot0.inSkinPage = true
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
	local slot5, slot7, slot8, slot9, slot6_1
	slot5 = slot1:GetComponent(typeof(CanvasGroup))
	slot6_1 = slot2:GetComponent(typeof(CanvasGroup))

	LeanTween.moveLocal(go(slot1), slot2.localPosition, slot1_0)
	LeanTween.moveLocal(go(slot2), slot1.localPosition, slot1_0)

	slot7 = 0.8
	slot8 = 1

	if not slot0.inSkinPage then
		slot8 = 0.8
		slot7 = 1
	end

	LeanTween.alphaCanvas(slot5, slot8, slot1_0):setFrom(slot7)
	LeanTween.value(go(slot2), slot8, slot7, slot1_0):setOnUpdate(System.Action_float(function (slot0)
		slot6_1.alpha = slot0
	end))

	slot6_1.blocksRaycasts = not slot0.inSkinPage
	slot5.blocksRaycasts = slot0.inSkinPage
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
	local slot3, slot4, slot5, slot10
	slot0.shipVO = slot1

	if slot1 then
		slot3 = slot0.equipmentTFs[slot2]

		removeOnButton(slot3)

		slot4 = slot1:getEquip(slot2)
		slot5 = slot3:Find("info")

		if IsNil(slot5) then
			slot5 = cloneTplTo(slot0.infoPanel, slot3, "info")
		end

		slot6 = slot3:Find("panel_title/type")
		slot6:GetComponent(typeof(Image)).sprite = slot0.resource:Find(EquipType.Types2Title(slot2, slot0.shipVO.configId)):GetComponent(typeof(Image)).sprite

		slot6:GetComponent(typeof(Image)):SetNativeSize()
		setActive(slot5, slot4)
		setActive(slot3:Find("unequip"), not slot4)

		if slot4 then
			slot9 = slot4:canEquipSkin()

			setActive(slot5:Find("forbid"), not slot9)

			slot10 = slot5:Find("equip")

			setActive(slot10, slot9)

			if slot9 then
				slot0:updateEquipmentPanel(slot10, slot2)
			end
		end
	end
end

slot0.updateEquipmentPanel = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7
	slot3 = slot0_1.shipVO:getEquip(slot2_1)
	slot4 = slot3.skinId
	slot5 = slot3:hasSkin()
	slot6 = slot1:Find("add")
	slot7 = slot1:Find("info")

	setActive(slot7, slot5)
	setActive(slot6, not slot5)

	if slot5 then
		slot0_1:updateSkinInfo(slot7, slot4)
		onButton(slot0_1, slot0_1.equipmentTFs[slot2_1], function ()
			slot0_1:emit(ShipMainMediator.ON_SELECT_EQUIPMENT_SKIN, slot2_1)
		end, SFX_PANEL)
	else
		onButton(slot0_1, slot6:Find("icon"), function ()
			slot0_1:emit(ShipMainMediator.ON_SELECT_EQUIPMENT_SKIN, slot2_1)
		end, SFX_PANEL)
	end
end

slot0.updateSkinInfo = function(slot0, slot1, slot2)
	local slot5
	slot3 = pg.equip_skin_template[slot2]

	assert(slot3, "miss config equip_skin_template >>" .. slot2)
	setText(slot1:Find("desc"), slot3.desc)
	setText(slot1:Find("cont/name_mask/name"), slot3.name)

	slot5 = slot1:Find("IconTpl")

	updateDrop(slot5, {
		type = DROP_TYPE_EQUIPMENT_SKIN,
		id = slot2
	})
end

return slot0
