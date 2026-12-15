local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("ResolveEquipmentLayer", import("..base.BaseUI"))
slot1_0 = "resolve_equipment_option_all"
slot2_0 = {
	SR = "SR",
	SSR = "SSR",
	ALL = "ALL",
	R = "R",
	N = "N"
}
slot3_0 = {
	N = "N",
	SR = "SR",
	SSR = "SSR",
	R = "R"
}
slot4_0 = {
	[slot2_0.N] = {
		1,
		2
	},
	[slot2_0.R] = {
		3
	},
	[slot2_0.SR] = {
		4
	},
	[slot2_0.SSR] = {
		5
	},
	[slot2_0.ALL] = {
		1,
		2,
		3,
		4,
		5
	}
}
slot5_0 = {
	ALL = 3,
	PART = 2,
	NONE = 1,
	GREY = 0
}

slot0_0.getUIName = function(slot0)
	return "ResolveEquipmentUI"
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setEquipments = function(slot0, slot1)
	slot0.equipmentVOs = slot1

	slot0:setEquipmentByIds(slot1)
end

slot0_0.setEquipmentByIds = function(slot0, slot1)
	slot0.equipmentVOByIds = {}

	for slot5, slot6 in ipairs(slot1) do
		slot0.equipmentVOByIds[slot6.id] = slot6
	end
end

slot0_0.init = function(slot0)
	slot0.mainPanel = slot0._tf:Find("main")

	setActive(slot0.mainPanel, true)
	setText(slot0.mainPanel:Find("top/title_list/infomation/title"), i18n("title_info"))
	setText(slot0.mainPanel:Find("title/Text"), i18n("resolve_equip_tip"))

	slot0.viewRect = slot0._tf:Find("main/frame/view"):GetComponent("LScrollRect")
	slot0.backBtn = slot0._tf:Find("main/top/btnBack")
	slot0.cancelBtn = slot0._tf:Find("main/cancel_btn")

	setText(slot0.cancelBtn:Find("Image"), i18n("text_cancel"))

	slot0.okBtn = slot0._tf:Find("main/ok_btn")

	setText(slot0.okBtn:Find("Image"), i18n("text_confirm"))
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.selectedIds = {}
	slot0.selectOptions = slot0._tf:Find("main/options")

	setText(slot0.selectOptions:Find("ALL/Label"), i18n("word_equipment_all"))

	slot0.optionStatus = {}
	slot0.destroyConfirm = slot0._tf:Find("destroy_confirm")
	slot0.destroyBonusList = slot0.destroyConfirm:Find("got/scrollview/list")
	slot0.destroyBonusItem = slot0.destroyConfirm:Find("got/scrollview/item")

	setActive(slot0.destroyConfirm, false)
	setActive(slot0.destroyBonusItem, false)
	setText(slot0.destroyConfirm:Find("got/title"), i18n("resolve_equip_title"))
	setText(slot0.destroyConfirm:Find("actions/cancel_button/Image"), i18n("text_cancel"))
	setText(slot0.destroyConfirm:Find("actions/destroy_button/Image"), i18n("text_confirm"))

	slot0.equipDestroyConfirmWindow = EquipDestoryConfirmWindow.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:initEquipments()
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:SureExit()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:SureExit()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.okBtn, function ()
		local slot0
		slot0 = {}

		if underscore.any(slot0_1.selectedIds, function (slot0)
			local slot1
			slot1 = slot0_1.equipmentVOByIds[slot0[1]]

			return slot1:getConfig("rarity") >= 4 or slot1:getConfig("level") > 1
		end) then
			table.insert(slot0, function (slot0)
				local slot1
				slot1 = slot0_1.equipDestroyConfirmWindow

				slot1:Load()

				slot1 = slot0_1.equipDestroyConfirmWindow

				slot1:ActionInvoke("Show", underscore.map(slot0_1.selectedIds, function (slot0)
					return setmetatable({
						count = slot0[2]
					}, {
						__index = slot0_1.equipmentVOByIds[slot0[1]]
					})
				end), slot0)
			end)
		end

		seriesAsync(slot0, function ()
			if #slot0_1.selectedIds <= 0 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("err_resloveequip_nochoice"))

				return
			end

			setActive(slot0_1.mainPanel, false)
			setActive(slot0_1.destroyConfirm, true)
			slot0_1:displayDestroyBonus()
		end)
	end, SFX_CONFIRM)
	onButton(slot0_1, findTF(slot0_1.destroyConfirm, "actions/cancel_button"), function ()
		setActive(slot0_1.destroyConfirm, false)
		setActive(slot0_1.mainPanel, true)
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1.destroyConfirm, slot0_1._tf)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.destroyConfirm, "actions/destroy_button"), function ()
		seriesAsync({}, function ()
			slot0_1:emit(ResolveEquipmentMediator.ON_RESOLVE, slot0_1.selectedIds)
		end)
	end, SFX_UI_EQUIPMENT_RESOLVE)
	eachChild(slot0_1.selectOptions, function (slot0_2)
		onButton(slot0_1, slot0_2, function ()
			local slot0, slot2_3
			slot0 = slot0_2.name
			slot2_3 = slot4_0[slot0]

			switch(slot0_1.optionStatus[slot0], {
				[slot5_0.GREY] = function ()
				end,
				[slot5_0.NONE] = function ()
					slot0_1:selAllEquipsByRaritys(slot2_3)
				end,
				[slot5_0.PART] = function ()
					slot0_1:unselAllEquipsByRaritys(slot2_3)
				end,
				[slot5_0.ALL] = function ()
					slot0_1:unselAllEquipsByRaritys(slot2_3)
				end
			})
		end, SFX_CANCEL)
	end)
end

slot0_0.HideDestroyCondirm = function(slot0)
	setActive(slot0.destroyConfirm, false)
end

slot0_0.OnResolveEquipDone = function(slot0_1)
	local slot1, slot2, slot6, slot8, slot9
	for slot4, slot5 in pairs(slot3_0) do
		slot6 = slot0_1.optionStatus[slot5]

		if slot6 == slot5_0.ALL then
			slot0_1:SetLocalDataByOption(slot5, 1)
		elseif slot6 == slot5_0.NONE then
			slot0_1:SetLocalDataByOption(slot5, 0)
		end
	end

	if slot0_1.optionStatus[slot2_0.ALL] == slot5_0.ALL then
		slot0_1:emit(slot0_0.ON_CLOSE)
	else
		setActive(slot0_1.mainPanel, true)

		slot1 = function(slot0)
			for slot4, slot5 in ipairs(slot0_1.selectedIds) do
				if slot5[1] == slot0 then
					return slot5[2]
				end
			end

			return 0
		end

		slot2 = {}

		for slot6, slot7 in ipairs(slot0_1.equipmentVOs) do
			slot8 = Clone(slot7)
			slot9 = slot7.count - slot1(slot7.id)

			if slot9 > 0 then
				slot8.count = slot9

				table.insert(slot2, slot8)
			end
		end

		slot0_1:setEquipments(slot2)
		slot0_1.viewRect:SetTotalCount(#slot0_1.equipmentVOs, -1)
		slot0_1:selectedLocalRecordEquipment()
	end
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if isActive(slot0.destroyConfirm) then
		triggerButton(findTF(slot0.destroyConfirm, "actions/cancel_button"))
	elseif slot0.equipDestroyConfirmWindow:isShowing() then
		slot0.equipDestroyConfirmWindow:Hide()
	else
		triggerButton(slot0.cancelBtn)
	end
end

slot0_0.selectedLocalRecordEquipment = function(slot0)
	slot0.selectedIds = {}

	for slot4, slot5 in pairs(slot3_0) do
		if slot0:GetLocalDataByOption(slot5) == 1 then
			slot0:selAllEquipsByRaritys(slot4_0[slot5])
		end
	end

	slot0:updateSelected()
end

slot0_0.GetLocalDataByOption = function(slot0, slot1)
	local slot2
	slot2 = slot0.player.id .. slot1_0 .. slot1

	if (slot1 == slot2_0.N or slot1 == slot2_0.R) and not PlayerPrefs.HasKey(slot2) then
		slot0:SetLocalDataByOption(slot1, 1)
	end

	return PlayerPrefs.GetInt(slot0.player.id .. slot1_0 .. slot1, 0)
end

slot0_0.SetLocalDataByOption = function(slot0, slot1, slot2)
	PlayerPrefs.SetInt(slot0.player.id .. slot1_0 .. slot1, slot2)
	PlayerPrefs.Save()
end

slot0_0.selAllEquipsByRaritys = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.equipmentVOs) do
		if table.contains(slot1, slot6:getConfig("rarity")) then
			slot0:selectEquip(slot6, slot6.count)
		end
	end

	slot0:updateSelected()
end

slot0_0.unselAllEquipsByRaritys = function(slot0_1, slot1_1)
	slot0_1.selectedIds = underscore.select(slot0_1.selectedIds, function (slot0)
		return not table.contains(slot1_1, slot0_1.equipmentVOByIds[slot0[1]]:getConfig("rarity"))
	end)

	slot0_1:updateSelected()
end

slot0_0.displayDestroyBonus = function(slot0_1)
	local slot1, slot2, slot7, slot9, slot11, slot12, slot16, slot8_1
	slot1 = {}
	slot2 = 0

	for slot6, slot7 in ipairs(slot0_1.selectedIds) do
		if Equipment.CanInBag(slot7[1]) then
			slot8_1 = Equipment.getConfigData(slot7[1])
			slot9 = slot8_1.destory_item or {}
			slot2 = slot2 + (slot8_1.destory_gold or 0) * slot7[2]

			for slot14, slot15 in ipairs(slot9) do
				slot16 = false

				for slot20, slot21 in ipairs(slot1) do
					if slot15[1] == slot1[slot20].id then
						slot1[slot20].count = slot1[slot20].count + slot15[2] * slot7[2]
						slot16 = true

						break
					end
				end

				if not slot16 then
					table.insert(slot1, {
						type = DROP_TYPE_ITEM,
						id = slot15[1],
						count = slot15[2] * slot7[2]
					})
				end
			end
		end
	end

	if slot2 > 0 then
		table.insert(slot1, {
			id = 1,
			type = DROP_TYPE_RESOURCE,
			count = slot2
		})
	end

	for slot6 = #slot1, slot0_1.destroyBonusList.childCount - 1 do
		Destroy(slot0_1.destroyBonusList:GetChild(slot6))
	end

	for slot6 = slot0_1.destroyBonusList.childCount, #slot1 - 1 do
		cloneTplTo(slot0_1.destroyBonusItem, slot0_1.destroyBonusList)
	end

	for slot6 = 1, #slot1 do
		slot7 = slot0_1.destroyBonusList:GetChild(slot6 - 1)
		slot8_1 = slot1[slot6]

		if slot8_1.type == DROP_TYPE_SHIP then
			slot0_1.hasShip = true
		end

		slot9 = slot7:Find("icon_bg/icon/icon")
		GetComponent(slot7:Find("icon_bg/icon"), typeof(Image)).enabled = true

		if not IsNil(slot9) then
			setActive(slot9, false)
		end

		updateDrop(slot7, slot8_1)

		slot11, slot12 = contentWrap(slot8_1:getConfig("name"), 10, 2)

		if slot11 then
			slot12 = slot12 .. "..."
		end

		setText(slot7:Find("name"), slot12)
		onButton(slot0_1, slot7, function ()
			if slot8_1.type == DROP_TYPE_RESOURCE or slot8_1.type == DROP_TYPE_ITEM then
				slot0_1:emit(slot0_0.ON_ITEM, slot8_1:getConfig("id"))
			elseif slot8_1.type == DROP_TYPE_EQUIP then
				slot0_1:emit(slot0_0.ON_EQUIPMENT, {
					equipmentId = slot8_1:getConfig("id"),
					type = EquipmentInfoMediator.TYPE_DISPLAY
				})
			end
		end, SFX_PANEL)
	end
end

slot0_0.initEquipments = function(slot0_1)
	slot0_1.viewRect.onInitItem = function(slot0)
		slot0_1:onInitItem(slot0)
	end

	slot0_1.viewRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end

	slot0_1.viewRect.onStart = function()
		slot0_1:selectedLocalRecordEquipment()
	end

	slot0_1.cards = {}

	slot0_1:filterEquipments()
end

slot0_0.filterEquipments = function(slot0)
	slot0:setEquipments(underscore.select(slot0.equipmentVOs, function (slot0)
		return not slot0:isImportance()
	end))
	table.sort(slot0.equipmentVOs, CompareFuncs({
		function (slot0)
			return -slot0:getConfig("rarity")
		end,
		function (slot0)
			return slot0.id
		end
	}))
	slot0.viewRect:SetTotalCount(#slot0.equipmentVOs, -1)
end

slot0_0.onInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = EquipmentItem.New(slot1)

	onButton(slot0_1, slot2_1.go, function ()
		slot0_1:selectEquip(slot2_1.equipmentVO, slot2_1.equipmentVO.count)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.reduceBtn, function ()
		slot0_1:selectEquip(slot2_1.equipmentVO, 1)
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:onInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:update(slot0.equipmentVOs[slot1 + 1], true)

	slot5 = false
	slot6 = 0

	for slot10, slot11 in pairs(slot0.selectedIds) do
		if slot3.equipmentVO.id == slot11[1] then
			slot5 = true
			slot6 = slot11[2]

			break
		end
	end

	slot3:updateSelected(slot5, slot6)
end

slot0_0.isSelectedAll = function(slot0)
	for slot4, slot5 in pairs(slot0.equipmentVOByIds) do
		slot6 = false

		for slot10, slot11 in pairs(slot0.selectedIds) do
			if slot11[1] == slot5.id and slot5.count == slot11[2] then
				slot6 = true
			end
		end

		if slot6 == false then
			return false
		end
	end

	return true
end

slot0_0.selectEquip = function(slot0, slot1, slot2)
	local slot4, slot5
	if not slot0:checkDestroyGold(slot1, slot2) then
		return
	end

	if slot1:isImportance() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("retire_importantequipment_tips"))

		return
	end

	slot3 = false
	slot4 = nil
	slot5 = 0

	for slot9, slot10 in pairs(slot0.selectedIds) do
		if slot10[1] == slot1.id then
			slot3 = true
			slot4 = slot9
			slot5 = slot10[2]

			break
		end
	end

	if not slot3 then
		table.insert(slot0.selectedIds, {
			slot1.id,
			slot2
		})
	elseif slot5 - slot2 > 0 then
		slot0.selectedIds[slot4][2] = slot5 - slot2
	else
		table.remove(slot0.selectedIds, slot4)
	end

	slot0:updateSelected()
end

slot0_0.updateSelected = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		if slot5.equipmentVO then
			slot6 = false
			slot7 = 0

			for slot11, slot12 in pairs(slot0.selectedIds) do
				if slot5.equipmentVO.id == slot12[1] then
					slot6 = true
					slot7 = slot12[2]

					break
				end
			end

			slot5:updateSelected(slot6, slot7)
		end
	end

	slot0:updateOptionsStatus()
end

slot0_0.updateOptionsStatus = function(slot0)
	local slot6, slot7
	slot0.optionStatus = {}

	for slot4, slot5 in pairs(slot2_0) do
		slot6 = slot0.selectOptions:Find(slot5)
		slot7 = slot0:GetOptionStatus(slot5)
		slot0.optionStatus[slot5] = slot7

		setGray(slot6, slot7 == slot5_0.GREY, true)

		GetOrAddComponent(slot6, "CanvasGroup").alpha = slot7 == slot5_0.GREY and 0.4 or 1

		setActive(slot6:Find("Background/Checkmark"), slot7 == slot5_0.ALL)
		setActive(slot6:Find("Background/Part"), slot7 == slot5_0.PART)
	end
end

slot0_0.GetOptionStatus = function(slot0_1, slot1)
	local slot4
	if slot1 == slot2_0.ALL then
		if #slot0_1.selectedIds == 0 then
			return slot5_0.NONE
		elseif slot0_1:isSelectedAll() then
			return slot5_0.ALL
		else
			return slot5_0.PART
		end
	else
		local slot2_1
		slot2_1 = slot4_0[slot1]

		if not underscore.any(slot0_1.equipmentVOs, function (slot0)
			return table.contains(slot2_1, slot0:getConfig("rarity"))
		end) then
			return slot5_0.GREY
		end

		slot4 = underscore.any(slot0_1.selectedIds, function (slot0)
			return table.contains(slot2_1, slot0_1.equipmentVOByIds[slot0[1]]:getConfig("rarity"))
		end)

		return slot0_1:isSelectedAllRaritys(slot2_1) and slot5_0.ALL or slot4 and slot5_0.PART or slot5_0.NONE
	end
end

slot0_0.isSelectedAllRaritys = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.equipmentVOByIds) do
		if table.contains(slot1, slot6:getConfig("rarity")) then
			slot8 = false

			for slot12, slot13 in pairs(slot0.selectedIds) do
				if slot13[1] == slot6.id and slot6.count == slot13[2] then
					slot8 = true
				end
			end

			if slot8 == false then
				return false
			end
		end
	end

	return true
end

slot0_0.checkDestroyGold = function(slot0, slot1, slot2)
	local slot3
	slot3 = 0
	slot4 = false

	for slot8, slot9 in pairs(slot0.selectedIds) do
		slot10 = slot9[2]

		if Equipment.CanInBag(slot9[1]) then
			slot3 = slot3 + (Equipment.getConfigData(slot9[1]).destory_gold or 0) * slot10
		end

		if slot1 and slot9[1] == slot1.configId then
			slot4 = true
		end
	end

	if not slot4 and slot1 and slot2 > 0 then
		slot3 = slot3 + (slot1:getConfig("destory_gold") or 0) * slot2
	end

	if slot0.player:GoldMax(slot3) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title") .. i18n("resource_max_tip_destroy"))

		return false
	end

	return true
end

slot0_0.SureExit = function(slot0_1)
	local slot1
	slot1 = pg.MsgboxMgr.GetInstance()

	slot1:ShowMsgBox({
		content = i18n("sure_exit_resolve_equip"),
		onYes = function ()
			slot0_1:emit(slot0_0.ON_CLOSE)
		end
	})
end

slot0_0.willExit = function(slot0)
	slot0.equipDestroyConfirmWindow:Destroy()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance().UIMain)
end

return slot0_0
