slot0 = class("EquipmentItemTransformVer", import("view.equipment.EquipmentItem"))

slot0.update = function(slot0, slot1)
	local slot2, slot3, slot5, slot6, slot7, slot8, slot9
	setActive(slot0.equiped, false)
	setActive(slot0.unloadBtn, not slot1)
	setActive(slot0.bg, slot1)
	TweenItemAlphaAndWhite(slot0.go)

	if not slot1 then
		return
	end

	slot0.sourceVO = slot1

	updateDrop(slot0.bg, slot1)

	slot2 = slot1.template
	slot3 = slot0.bg

	if slot1.type == DROP_TYPE_EQUIP then
		setActive(findTF(slot3, "icon_bg/new"), slot2.new ~= 0)

		slot5 = findTF(slot3, "equip_flag")

		setActive(slot5, slot2.shipId)

		if slot2.shipId then
			setImageSprite(findTF(slot5, "Image"), LoadSprite("qicon/" .. getProxy(BayProxy):getShipById(slot2.shipId):getPainting()))
		end
	end

	findTF(slot3, "name"):GetComponent(typeof(Text)).text = shortenString(slot1:getConfig("name"), 5)

	if not IsNil(slot0.mask) then
		setActive(slot0.mask, slot2.mask)
	end

	slot5 = slot0.bg:Find("frameMask")

	setActive(slot5, false)

	if slot1.type == DROP_TYPE_ITEM then
		slot6 = findTF(slot0.bg, "icon_bg/count")

		if not IsNil(slot6) then
			slot7 = slot2.count
			slot8 = slot1.composeCfg.material_num
			slot9 = slot8 <= slot7

			setText(slot6, setColorStr(slot7 .. "/" .. slot8, slot9 and COLOR_WHITE or COLOR_RED))
			setActive(slot5, not slot9)
		end
	end
end

slot0.updateSelected = function(slot0, slot1)
	slot0.selected = slot1

	setActive(slot0.selectedMask, slot1)
end

return slot0
