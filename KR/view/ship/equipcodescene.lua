local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0
slot0_0 = class("EquipCodeScene", import("..base.BaseUI"))
slot0_0.optionsPath = {
	"adpter/frame/option"
}

slot0_0.getUIName = function(slot0)
	return "EquipCodeUI"
end

slot0_0.setEquipments = function(slot0, slot1, slot2)
	slot0.equips = slot1

	table.sort(slot0.equips, CompareFuncs(EquipmentSortCfg.sortFunc(EquipmentSortCfg.sort[1], false)))

	slot0.spWeapons = slot2

	table.sort(slot0.spWeapons, CompareFuncs(SpWeaponSortCfg.sortFunc(SpWeaponSortCfg.sort[1], false)))
end

slot0_0.setShip = function(slot0_1, slot1)
	local slot2_1
	slot0_1.shipVO = getProxy(BayProxy):getShipById(slot1)
	slot0_1.shipData = {}

	for slot5_1, slot6_1 in ipairs(slot0_1.shipVO:getAllEquipments()) do
		if not slot6_1 then
			slot0_1.shipData[slot5_1] = false
		else
			slot0_1.shipData[slot5_1] = underscore.detect(slot0_1.equips, function (slot0)
				return slot0.configId == slot6_1.configId and slot0.shipId == slot0_1.shipVO.id and slot0.shipPos == slot5_1
			end) or false
		end
	end

	slot2_1 = slot0_1.shipVO:GetSpWeapon()

	if not slot2_1 then
		slot0_1.shipData[6] = false
	else
		slot0_1.shipData[6] = underscore.detect(slot0_1.spWeapons, function (slot0)
			return slot0.configId == slot2_1.configId and slot0:GetShipId() == slot0_1.shipVO.id
		end) or false
	end
end

slot0_0.getEquipShipVO = function(slot0, slot1)
	local slot2
	slot2 = slot0.shipVO:clone()
	slot2.equipments = underscore.first(slot1, 5)
	slot2.spWeapon = slot1[6] or nil

	return slot2
end

slot1_0 = function(slot0, slot1, slot2)
	setActive(slot0:Find("IconTpl"), tobool(slot1))

	if slot1 then
		updateEquipment(slot0:Find("IconTpl"), slot1)
	end

	if slot0:Find("equip_flag") then
		setActive(slot0:Find("equip_flag"), slot2)

		if slot2 then
			setImageSprite(slot0:Find("equip_flag/Image"), LoadSprite("qicon/" .. slot2:getPainting()))
		end
	end
end

slot2_0 = function(slot0, slot1, slot2)
	setActive(slot0:Find("IconTpl"), tobool(slot1))

	if slot1 then
		updateSpWeapon(slot0:Find("IconTpl"), slot1)
	end

	if slot0:Find("equip_flag") then
		setActive(slot0:Find("equip_flag"), slot2)

		if slot2 then
			setImageSprite(slot0:Find("equip_flag/Image"), LoadSprite("qicon/" .. slot2:getPainting()))
		end
	end
end

slot3_0 = function(slot0, slot1, slot2)
	setActive(slot0:Find("Icon"), slot1)
	setActive(slot0:Find("IconShadow"), slot1)

	if slot1 then
		UpdateSpWeaponSlot(slot0, slot1)
	end

	if slot0:Find("equip_flag") then
		setActive(slot0:Find("equip_flag"), slot2)

		if slot2 then
			setImageSprite(slot0:Find("equip_flag/Image"), LoadSprite("qicon/" .. slot2:getPainting()))
		end
	end
end

slot4_0 = function(slot0, slot1, slot2)
	local slot3, slot5, slot11
	slot3 = slot0:Find("error")

	if not slot1 or not slot2 then
		setActive(slot3, false)
	elseif slot1.configId == slot2.configId then
		setActive(slot3, false)
	else
		slot4 = false
		slot5 = instanceof(slot1, SpWeapon) and pg.spweapon_data_statistics
		slot5 = slot5 or pg.equip_data_template

		for slot9, slot10 in ipairs({
			"next",
			"prev"
		}) do
			slot11 = slot1.configId

			while slot5[slot11][slot10] > 0 do
				if slot5[slot11][slot10] == slot2.configId then
					slot4 = true

					break
				end
			end

			if slot4 then
				break
			end
		end

		setActive(slot3, true)
		setText(slot3:Find("Text"), i18n(slot4 and "equipcode_level_unmatched" or "equipcode_diff_selected"))
	end
end

slot0_0.onBackPressed = function(slot0_1)
	local slot1
	slot1 = {}

	for slot5 = 1, #slot0_1.shipData do
		if (slot0_1.shipData[slot5] and slot0_1.shipData[slot5].configId or 0) ~= (slot0_1.equipData[slot5] and slot0_1.equipData[slot5].configId or 0) then
			table.insert(slot1, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("equipcode_unsaved_tips"),
					onYes = slot0
				})
			end)

			break
		end
	end

	seriesAsync(slot1, function ()
		slot0_1:closeView()
	end)
end

slot5_0 = nil

slot0_0.init = function(slot0_1)
	local slot1_1
	slot1_1 = slot5_0

	if not slot1_1 then
		slot1_1 = {
			customPanels = {
				labelIndex = {
					num = 2,
					mode = CustomIndexLayer.Mode.NUM,
					options = underscore.rest(IndexConst.ECodeLabelIndexs),
					names = underscore.rest(IndexConst.ECodeLabelNames)
				}
			},
			groupList = {
				{
					dropdown = false,
					titleENTxt = "indexsort_labeleng",
					titleTxt = "indexsort_label",
					tags = {
						"labelIndex"
					}
				}
			},
			tip = i18n("equipcode_share_ruletips")
		}
	end

	slot5_0 = slot1_1
	slot0_1.btnBack = slot0_1._tf:Find("adpter/frame/btnBack")

	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)

	slot0_1.rtMainPanel = slot0_1._tf:Find("main_panel")

	onButton(slot0_1, slot0_1.rtMainPanel:Find("btns/btn_export"), function ()
		UniPasteBoard.SetClipBoardString(buildEquipCode(slot0_1.shipVO))
		pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_export_success"))
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.rtMainPanel:Find("share/btn_comments"), function ()
		slot0_1:emit(EquipCodeMediator.OPEN_EQUIP_CODE_SHARE, slot0_1.shipVO:getGroupId())
	end, SFX_PANEL)

	slot0_1.tagIndexData = {}

	onButton(slot0_1, slot0_1.rtMainPanel:Find("share/btn_share"), function ()
		slot0_1:emit(EquipCodeMediator.OPEN_CUSTOM_INDEX, setmetatable({
			indexDatas = Clone(slot0_1.tagIndexData),
			callback = function (slot0)
				local slot1, slot2, slot3, slot4, slot5, slot6, slot7
				slot0_1.tagIndexData.labelIndex = slot0.labelIndex
				slot1 = 0
				slot2 = slot0.labelIndex

				while slot2 > 0 do
					slot1 = slot1 + 1
					slot2 = bit.band(slot2, slot2 - 1)
				end

				if slot1 == 2 then
					slot3 = buildEquipCode(slot0_1.shipVO)
					slot4 = {}
					slot5 = slot0_1.tagIndexData.labelIndex

					while slot5 > 0 do
						slot6 = bit.band(slot5, -slot5)
						slot5 = slot5 - slot6
						slot7 = 0

						while slot6 > 0 do
							slot7 = slot7 + 1
							slot6 = math.floor(slot6 / 2)
						end

						table.insert(slot4, tostring(slot7))
					end

					slot6 = slot0_1.shipVO:getGroupId()

					slot0_1:emit(EquipCodeMediator.SHARE_EQUIP_CODE, slot6, table.concat({
						slot3,
						ConversionBase(32, slot6),
						slot4[1],
						slot4[2]
					}, "&"))
				else
					pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_share_nolabel"))
				end
			end
		}, {
			__index = slot5_0
		}))
	end, SFX_PANEL)

	slot0_1.rtCodePanel = slot0_1._tf:Find("code_panel")

	onButton(slot0_1, slot0_1.rtCodePanel:Find("btns/btn_import"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("equipcode_confirm_doublecheck"),
			onYes = function ()
				slot0_1:emit(EquipCodeMediator.IMPORT_SHIP_EQUIP, slot0_1.shipVO.id, slot0_1.equipData)
			end
		})
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.rtCodePanel:Find("btns/btn_withdrawn"), function ()
		slot0_1.code = nil

		slot0_1:updateDispalyPanel(slot0_1.rtCodePanel, "code")
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.rtCodePanel:Find("btns/btn_cancel"), function ()
		slot0_1:updateDispalyPanel(slot0_1.rtCodePanel, "code")
		slot0_1:initQuickPanel()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.rtCodePanel:Find("btns/toggle_quick"), function (slot0_2)
		setInputText(slot0_1.nameSearchInput, "")
		setActive(slot0_1.rtMainPanel, false)
		setActive(slot0_1.rtBottomPanel, false)
		setActive(slot0_1.rtQuickPanel, false)
		setActive(slot0_1.rtCodePanel:Find("btns/btn_withdrawn"), not slot0_2)
		setActive(slot0_1.rtCodePanel:Find("btns/btn_cancel"), slot0_2)

		if slot0_1.quickIndex then
			triggerToggle(slot0_1.rtCodePanel:Find("equipments_quick"):GetChild(slot0_1.quickIndex - 1), false)
		end

		eachChild(slot0_1.rtCodePanel:Find("equipments_quick"), function (slot0)
			SetCompomentEnabled(slot0, typeof(Toggle), false)
		end)

		slot0_1.ltID = LeanTween.moveY(slot0_1.rtCodePanel, slot0_2 and 420 or 80, math.max(math.abs((slot0_2 and 420 or 80) - slot0_1.rtCodePanel.anchoredPosition.y), 0.1) / 2000):setOnComplete(System.Action(function ()
			slot0_1.ltID = nil

			setActive(slot0_1.rtMainPanel, not slot0_2)
			setActive(slot0_1.rtBottomPanel, not slot0_2)
			setActive(slot0_1.rtQuickPanel, slot0_2)

			if slot0_2 then
				slot0_1:initQuickPanel()
			end
		end)).uniqueId
	end)
	eachChild(slot0_1.rtCodePanel:Find("equipments_quick"), function (slot0_2)
		onToggle(slot0_1, slot0_2, function (slot0)
			if slot0 then
				slot0_1.quickIndex = slot0_2:GetSiblingIndex() + 1

				slot0_1:updateQuickPanel()
			elseif slot0_1.quickIndex == slot0_2:GetSiblingIndex() + 1 then
				slot0_1.quickIndex = nil

				slot0_1:updateQuickPanel()
			end
		end, SFX_PANEL)
		SetCompomentEnabled(slot0_2, typeof(Toggle), false)
	end)

	slot0_1.rtQuickPanel = slot0_1._tf:Find("quick_panel")

	onToggle(slot0_1, slot0_1.rtQuickPanel:Find("title/equiping"), function (slot0)
		slot0_1.equipingFlag = slot0

		if isActive(slot0_1.rtQuickPanel) then
			slot0_1:updateQuickPanel(true)
		end
	end, SFX_PANEL)

	slot0_1.nameSearchInput = slot0_1.rtQuickPanel:Find("title/serachPanel/search")
	slot0_1.nameSearchText = slot0_1.nameSearchInput:Find("holder")

	setText(slot0_1.nameSearchText, i18n("search_equipment"))
	setInputText(slot0_1.nameSearchInput, "")
	onInputChanged(slot0_1, slot0_1.nameSearchInput, function ()
		slot0_1:updateQuickPanel(true)
	end)

	slot0_1.indexData = slot0_1.indexData or {}
	slot0_1.spweaponIndexDatas = slot0_1.spweaponIndexDatas or {}
	slot1_1 = slot0_1.rtQuickPanel:Find("title/filter")

	onButton(slot0_1, slot1_1, function ()
		assert(slot0_1.quickIndex)
		slot0_1:emit(EquipCodeMediator.OPEN_CUSTOM_INDEX, switch(slot0_1.quickIndex, {
			[6] = function ()
				return setmetatable({
					indexDatas = Clone(slot0_1.spweaponIndexDatas),
					callback = function (slot0)
						local slot1
						slot0_1.spweaponIndexDatas.typeIndex = slot0.typeIndex
						slot0_1.spweaponIndexDatas.rarityIndex = slot0.rarityIndex
						slot1 = underscore(slot0_1.spweaponIndexDatas):chain():keys():all(function (slot0)
							return slot0_1.spweaponIndexDatas[slot0] == StoreHouseConst.SPWEAPON_INDEX_COMMON.customPanels[slot0].options[1]
						end):value()

						setActive(slot1_1:Find("on"), not slot1)
						setActive(slot1_1:Find("off"), slot1)
						slot0_1:updateQuickPanel()
					end
				}, {
					__index = StoreHouseConst.SPWEAPON_INDEX_COMMON
				})
			end
		}, function ()
			return setmetatable({
				indexDatas = Clone(slot0_1.indexData),
				callback = function (slot0)
					local slot1
					slot0_1.indexData.typeIndex = slot0.typeIndex
					slot0_1.indexData.equipPropertyIndex = slot0.equipPropertyIndex
					slot0_1.indexData.equipPropertyIndex2 = slot0.equipPropertyIndex2
					slot0_1.indexData.equipAmmoIndex1 = slot0.equipAmmoIndex1
					slot0_1.indexData.equipAmmoIndex2 = slot0.equipAmmoIndex2
					slot0_1.indexData.equipCampIndex = slot0.equipCampIndex
					slot0_1.indexData.rarityIndex = slot0.rarityIndex
					slot0_1.indexData.extraIndex = slot0.extraIndex
					slot1 = underscore(slot0_1.indexData):chain():keys():all(function (slot0)
						return slot0_1.indexData[slot0] == StoreHouseConst.EQUIPMENT_INDEX_COMMON.customPanels[slot0].options[1]
					end):value()

					setActive(slot1_1:Find("on"), not slot1)
					setActive(slot1_1:Find("off"), slot1)
					slot0_1:updateQuickPanel()
				end
			}, {
				__index = StoreHouseConst.EQUIPMENT_INDEX_COMMON
			})
		end))
	end, SFX_PANEL)

	slot0_1.comList = slot0_1.rtQuickPanel:Find("frame/container"):GetComponent("LScrollRect")

	slot0_1.comList.onInitItem = function(slot0)
		ClearTweenItemAlphaAndWhite(slot0)
	end

	slot0_1.comList.onReturnItem = function(slot0, slot1)
		ClearTweenItemAlphaAndWhite(slot1)
	end

	slot0_1.comList.onUpdateItem = function(slot0, slot1)
		local slot2, slot6, slot3_2
		if not slot0_1.quickIndex then
			return
		end

		TweenItemAlphaAndWhite(slot1)

		slot2 = tf(slot1)
		slot3_2 = slot0_1.filterEquipments[slot0 + 1]

		setActive(slot2:Find("unEquip"), not slot3_2)
		setActive(slot2:Find("bg"), slot3_2)
		setActive(slot2:Find("IconTpl"), slot3_2)

		if slot0_1.quickIndex == 6 then
			slot2_0(slot2, slot3_2, slot3_2 and slot3_2.shipId and getProxy(BayProxy):getShipById(slot3_2.shipId) or nil)
			onButton(slot0_1, slot2, function ()
				local slot0
				slot0 = {}

				if slot3_2 and SettingsConst.GetConfigSettingsActivate(SettingsConst.ConfirmOnQuickChangeEquip) then
					table.insert(slot0, function (slot0)
						slot0_1:emit(slot0_0.ON_SPWEAPON, {
							quickFlag = true,
							type = EquipmentInfoMediator.TYPE_REPLACE,
							oldSpWeaponUid = slot3_2:GetUID(),
							oldShipId = slot3_2:GetShipId(),
							shipVO = slot0_1:getEquipShipVO(slot0_1.equipData),
							quickCallback = slot0
						})
					end)
				end

				seriesAsync(slot0, function ()
					local slot0
					slot0_1.equipData[slot0_1.quickIndex] = slot3_2
					slot0 = slot0_1.rtCodePanel:Find("equipments_quick/SpSlot")

					slot3_0(slot0, slot3_2, slot3_2 and slot3_2.shipId and getProxy(BayProxy):getShipById(slot3_2.shipId) or nil)
					slot4_0(slot0, slot0_1.codeData[slot0_1.quickIndex], slot3_2)
					slot0_1:updateQuickPanel()
				end)
			end, SFX_PANEL)
		else
			slot1_0(slot2, slot3_2 and setmetatable({
				count = slot3_2.count - underscore.reduce(slot0_1.equipData, 0, function (slot0, slot1)
					return slot0 + (slot1 == slot3_2 and 1 or 0)
				end)
			}, {
				__index = slot3_2
			}) or slot3_2, slot3_2 and slot3_2.shipId and getProxy(BayProxy):getShipById(slot3_2.shipId) or nil)

			slot6 = slot2

			setActive(slot2.Find(slot6, "IconTpl/mask"), slot3_2 and slot3_2.mask)
			onButton(slot0_1, slot2, function ()
				local slot0
				if slot3_2 and slot3_2.mask then
					return
				end

				slot0 = {}

				if slot3_2 and SettingsConst.GetConfigSettingsActivate(SettingsConst.ConfirmOnQuickChangeEquip) then
					table.insert(slot0, function (slot0)
						slot0_1:emit(slot0_0.ON_EQUIPMENT, {
							quickFlag = true,
							type = EquipmentInfoMediator.TYPE_REPLACE,
							equipmentId = slot3_2.id,
							oldShipId = slot3_2.shipId,
							oldPos = slot3_2.shipPos,
							shipVO = slot0_1:getEquipShipVO(slot0_1.equipData),
							pos = slot0_1.quickIndex,
							quickCallback = slot0
						})
					end)
				end

				seriesAsync(slot0, function ()
					local slot0
					slot0_1.equipData[slot0_1.quickIndex] = slot3_2
					slot0 = slot0_1.rtCodePanel:Find("equipments_quick"):GetChild(slot0_1.quickIndex - 1)

					slot1_0(slot0, slot3_2, slot3_2 and slot3_2.shipId and getProxy(BayProxy):getShipById(slot3_2.shipId) or nil)
					slot4_0(slot0, slot0_1.codeData[slot0_1.quickIndex], slot3_2)
					slot0_1:updateQuickPanel()
				end)
			end, SFX_PANEL)
		end
	end

	setText(slot1_1:Find("on/text2"), i18n("quick_equip_tip2"))
	setText(slot1_1:Find("off/text2"), i18n("quick_equip_tip2"))
	setText(slot0_1.rtQuickPanel:Find("title/equiping/on/text2"), i18n("quick_equip_tip1"))
	setText(slot0_1.rtQuickPanel:Find("title/equiping/off/text2"), i18n("quick_equip_tip1"))
	setText(slot0_1.rtQuickPanel:Find("title/text"), i18n("quick_equip_tip3"))
	setText(slot0_1.rtQuickPanel:Find("frame/emptyTitle/text"), i18n("quick_equip_tip4"))
	setText(slot0_1.rtQuickPanel:Find("frame/selectTitle/text"), i18n("quick_equip_tip5"))

	slot0_1.rtBottomPanel = slot0_1._tf:Find("bottom_panel")
	slot0_1.rtInputField = slot0_1.rtBottomPanel:Find("InputField")

	setText(slot0_1.rtInputField:Find("Placeholder"), i18n("equipcode_input"))
	setInputText(slot0_1.rtInputField, slot0_1.contextData.code or nil)

	slot0_1.btnInput = slot0_1.rtBottomPanel:Find("btn_confirm")

	onButton(slot0_1, slot0_1.btnInput, function ()
		slot0_1.code = getInputText(slot0_1.rtInputField)

		slot0_1:updateDispalyPanel(slot0_1.rtCodePanel, "code")
	end, SFX_CONFIRM)
end

slot0_0.didEnter = function(slot0)
	slot0.code = buildEquipCode(slot0.shipVO)

	slot0:updateDispalyPanel(slot0.rtMainPanel, "main")
	slot0:updateDispalyPanel(slot0.rtCodePanel, "code")
end

slot0_0.updateDispalyPanel = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot10, slot12, slot13, slot14, slot15, slot16, slot17, slot19
	slot4 = slot1:Find("IconTpl")

	updateDrop(slot4, {
		type = DROP_TYPE_SHIP,
		id = slot0_1.shipVO.configId
	})

	slot3 = slot0_1.shipVO:IsSpweaponUnlock()

	setActive(slot1:Find("equipments/SpSlot/Lock"), not slot3)

	if slot2 == "main" then
		for slot7, slot8 in ipairs(slot0_1.shipVO:getAllEquipments()) do
			slot1_0(slot1:Find("equipments"):GetChild(slot7 - 1), slot8)
		end

		slot3_0(slot1:Find("equipments/SpSlot"), slot0_1.shipVO:GetSpWeapon(), slot0_1.shipVO)
	elseif slot2 == "code" then
		slot4 = pg.equip_data_template
		slot5 = pg.spweapon_data_statistics
		slot6 = false
		slot0_1.codeData = {}

		for slot10, slot11 in ipairs(parseEquipCode(slot0_1.code)) do
			if slot10 == 6 then
				slot0_1.codeData[slot10] = slot3 and slot5[slot11] and SpWeapon.New({
					id = slot11
				}) or false

				if slot0_1.codeData[slot10] and not slot0_1:getEquipShipVO(slot0_1.codeData):CanEquipSpWeapon(slot0_1.codeData[slot10]) then
					slot0_1.codeData[slot10] = false
					slot6 = true
				end

				slot3_0(slot1:Find("equipments/SpSlot"), slot0_1.codeData[slot10])
			else
				slot0_1.codeData[slot10] = slot4[slot11] and Equipment.New({
					id = slot11
				}) or false

				if slot0_1.codeData[slot10] and not slot0_1:getEquipShipVO(slot0_1.codeData):canEquipAtPos(slot0_1.codeData[slot10], slot10) then
					slot0_1.codeData[slot10] = false
					slot6 = true
				end

				slot1_0(slot1:Find("equipments"):GetChild(slot10 - 1), slot0_1.codeData[slot10])
			end
		end

		if slot6 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipcode_slot_unmatch"))
		end

		slot0_1.equipData = {}

		for slot10, slot11 in ipairs(slot0_1.codeData) do
			if slot11 and slot0_1.shipData[slot10] and slot11.configId == slot0_1.shipData[slot10].configId then
				slot0_1.equipData[slot10] = slot0_1.shipData[slot10]
			end
		end

		for slot10, slot11 in ipairs(slot0_1.codeData) do
			if slot11 then
				slot12 = slot0_1.equipData[slot10]

				if not slot12 then
					slot12 = slot10 == 6 and slot5 or slot4
					slot13 = {
						slot11.configId
					}

					for slot17, slot18_1 in ipairs({
						"next",
						"prev"
					}) do
						slot19 = slot11.configId

						while slot12[slot19][slot18_1] > 0 do
							table.insert(slot13, slot12[slot19][slot18_1])
						end
					end

					if slot10 == 6 then
						slot17 = function(slot0)
							return not slot0.shipId
						end

						for slot17, slot18_1 in ipairs(underscore.filter(slot0_1.spWeapons, slot17)) do
							slot19 = table.indexof(slot13, slot18_1.configId)

							if slot19 and (not slot0_1.equipData[slot10] or slot19 < table.indexof(slot13, slot0_1.equipData[slot10].configId)) then
								slot0_1.equipData[slot10] = slot18_1
							end
						end
					else
						slot17 = function(slot0)
							return not slot0.shipId or slot0.shipId == slot0_1.shipVO.id
						end

						for slot17, slot18_1 in ipairs(underscore.filter(slot0_1.equips, slot17)) do
							slot19 = table.indexof(slot13, slot18_1.configId)

							if slot19 and (not slot0_1.equipData[slot10] or slot19 < table.indexof(slot13, slot0_1.equipData[slot10].configId)) and underscore.reduce(slot0_1.equipData, 0, function (slot0, slot1)
								return slot0 + (slot1 == slot18_1 and 1 or 0)
							end) < slot18_1.count then
								slot0_1.equipData[slot10] = slot18_1
							end
						end
					end
				end
			end

			slot0_1.equipData[slot10] = defaultValue(slot0_1.equipData[slot10], false)
		end

		slot10 = "equipments_quick/SpSlot/Lock"

		setActive(slot1:Find(slot10), not slot3)

		for slot10, slot11 in ipairs(slot0_1.equipData) do
			slot12 = slot1:Find("equipments_quick"):GetChild(slot10 - 1)

			if slot10 == 6 then
				slot3_0(slot12, slot11, slot11 and slot11.shipId and getProxy(BayProxy):getShipById(slot11.shipId) or nil)
			else
				slot13 = slot1_0
				slot14 = slot12
				slot15 = slot11
				slot16 = slot11 and slot11.shipId and getProxy(BayProxy):getShipById(slot11.shipId) or nil

				slot13(slot14, slot15, slot16)
			end

			slot4_0(slot12, slot0_1.codeData[slot10], slot11)
		end
	else
		assert(false)
	end
end

slot0_0.initQuickPanel = function(slot0_1)
	local slot2
	slot2 = slot0_1.rtCodePanel

	eachChild(slot2:Find("equipments_quick"), function (slot0)
		if slot0:GetSiblingIndex() + 1 == 6 then
			SetCompomentEnabled(slot0, typeof(Toggle), slot0_1.shipVO:IsSpweaponUnlock())
		else
			SetCompomentEnabled(slot0, typeof(Toggle), true)
		end
	end)

	if slot0_1.quickIndex then
		triggerToggle(slot0_1.rtCodePanel:Find("equipments_quick"):GetChild(slot0_1.quickIndex - 1), false)
	end

	triggerToggle(slot0_1.rtQuickPanel:Find("title/equiping"), true)
	slot0_1:updateQuickPanel()
end

slot0_0.updateQuickPanel = function(slot0)
	if not isActive(slot0.rtQuickPanel) then
		return
	end

	setActive(slot0.rtQuickPanel:Find("title/filter"), slot0.quickIndex)
	setActive(slot0.rtQuickPanel:Find("frame/selectTitle"), not slot0.quickIndex)

	if slot0.quickIndex then
		if slot0.quickIndex == 6 then
			slot0.filterEquipments = slot0:getFilterSpWeapon()
		else
			slot0.filterEquipments = slot0:getFilterEquipments()
		end

		if slot0.equipData[slot0.quickIndex] then
			table.insert(slot0.filterEquipments, 1, false)
		end

		slot0.comList:SetTotalCount(#slot0.filterEquipments)
		setActive(slot0.rtQuickPanel:Find("frame/emptyTitle"), #slot0.filterEquipments == 0)
	else
		slot0.comList:SetTotalCount(0)
		setActive(slot0.rtQuickPanel:Find("frame/emptyTitle"), false)
	end
end

slot0_0.getFilterEquipments = function(slot0_1)
	local slot1_1, slot2_1, slot3_1
	slot1_1 = slot0_1:getEquipShipVO(slot0_1.equipData)
	slot2_1 = getInputText(slot0_1.nameSearchInput)
	slot3_1 = {
		slot0_1.indexData.equipPropertyIndex,
		slot0_1.indexData.equipPropertyIndex2
	}

	return underscore(slot0_1.equips):chain():filter(function (slot0_2)
		return (not slot0_2.shipId or slot0_1.equipingFlag) and underscore.reduce(slot0_1.equipData, 0, function (slot0, slot1)
			return slot0 + (slot0_2 == slot1 and 1 or 0)
		end) < slot0_2.count and not slot1_1:isForbiddenAtPos(slot0_2, slot0_1.quickIndex) and IndexConst.filterEquipByType(slot0_2, slot0_1.indexData.typeIndex) and IndexConst.filterEquipByProperty(slot0_2, slot3_1) and IndexConst.filterEquipAmmo1(slot0_2, slot0_1.indexData.equipAmmoIndex1) and IndexConst.filterEquipAmmo2(slot0_2, slot0_1.indexData.equipAmmoIndex2) and IndexConst.filterEquipByCamp(slot0_2, slot0_1.indexData.equipCampIndex) and IndexConst.filterEquipByRarity(slot0_2, slot0_1.indexData.rarityIndex) and IndexConst.filterEquipByExtra(slot0_2, slot0_1.indexData.extraIndex) and (slot2_1 == "" or slot0_2:IsMatchKey(slot2_1))
	end):each(function (slot0)
		slot0.mask = not slot1_1:canEquipAtPos(slot0, slot0_1.quickIndex)
	end):value()
end

slot0_0.getFilterSpWeapon = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1:getEquipShipVO(slot0_1.equipData)
	slot2_1 = getInputText(slot0_1.nameSearchInput)

	return underscore.filter(slot0_1.spWeapons, function (slot0)
		return (not slot0.shipId or slot0_1.equipingFlag) and slot0 ~= slot0_1.equipData[6] and not slot1_1:IsSpWeaponForbidden(slot0) and IndexConst.filterSpWeaponByType(slot0, slot0_1.spweaponIndexDatas.typeIndex) and IndexConst.filterSpWeaponByRarity(slot0, slot0_1.spweaponIndexDatas.rarityIndex) and (slot2_1 == "" or slot0:IsMatchKey(slot2_1))
	end)
end

slot0_0.willExit = function(slot0)
	if slot0.ltID then
		LeanTween.cancel(slot0.ltID)

		slot0.ltID = nil
	end
end

return slot0_0
