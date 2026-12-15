local slot0_0, slot1_0, slot2_0
slot0_0 = class("EquipUpgradeLayer", import("..base.BaseUI"))
slot0_0.CHAT_DURATION_TIME = 0.3

slot0_0.getUIName = function(slot0)
	return "EquipUpgradeUI"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"weaponframes",
		"shiptype",
		"ui/iconcolorful"
	}

	table.insertto(slot1, slot0_0.super.getResource(slot0))

	return slot1
end

slot0_0.init = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf, {
		staticBlur = true
	})

	slot0.mainPanel = slot0._tf:Find("main")
	slot0.finishPanel = slot0._tf:Find("finish_panel")

	setActive(slot0.mainPanel, true)
	setActive(slot0.finishPanel, false)

	slot0.equipmentList = slot0.mainPanel:Find("panel/equipment_list")
	slot0.equipmentContain = slot0.equipmentList:Find("equipments")
	slot0.equipmentTpl = slot0:getTpl("equiptpl", slot0.equipmentContain)

	setActive(slot0.equipmentList, false)

	slot0.equipmentPanel = slot0.mainPanel:Find("panel/equipment_panel")
	slot0.materialPanel = slot0.mainPanel:Find("panel/material_panel")
	slot0.startBtn = slot0.materialPanel:Find("start_btn")
	slot0.overLimit = slot0.materialPanel:Find("materials/limit")

	setText(slot0.overLimit:Find("text"), i18n("equipment_upgrade_overlimit"))

	slot0.materialsContain = slot0.materialPanel:Find("materials/materials")

	setText(slot0.rtTogglesEmpty:Find("Text"), i18n("equip_enhancement_finish"))
	setText(slot0.rtPanelTitle, i18n("equip_enhancement_required"))
	setText(slot0.rtTitle, i18n("equip_enhancement_title"))
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnCancel, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	slot0_1:updateAll()
end

slot0_0.updateAll = function(slot0)
	setActive(slot0.equipmentList, slot0.contextData.shipVO)

	if slot0.contextData.shipVO then
		slot0:displayEquipments()

		if slot0.contextData.pos then
			triggerButton(slot0.equipmentTFs[slot0.contextData.pos])
		else
			triggerButton(slot0.equipmentContain:GetChild(0))
		end
	else
		slot0:updateEquipment()
		slot0:updateMaterials()
	end
end

slot0_0.displayEquipments = function(slot0_1)
	local slot7, slot8, slot1_1
	slot0_1.equipmentTFs = {}

	removeAllChildren(slot0_1.equipmentContain)

	slot1_1 = slot0_1.contextData.shipVO

	for slot5_1, slot6_1 in ipairs(slot1_1.equipments) do
		if slot6_1 then
			slot7 = cloneTplTo(slot0_1.equipmentTpl, slot0_1.equipmentContain)

			updateEquipment(slot7, slot6_1)

			slot8 = slot7:Find("tip")

			setActive(slot8, false)

			if slot0_1:isMaterialEnough(slot6_1) and slot6_1:getConfig("next") ~= 0 then
				setActive(slot8, true)
				blinkAni(slot8, 0.5)
			end

			onButton(slot0_1, slot7, function ()
				local slot0
				slot0 = slot0_1.contextData.pos

				if slot0 then
					setActive(slot0_1.equipmentTFs[slot0]:Find("selected"), false)
					setActive(slot0_1.equipmentTFs[slot0]:Find("tip"), slot0_1:isMaterialEnough(slot1_1:getEquip(slot0)) and slot1_1:getEquip(slot0):getConfig("next") ~= 0)
				end

				slot0_1.contextData.pos = slot5_1
				slot0_1.contextData.equipmentId = slot6_1.id
				slot0_1.contextData.equipmentVO = slot6_1
				slot0 = slot0_1.contextData.pos

				setActive(slot0_1.equipmentTFs[slot0]:Find("selected"), true)
				setActive(slot0_1.equipmentTFs[slot0]:Find("tip"), false)
				slot0_1:updateEquipment()
				slot0_1:updateMaterials()
			end, SFX_PANEL)

			slot0_1.equipmentTFs[slot5_1] = slot7
		end
	end
end

slot0_0.isMaterialEnough = function(slot0, slot1)
	local slot2
	slot2 = slot1:getConfig("trans_use_item")

	if not slot2 then
		return false
	end

	slot6 = function(slot0)
		slot1, slot2 = unpack(slot0)

		return Drop.New({
			type = DROP_TYPE_ITEM,
			id = slot1,
			count = slot2
		})
	end

	for slot6, slot7 in ipairs(underscore.map(slot2, slot6)) do
		if slot7:getOwnedCount() < slot7.count then
			return false
		end
	end

	return true
end

slot0_0.updateEquipment = function(slot0)
	local slot1, slot3
	slot1 = slot0.contextData.equipmentVO
	slot0.contextData.equipmentId = slot1.id

	changeToScrollText(slot0.equipmentPanel:Find("name_container"), slot1:getConfig("name"))
	setActive(findTF(slot0.equipmentPanel, "unique"), slot1:isUnique())
	updateEquipment(slot0.equipmentPanel:Find("equiptpl"), slot1)

	slot0.nextEquips = {}

	while slot1:getConfig("next") > 0 do
		table.insert(slot0.nextEquips, slot1:MigrateTo(slot1:getConfig("next")))
	end

	if #slot0.nextEquips == 0 then
		slot0.toggleEquips = nil
	else
		slot0.toggleEquips = {
			slot0.nextEquips[1]
		}

		if #slot0.nextEquips > 0 then
			slot2 = slot0.nextEquips[#slot0.nextEquips]
			slot3 = slot2:getConfig("level")

			for slot8, slot9 in ipairs(switch(slot2:getConfig("level") - 1, {
				[13] = function ()
					return {
						10,
						13
					}
				end,
				[11] = function ()
					return {
						10,
						11
					}
				end,
				[10] = function ()
					return {
						10
					}
				end,
				[7] = function ()
					return {
						6,
						7
					}
				end,
				[6] = function ()
					return {
						6
					}
				end,
				[3] = function ()
					return {
						3
					}
				end
			}, function ()
				return {}
			end)) do
				if #slot0.nextEquips > slot3 - 1 - slot9 then
					table.insert(slot0.toggleEquips, slot0.nextEquips[#slot0.nextEquips - (slot3 - 1 - slot9)])
				end
			end
		end
	end

	slot0:updateToggles()
end

slot0_0.updateToggles = function(slot0_1)
	setActive(slot0_1.rtToggles, tobool(slot0_1.toggleEquips))
	setActive(slot0_1.rtTogglesEmpty, not tobool(slot0_1.toggleEquips))

	if slot0_1.toggleEquips then
		UIItemList.StaticAlign(slot0_1.rtToggles, slot0_1.rtToggleTpl, #slot0_1.toggleEquips, function (slot0, slot1, slot2)
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				local slot3_2
				slot3_2 = slot0_1.toggleEquips[slot1]

				if slot1 == 1 then
					setText(slot2:Find("Text"), i18n("equip_enhancement_lv1"))
				else
					setText(slot2:Find("Text"), i18n("equip_enhancement_lvx", slot3_2:getConfig("level") - 1))
				end

				onToggle(slot0_1, slot2, function (slot0)
					if slot0 then
						slot0_1.targetEquip = slot3_2

						slot0_1:updateMaterials()
					end
				end, SFX_PANEL)
			end
		end)
		triggerToggle(slot0_1.rtToggles:GetChild(0), true)
	else
		slot0_1.targetEquip = nil

		slot0_1:updateMaterials()
	end
end

slot1_0 = function(slot0)
	slot0.sub = {
		_.detect(slot0.sub, function (slot0)
			return slot0.type == AttributeType.Damage
		end)
	}
end

slot2_0 = function(slot0)
	slot0.sub = {
		_.detect(slot0.sub, function (slot0)
			return slot0.type == AttributeType.Corrected
		end)
	}
end

slot0_0.updateAttrs = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot12, slot13
	slot4 = slot2:GetPropertiesInfo()

	for slot8 = 1, #slot4.weapon.sub do
		slot1_0(slot4.weapon.sub[slot8])
	end

	slot2_0(slot4.equipInfo)

	slot4.equipInfo.lock_open = true

	if slot3 then
		slot5 = slot3:GetPropertiesInfo()

		Equipment.InsertAttrsUpgrade(slot4.attrs, slot5.attrs)

		slot6 = slot2:GetSkill()
		slot7 = slot3:GetSkill()

		if checkExist(slot6, {
			"name"
		}) ~= checkExist(slot7, {
			"name"
		}) then
			slot8 = {
				lock_open = true,
				name = i18n("skill"),
				value = setColorStr(checkExist(slot6, {
					"name"
				}) or i18n("equip_info_25"), "#FFDE00FF"),
				sub = {
					{
						name = i18n("equip_info_26"),
						value = setColorStr(checkExist(slot7, {
							"name"
						}) or i18n("equip_info_25"), "#FFDE00FF")
					}
				}
			}

			table.insert(slot4.attrs, slot8)
		end

		if #slot5.weapon.sub > #slot4.weapon.sub then
			for slot11 = #slot4.weapon.sub, #slot5.weapon.sub do
				table.insert(slot4.weapon.sub, {
					name = i18n("equip_info_25"),
					sub = {}
				})
			end
		end

		for slot11 = #slot4.weapon.sub, 1, -1 do
			slot12 = slot4.weapon.sub[slot11]
			slot13 = slot5.weapon.sub[slot11]

			if slot13 then
				slot1_0(slot5.weapon.sub[slot11])
			else
				slot13 = {
					name = i18n("equip_info_25"),
					sub = {}
				}
			end

			if slot12.name ~= slot13.name then
				slot12.sub = {
					{
						name = i18n("equip_info_27"),
						value = slot13.name
					}
				}
			else
				Equipment.InsertAttrsUpgrade(slot12.sub, slot13.sub)
			end

			if #slot12.sub == 0 then
				table.remove(slot4.weapon.sub, slot11)

				if slot5.weapon.sub[slot11] then
					table.remove(slot5.weapon.sub, slot11)
				end
			end
		end

		slot2_0(slot5.equipInfo)
		Equipment.InsertAttrsUpgrade(slot4.equipInfo.sub, slot5.equipInfo.sub)
	end

	updateEquipUpgradeInfo(slot1, slot4, slot0.contextData.shipVO)
end

slot0_0.updateMaterials = function(slot0_1)
	local slot1, slot2, slot8, slot12, slot15, slot16, slot17, slot5_1, slot3_1, slot4_1, slot6_1, slot7_1, slot9_1
	slot1 = tobool(slot0_1.targetEquip)

	setActive(slot0_1.materialsContain, slot1)
	setActive(slot0_1.overLimit, not slot1)
	setButtonEnabled(slot0_1.startBtn, slot1)
	setTextAlpha(slot0_1.startBtn:Find("consume"), slot1 and 1 or 0.5)

	slot2 = slot0_1.contextData.equipmentVO

	slot0_1:updateAttrs(slot0_1.equipmentPanel:Find("view/content"), slot2, slot0_1.targetEquip)
	setText(slot0_1.rtLevel:Find("before"), i18n("equip_enhancement_lv"))
	setText(slot0_1.rtLevel:Find("before/number"), slot2:getConfig("level") - 1)
	setText(slot0_1.rtLevel:Find("after"), i18n("equip_enhancement_lv"))

	slot5_1 = slot0_1.targetEquip
	slot5_1 = slot5_1 or slot2

	setText(slot0_1.rtLevel:Find("after/number"), slot5_1:getConfig("level") - 1)
	setActive(slot0_1.rtLevel:Find("before"), slot1)
	setActive(slot0_1.rtLevel:Find("Image"), slot1)

	if not slot1 then
		setText(slot0_1.startBtn:Find("consume"), 0)

		return
	end

	slot3_1 = underscore.to_array(slot2:getConfig("trans_use_item") or {})
	slot4_1 = defaultValue(slot2:getConfig("trans_use_gold"), 0)

	for slot8, slot9_1 in ipairs(slot0_1.nextEquips) do
		if slot9_1 == slot0_1.targetEquip then
			break
		else
			table.insertto(slot3_1, slot9_1:getConfig("trans_use_item") or {})

			slot4_1 = slot4_1 + defaultValue(slot9_1:getConfig("trans_use_gold"), 0)
		end
	end

	slot3_1 = PlayerConst.MergeSameDrops(underscore.map(slot3_1, function (slot0)
		slot1, slot2 = unpack(slot0)

		return Drop.New({
			type = DROP_TYPE_ITEM,
			id = slot1,
			count = slot2
		})
	end))
	slot5_1 = true
	slot6_1 = nil
	slot7_1 = 0

	for slot11 = 1, 5 do
		local slot13_1
		slot12 = slot0_1.materialsContain:GetChild(slot11 - 1)
		slot13_1 = slot3_1[slot11]

		setActive(findTF(slot12, "off"), not slot13_1)
		setActive(findTF(slot12, "equiptpl"), slot13_1)

		if slot13_1 then
			local slot14_1
			slot14_1 = findTF(slot12, "equiptpl")

			updateItem(slot14_1, slot13_1:getSubClass())
			onButton(slot0_1, slot14_1, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot13_1)
			end, SFX_PANEL)

			slot15 = slot13_1:getOwnedCount()
			slot16 = slot14_1:Find("icon_bg/count")

			if slot15 < slot13_1.count then
				setText(slot16, setColorStr(slot15, COLOR_RED) .. "/" .. slot13_1.count)

				slot5_1 = false
				slot6_1 = slot13_1.id
			else
				setText(slot16, slot15 .. "/" .. slot13_1.count)
			end

			setActive(slot16, true)
			onButton(slot0_1, slot14_1:Find("click"), function ()
				setActive(slot14_1:Find("click"), false)

				slot7_1 = slot7_1 - 1
			end, SFX_PANEL)

			slot17 = slot13_1:getDropRarity() > 3

			setActive(slot14_1:Find("click"), slot17)

			slot7_1 = slot7_1 + (slot17 and 1 or 0)
		end
	end

	slot8 = Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = PlayerConst.ResGold,
		count = slot4_1
	})
	slot9_1 = slot8:getOwnedCount()

	if slot9_1 < slot8.count then
		setText(slot0_1.startBtn:Find("consume"), setColorStr(slot4_1, COLOR_RED))
	else
		setText(slot0_1.startBtn:Find("consume"), slot4_1)
	end

	onButton(slot0_1, slot0_1.startBtn, function ()
		local slot1
		if not slot5_1 then
			if not ItemTipPanel.ShowItemTipbyID(slot6_1) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ship_shipUpgradeLayer2_noMaterail"))
			end

			return
		end

		if slot7_1 > 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_upgrade_costcheck_error"))

			return
		end

		if slot9_1 < slot4_1 then
			slot1 = i18n("switch_to_shop_tip_2", i18n("word_gold"))

			GoShoppingMsgBox(slot1, ChargeScene.TYPE_ITEM, {
				{
					59001,
					slot4_1 - slot9_1,
					slot4_1
				}
			})

			return
		end

		slot0_1:emit(EquipUpgradeMediator.EQUIPMENT_UPGRDE, slot0_1.targetEquip, slot3_1, slot4_1)
	end, SFX_UI_DOCKYARD_REINFORCE)
end

slot0_0.upgradeFinish = function(slot0_1, slot1, slot2)
	setActive(slot0_1.mainPanel, false)
	setActive(slot0_1.finishPanel, true)
	onButton(slot0_1, slot0_1.finishPanel:Find("bg"), function ()
		setActive(slot0_1.mainPanel, true)
		setActive(slot0_1.finishPanel, false)
	end, SFX_CANCEL)
	changeToScrollText(slot0_1.finishPanel:Find("frame/equipment_panel/name_container"), slot2:getConfig("name"))
	setActive(findTF(slot0_1.finishPanel, "frame/equipment_panel/unique"), slot2:isUnique())
	updateEquipment(slot0_1.finishPanel:Find("frame/equipment_panel/equiptpl"), slot2)
	slot0_1:updateAttrs(slot0_1.finishPanel:Find("frame/equipment_panel/view/content"), slot1, slot2)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
