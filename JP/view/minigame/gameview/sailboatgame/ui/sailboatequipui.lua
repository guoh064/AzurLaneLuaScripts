local slot0, slot1_0
slot0 = class("SailBoatEquipUI")
slot1_0 = nil

slot0.Ctor = function(slot0_1, slot1, slot2)
	local slot8, slot9, slot6_1
	slot0_1._tf = slot1
	slot0_1._event = slot2
	slot1_0 = SailBoatGameVo
	slot0_1._equipUI = findTF(slot0_1._tf, "ui/equipUI")
	slot0_1.btnBack = findTF(slot0_1._equipUI, "back")
	slot0_1.btnBack1 = findTF(slot0_1._equipUI, "back_1")
	slot0_1.btnStart = findTF(slot0_1._equipUI, "btnStart")

	onButton(slot0_1._event, slot0_1.btnBack1, function ()
		slot0_1:show(false)
		slot0_1._event:emit(SailBoatGameView.BACK_MENU)
	end, SFX_CONFIRM)
	onButton(slot0_1._event, slot0_1.btnStart, function ()
		slot0_1._event:emit(SailBoatGameView.READY_START)
	end, SFX_CONFIRM)

	slot0_1.selectTpl = findTF(slot0_1._equipUI, "selectItem")
	slot0_1.equipTpl = findTF(slot0_1._equipUI, "equipItem")
	slot0_1.selectContent = findTF(slot0_1._equipUI, "select/ad/list")
	slot0_1.equipContent = findTF(slot0_1._equipUI, "equip/list")
	slot0_1.unEquipFlag = false
	slot0_1.baseHp = SailBoatGameConst.game_char[slot1_0.char_id].hp
	slot0_1.baseSpeed = SailBoatGameConst.game_char[slot1_0.char_id].speed.x
	slot0_1.speedTf = findTF(slot0_1._equipUI, "equip/speed")
	slot0_1.hpTf = findTF(slot0_1._equipUI, "equip/hp")
	slot0_1.btnUnEquip = findTF(slot0_1._equipUI, "btnUnEquip")

	slot6_1 = function()
		if slot0_1.curSelectItem then
			slot0_1.unEquipFlag = true
		else
			slot0_1.unEquipFlag = not slot0_1.unEquipFlag
		end

		if slot0_1.unEquipFlag then
			slot0_1.curSelectData = nil
			slot0_1.curSelectItem = nil
		end

		slot0_1:updateUI()
	end

	onButton(slot0_1._event, slot0_1.btnUnEquip, slot6_1)

	slot0_1.selects = {}

	for slot6_1 = 1, #SailBoatGameConst.equip_data do
		local slot7_1, slot8_1
		slot7_1 = SailBoatGameConst.equip_data[slot6_1]
		slot8_1 = tf(instantiate(slot0_1.selectTpl))

		onButton(slot0_1._event, slot8_1, function ()
			if slot0_1.curSelectItem == slot8_1 then
				slot0_1.curSelectItem = nil
				slot0_1.curSelectData = nil
			else
				slot0_1.curSelectItem = slot8_1
				slot0_1.curSelectData = slot7_1

				if slot0_1.unEquipFlag then
					slot0_1.unEquipFlag = false
				end
			end

			slot0_1:updateUI()
		end, SFX_CANCEL)

		slot9 = GetComponent(findTF(slot8_1, "icon"), typeof(Image))
		slot9.sprite = slot1_0.GetEquipIcon(slot7_1.icon)

		slot9:SetNativeSize()
		SetParent(slot8_1, slot0_1.selectContent)
		table.insert(slot0_1.selects, slot8_1)
	end

	slot0_1.equips = {}
	slot0_1.equipItems = {}

	for slot6_1 = 1, SailBoatGameConst.max_equip_count do
		table.insert(slot0_1.equips, 0)
	end

	for slot6_1 = 1, SailBoatGameConst.max_equip_count do
		local slot7_1_1
		slot7_1_1 = slot6_1
		slot8 = tf(instantiate(slot0_1.equipTpl))
		slot9 = slot0_1.equips[slot6_1]

		onButton(slot0_1._event, slot8, function ()
			local slot0
			slot0 = slot1_0.GetGameUseTimes()

			if slot1_0.GetGameTimes() > 0 then
				slot0 = slot0 + 1
			end

			if slot7_1_1 <= SailBoatGameConst.game_round[slot0].equip_count then
				if slot0_1.curSelectData then
					if not slot0_1:checkEquipAble(slot0_1.curSelectData.id) then
						return
					end

					slot0_1.equips[slot6_1] = slot0_1.curSelectData.id
				elseif slot0_1.unEquipFlag then
					slot0_1.equips[slot6_1] = 0
				end

				slot0_1:updateUI()
			end
		end, SFX_CANCEL)
		SetParent(slot8, slot0_1.equipContent)
		table.insert(slot0_1.equipItems, slot8)
	end

	slot0_1.descTf = findTF(slot0_1._equipUI, "desc")
	slot0_1.descTextTf = findTF(slot0_1._equipUI, "desc/bg/desc")
	slot0_1.curSelectItem = nil
	slot0_1.curSelectData = nil

	slot0_1:showUI()
	slot0_1:updateUI()
end

slot0.show = function(slot0, slot1)
	setActive(slot0._equipUI, slot1)
	slot0:showUI()
	slot0:updateUI()
end

slot0.showUI = function(slot0)
	local slot1
	slot1 = slot1_0.GetGameUseTimes()

	if slot1_0.GetGameTimes() > 0 then
		slot1 = slot1 + 1
	end

	slot0.roundEquipData = SailBoatGameConst.game_equip_round[slot1]

	for slot6 = 1, #slot0.selects do
		if slot0.roundEquipData[slot6][2] == 0 then
			setActive(slot0.selects[slot6], false)
		else
			setActive(slot0.selects[slot6], true)
		end
	end
end

slot0.checkEquipAble = function(slot0, slot1)
	local slot2, slot3, slot5, slot6
	slot2 = 0
	slot3 = slot1_0.GetGameUseTimes()

	if slot1_0.GetGameTimes() > 0 then
		slot3 = slot3 + 1
	end

	slot5 = SailBoatGameConst.game_equip_round[slot3]

	for slot9 = 1, #slot5 do
		if slot5[slot9][1] == slot1 then
			slot2 = slot5[slot9][2]
		end
	end

	if slot2 == 0 then
		return false, 0, 0
	end

	slot6 = 0

	for slot10 = 1, #slot0.equips do
		if slot0.equips[slot10] == slot1 then
			slot6 = slot6 + 1
		end
	end

	if slot2 <= slot6 then
		return false, slot6, slot2
	end

	return true, slot6, slot2
end

slot0.updateUI = function(slot0)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot13
	for slot4 = 1, #slot0.selects do
		slot5 = slot0.selects[slot4]

		setActive(findTF(slot5, "select"), slot0.curSelectItem == slot5)

		slot6, slot7, slot8 = slot0:checkEquipAble(slot4)

		setText(findTF(slot5, "amount"), slot8 - slot7)
	end

	setActive(slot0.descTf, slot0.curSelectItem ~= nil)

	if slot0.curSelectItem then
		slot0.descTf.anchoredPosition = slot0._equipUI:InverseTransformPoint(slot0.curSelectItem.position)

		setText(slot0.descTextTf, i18n(slot0.curSelectData.desc))
	end

	slot1 = slot1_0.GetGameUseTimes()

	if slot1_0.GetGameTimes() > 0 then
		slot1 = slot1 + 1
	end

	slot3 = SailBoatGameConst.game_round[slot1].equip_count

	for slot7 = 1, SailBoatGameConst.max_equip_count do
		slot8 = slot7
		slot9 = slot0.equips[slot7]
		slot10 = slot0.equipItems[slot7]

		setActive(findTF(slot10, "lock"), slot3 < slot7)
		setActive(findTF(slot10, "empty"), false)
		setActive(findTF(slot10, "bg"), false)
		setActive(findTF(slot10, "icon"), false)
		setActive(findTF(slot10, "unEquip"), false)
		setActive(findTF(slot10, "add"), false)
		setActive(findTF(slot10, "add_2"), false)

		slot11 = true

		if slot9 ~= 0 then
			slot13 = GetComponent(findTF(slot10, "icon"), typeof(Image))
			slot13.sprite = slot1_0.GetEquipIcon(SailBoatGameConst.equip_data[slot9].icon)

			slot13:SetNativeSize()
			setActive(findTF(slot10, "bg"), true)
			setActive(findTF(slot10, "icon"), true)

			if slot0.unEquipFlag then
				setActive(findTF(slot10, "unEquip"), true)
			end

			slot11 = false
		else
			setActive(findTF(slot10, "empty"), true)
		end

		if slot0.curSelectItem and slot7 <= slot3 then
			if slot11 then
				setActive(findTF(slot10, "add"), true)
			else
				setActive(findTF(slot10, "add_2"), true)
			end
		end
	end

	slot4 = slot0.baseHp
	slot5 = slot0.baseSpeed

	for slot9 = 1, #slot0.equips do
		slot10 = slot0.equips[slot9]

		if slot10 ~= 0 then
			slot11 = SailBoatGameConst.equip_data[slot10]
			slot4 = slot4 + slot11.hp
			slot5 = slot5 + slot11.speed
		end
	end

	setText(slot0.speedTf, tostring(slot5))
	setText(slot0.hpTf, tostring(slot4))

	slot1_0.equips = slot0.equips
end

return slot0
