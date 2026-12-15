local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("EquipmentTraceBackLayer", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "EquipmentTraceBackUI"
end

slot0_0.init = function(slot0)
	slot1 = slot0._tf:Find("Adapt/Left/Operation")
	slot0.sortOrderBtn = slot1:Find("Bar1")
	slot0.orderText = slot1:Find("OrderText")
	slot0.sortBarBtn = slot1:Find("Bar2")
	slot0.sortImg = slot1:Find("SortImg")
	slot0.sortBar = slot0._tf:Find("Adapt/Left/SortBar")

	setActive(slot0.sortBar, false)

	slot0.equipLayout = slot0._tf:Find("Adapt/Left/Scroll View")
	slot0.equipLayoutScroll = slot0.equipLayout:GetComponent("LScrollRect")
	slot0.equipLayoutContent = slot0.equipLayout:Find("Viewport/Content")
	slot0.equipLayoutContent:GetComponent(typeof(GridLayoutGroup)).constraintCount = 6
	slot3 = slot0._tf:Find("Adapt/Right")
	slot0.sourceEquip = slot3:Find("Source")
	slot0.sourceEquipStatus = slot3:Find("Status")
	slot0.formulaWire = slot3:Find("Wire")
	slot0.targetEquip = slot3:Find("Target")
	slot0.confirmBtn = slot3:Find("ConfirmBtn")
	slot0.cancelBtn = slot3:Find("CancelBtn")
	slot0.materialLayout = slot3:Find("Scroll View")
	slot0.materialLayoutContent = slot0.materialLayout:Find("Viewport/Content")
	slot0.goldText = slot3:Find("GoldText")

	setText(slot1:Find("Field/Text"), i18n("equipment_upgrade_quick_interface_source_chosen"))
	setText(slot3:Find("Text"), i18n("equipment_upgrade_quick_interface_materials_consume"))

	slot0.loader = AutoLoader.New()
end

slot0_0.SortType = {
	Rarity = "rarity",
	Strengthen = "level",
	Type = "type"
}
slot1_0 = {
	slot0_0.SortType.Rarity,
	slot0_0.SortType.Type,
	slot0_0.SortType.Strengthen
}
slot2_0 = {
	[slot0_0.SortType.Rarity] = "rarity",
	[slot0_0.SortType.Type] = "type",
	[slot0_0.SortType.Strengthen] = "strengthen"
}
slot0_0.SortOrder = {
	Descend = 0,
	Ascend = 1
}
slot3_0 = {
	[slot0_0.SortOrder.Descend] = "word_desc",
	[slot0_0.SortOrder.Ascend] = "word_asc"
}

slot0_0.SetEnv = function(slot0, slot1)
	slot0.env = slot1
end

slot0_0.GetAllPaths = function(slot0, slot1)
	local slot2, slot3, slot4, slot11, slot13
	slot2 = {}
	slot3 = {
		{
			slot1
		}
	}

	while #slot3 > 0 do
		slot4 = table.remove(slot3, 1)

		for slot9, slot10 in ipairs(EquipmentProxy.GetTransformSources(slot4[1])) do
			local slot12_1
			slot11 = pg.equip_upgrade_data[slot10].upgrade_from

			if slot4[2] then
				slot12_1 = Clone(slot4[2])

				if not slot12_1 then
					slot12_1 = {}
				end
			end

			table.insert(slot12_1, 1, slot10)
			table.insert(slot3, {
				slot11,
				slot12_1
			})

			slot13 = slot0.env.tracebackHelper:GetEquipmentTransformCandicates(slot11)

			if #slot13 > 0 then
				table.insertto(slot2, _.map(slot13, function (slot0)
					return {
						source = slot0,
						formulas = slot12_1
					}
				end))
			end
		end
	end

	return slot2
end

slot0_0.UpdateSourceEquipmentPaths = function(slot0_1)
	local slot1
	slot0_1.totalPaths = slot0_1:GetAllPaths(slot0_1.contextData.TargetEquipmentId)

	if slot0_1.contextData.sourceEquipmentInstance then
		slot1 = _.detect(slot0_1.totalPaths, function (slot0)
			return EquipmentTransformUtil.SameDrop(slot0.source, slot0_1.contextData.sourceEquipmentInstance)
		end)
		slot0_1.contextData.sourceEquipmentInstance = slot1 and slot1.source or nil
	end
end

slot0_0.UpdateSort = function(slot0_1)
	for slot4, slot5 in ipairs(slot0_1.totalPaths) do
		slot5.isSourceEnough = slot5.source.type ~= DROP_TYPE_ITEM or slot5.source.composeCfg.material_num <= slot5.source.template.count
		slot5.isMaterialEnough = slot5.isSourceEnough and EquipmentTransformUtil.CheckTransformFormulasSucceed(slot5.formulas, slot5.source)
	end

	table.sort(slot0_1.totalPaths, function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot8
		if slot0.isSourceEnough ~= slot1.isSourceEnough then
			return slot0.isSourceEnough
		end

		if slot0.isMaterialEnough ~= slot1.isMaterialEnough then
			return slot0.isMaterialEnough
		end

		if slot0.source.type ~= slot1.source.type then
			return slot0.source.type < slot1.source.type
		end

		slot2 = slot0_1.contextData.sortType
		slot3 = slot0_1.contextData.sortOrder == slot0_0.SortOrder.Descend and 1 or -1

		if slot0.source.type == DROP_TYPE_ITEM then
			return (slot0.source.template.id - slot1.source.template.id) * slot3 > 0
		end

		slot4 = slot0.source.template.shipId
		slot4 = slot4 or -1
		slot5 = slot1.source.template.shipId
		slot5 = slot5 or -1

		if slot4 ~= slot5 then
			return slot4 < slot5
		end

		slot8 = slot0.source.template:getConfigTable()[slot2] - slot1.source.template:getConfigTable()[slot2]

		return (slot8 ~= 0 and slot8 or slot0.source.template.id - slot1.source.template.id) * slot3 > 0
	end)
	setText(slot0_1.orderText, i18n(slot3_0[slot0_1.contextData.sortOrder]))
	slot0_1.loader:GetSprite("ui/equipmenttracebackui_atlas", slot2_0[slot0_1.contextData.sortType], slot0_1.sortImg)
end

slot0_0.didEnter = function(slot0_1)
	local slot5, slot4_1
	slot0_1.equipLayoutScroll.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateSourceListItem(slot0, tf(slot1))
		TweenItemAlphaAndWhite(slot1)
	end

	slot0_1.equipLayoutScroll.onReturnItem = function(slot0, slot1)
		ClearTweenItemAlphaAndWhite(slot1)
	end

	slot4_1 = function()
		setActive(slot0_1.sortBar, not isActive(slot0_1.sortBar))
	end

	onButton(slot0_1, slot0_1.sortBarBtn, slot4_1, SFX_PANEL)

	for slot4_1 = 1, slot0_1.sortBar.childCount do
		slot5 = slot0_1.sortBar

		onButton(slot0_1, slot5:GetChild(slot4_1 - 1), function ()
			slot0_1.contextData.sortType = slot1_0[slot4_1]

			slot0_1:UpdateSort()
			slot0_1:UpdateSourceList()
			setActive(slot0_1.sortBar, false)
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.sortOrderBtn, function ()
		slot0_1.contextData.sortOrder = slot0_0.SortOrder.Ascend - slot0_1.contextData.sortOrder

		slot0_1:UpdateSort()
		slot0_1:UpdateSourceList()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		slot0 = slot0_1.contextData.sourceEquipmentInstance

		if not slot0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_upgrade_quick_interface_feedback_source_chosen"))

			return
		end

		if not EquipmentTransformUtil.CheckTransformFormulasSucceed(slot0_1.contextData.sourceEquipmentFormulaList, slot0) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_upgrade_feedback_lack_of_materials"))

			return
		end

		slot0_1:emit(EquipmentTraceBackMediator.TRANSFORM_EQUIP, slot0, slot0_1.contextData.sourceEquipmentFormulaList)
	end, SFX_PANEL)

	slot0_1.contextData.sortOrder = slot0_1.contextData.sortOrder or slot0_0.SortOrder.Descend
	slot0_1.contextData.sortType = slot0_1.contextData.sortType or slot0_0.SortType.Rarity

	slot0_1:UpdateSourceEquipmentPaths()
	slot0_1:UpdateSort()
	slot0_1:UpdateSourceList()
	slot0_1:UpdateFormula()
	updateDrop(slot0_1.targetEquip, {
		type = DROP_TYPE_EQUIP,
		id = slot0_1.contextData.TargetEquipmentId
	})
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf, {
		staticBlur = true
	})
end

slot0_0.UpdateSourceList = function(slot0)
	slot0.lastSourceItem = nil

	slot0.equipLayoutScroll:SetTotalCount(#slot0.totalPaths)
end

slot0_0.UpdateSourceListItem = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot5, slot6, slot7, slot8, slot3_1
	slot3_1 = slot0_1.totalPaths[slot1_1 + 1].source
	slot4 = slot3_1.template

	updateDrop(slot2_1:Find("Item"), slot3_1)
	setText(slot2_1:Find("Item/icon_bg/count"), slot4.count)
	setActive(slot2_1:Find("EquipShip"), slot4.shipId)
	setActive(slot2_1:Find("Selected"), false)

	if slot3_1 == slot0_1.contextData.sourceEquipmentInstance then
		slot0_1.lastSourceItem = slot2_1

		setActive(slot2_1:Find("Selected"), true)
	end

	setActive(slot2_1:Find("Item/mask"), false)

	if slot3_1.type == DROP_TYPE_ITEM then
		slot6 = slot4.count
		slot7 = slot3_1.composeCfg.material_num
		slot8 = slot7 <= slot6

		setText(slot2_1:Find("Item/icon_bg/count"), setColorStr(slot6 .. "/" .. slot7, slot8 and COLOR_WHITE or COLOR_RED))
		setActive(slot2_1:Find("Item/mask"), not slot8)
	end

	if slot4.shipId then
		slot0_1.loader:GetSprite("qicon/" .. getProxy(BayProxy):getShipById(slot4.shipId):getPainting(), "", slot2_1:Find("EquipShip/Image"))
	end

	slot5 = slot2_1:Find("Mask/NameText")
	slot5 = slot5:GetComponent(typeof(ScrollText))

	slot5:SetText(slot4:getConfig("name"))
	onButton(slot0_1, slot2_1:Find("Item"), function ()
		if slot3_1.type == DROP_TYPE_ITEM and not (slot3_1.composeCfg.material_num <= slot3_1.template.count) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("equipment_upgrade_feedback_lack_of_fragment", slot3_1.template:getConfig("name")))

			return
		end

		if slot0_1.lastSourceItem then
			setActive(slot0_1.lastSourceItem:Find("Selected"), false)
		end

		slot0_1.lastSourceItem = slot2_1

		setActive(slot2_1:Find("Selected"), true)

		slot0_1.contextData.sourceEquipmentInstance = slot3_1
		slot0_1.contextData.sourceEquipmentFormulaList = slot0_1.totalPaths[slot1_1 + 1].formulas

		slot0_1:UpdateFormula()
	end, SFX_PANEL)
end

slot0_0.UpdatePlayer = function(slot0, slot1)
	slot0.player = slot1

	slot0:UpdateConsumeComparer()
end

slot0_0.UpdateConsumeComparer = function(slot0)
	local slot2
	slot1 = 0
	slot2 = 0
	slot3 = true

	if slot0.contextData.sourceEquipmentInstance then
		slot3, slot1, slot2 = EquipmentTransformUtil.CheckTransformEnoughGold(slot0.contextData.sourceEquipmentFormulaList, slot0.contextData.sourceEquipmentInstance)
	end

	slot4 = setColorStr(slot1, slot3 and COLOR_WHITE or COLOR_RED)

	if slot2 > 0 then
		slot4 = slot4 .. setColorStr(" + " .. slot2, slot3 and COLOR_GREEN or COLOR_RED)
	end

	slot0.goldText:GetComponent(typeof(Text)).text = slot4
end

slot0_0.UpdateFormula = function(slot0)
	local slot1, slot4
	slot1 = slot0.contextData.sourceEquipmentInstance

	setActive(slot0.sourceEquipStatus, not slot1)
	setActive(slot0.sourceEquip, slot1)
	setActive(slot0.materialLayout, slot1)

	if slot1 then
		updateDrop(slot0.sourceEquip, slot1)

		slot2 = slot0.sourceEquip:Find("icon_bg/count")
		slot3 = ""

		if slot1 and slot1.type == DROP_TYPE_ITEM then
			slot3 = slot1.composeCfg.material_num
		end

		setText(slot2, slot3)

		slot4 = slot0.contextData.sourceEquipmentFormulaList

		slot0.loader:GetSprite("ui/equipmenttracebackui_atlas", (not slot4 or #slot4 <= 1) and "wire" or "wire2", slot0.formulaWire)
		slot0:UpdateFormulaMaterials()
	else
		slot0:UpdateConsumeComparer()
	end
end

slot0_0.UpdateFormulaMaterials = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot8
	if not slot0_1.contextData.sourceEquipmentFormulaList then
		return
	end

	slot1 = {}
	slot2 = 0

	for slot6, slot7 in ipairs(slot0_1.contextData.sourceEquipmentFormulaList) do
		slot8 = pg.equip_upgrade_data[slot7]

		for slot12, slot13 in ipairs(slot8.material_consume) do
			slot1[slot13[1]] = (slot1[slot13[1]] or 0) + slot13[2]
		end

		slot2 = slot2 + slot8.coin_consume
	end

	slot3 = {}

	for slot7, slot8 in pairs(slot1) do
		table.insert(slot3, {
			id = slot7,
			count = slot8
		})
	end

	table.sort(slot3, function (slot0, slot1)
		return slot1.id < slot0.id
	end)

	slot0_1.consumeMaterials = slot3

	UIItemList.StaticAlign(slot0_1.materialLayoutContent, slot0_1.materialLayoutContent:GetChild(0), #slot0_1.consumeMaterials, function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateFormulaMaterialItem(slot1, slot2)
		end
	end)
	Canvas.ForceUpdateCanvases()

	slot4 = slot0_1.materialLayoutContent.rect.height < slot0_1.materialLayout.rect.height
	slot0_1.materialLayout:GetComponent(typeof(ScrollRect)).enabled = not slot4

	setActive(slot0_1.materialLayout:Find("Scrollbar"), not slot4)

	if slot4 then
		slot0_1.materialLayoutContent.anchoredPosition = Vector2.zero
	end

	slot0_1:UpdateConsumeComparer()
end

slot0_0.UpdateFormulaMaterialItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot4_1
	slot3 = slot0_1.consumeMaterials[slot1 + 1]
	slot4_1 = {
		type = DROP_TYPE_ITEM,
		id = slot3.id
	}

	updateDrop(slot2:Find("Item"), slot4_1)

	slot5 = getProxy(BagProxy):getItemCountById(slot3.id)

	setText(slot2:Find("Count"), setColorStr(slot3.count, slot3.count <= slot5 and COLOR_GREEN or COLOR_RED) .. "/" .. slot5)
	onButton(slot0_1, slot2:Find("Item"), function ()
		slot0_1:emit(slot0_0.ON_DROP, slot4_1)
	end)
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
