local slot0_0, slot1_0
slot0_0 = class("AtelierFormulaListView", import("view.base.BasePanel"))
slot0_0.FilterAll = bit.bor(1, 2, 4)

slot0_0.Ctor = function(slot0, slot1, slot2)
	slot0._go = slot1.gameObject
	slot0._tf = slot1
	slot0._parentClass = slot2

	slot0:attach(slot2)
	slot0:Init()
end

slot0_0.Init = function(slot0_1)
	setActive(slot0_1._tf:Find("Frame/Item"), false)

	slot0_1.formulaRect = GetComponent(slot0_1._tf:Find("Frame/ScrollView"), "LScrollRect")

	slot0_1.formulaRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateFormulaItem(slot0 + 1, slot1)
	end

	setActive(slot0_1._go, false)
	slot0_1:InitCustom()
end

slot0_0.InitCustom = function(slot0_1)
	slot0_1.formulaFilterButtons = _.map({
		1,
		2,
		3
	}, function (slot0)
		return slot0_1._tf:Find("Frame/Tabs"):GetChild(slot0 - 1)
	end)

	setText(slot0_1._tf:Find("Frame/Empty"), i18n("ryza_tip_no_recipe"))
	setText(slot0_1._tf:Find("Frame/Filter/Text"), i18n("ryza_toggle_only_composite"))
	setText(slot0_1._tf:Find("Frame/Item/Lock/Text"), i18n("ryza_tip_unlock_all_tools"))
	setText(slot0_1._tf:Find("Bar/Text"), i18n("ryza_tip_select_recipe"))
end

slot0_0.SetContextData = function(slot0, slot1)
	slot0.contextData = slot1
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot0_1.contextData.filterType = slot0_0.FilterAll

	for slot4_1, slot5 in pairs(slot0_1.formulaFilterButtons) do
		onButton(slot0_1, slot5, function ()
			if slot0_1.contextData.filterType == slot0_0.FilterAll then
				slot0_1.contextData.filterType = bit.lshift(1, slot4_1 - 1)
			else
				slot0_1.contextData.filterType = bit.bxor(slot0_1.contextData.filterType, bit.lshift(1, slot4_1 - 1))

				if slot0_1.contextData.filterType == 0 then
					slot0_1.contextData.filterType = slot0_0.FilterAll
				end
			end

			slot0_1:UpdateFilterButtons()
			slot0_1:FilterFormulas()
			slot0_1:UpdateFormulaList()
		end, SFX_PANEL)
	end

	slot3 = slot0_1._tf

	onToggle(slot0_1, slot3:Find("Frame/Filter/Toggle"), function (slot0)
		slot0_1.showOnlyComposite = slot0

		slot0_1:FilterFormulas()
		slot0_1:UpdateFormulaList()
	end)
end

slot0_0.ShowFormulaList = function(slot0)
	setActive(slot0._go, true)
	setParent(slot0._go, slot0._parentClass.top)
	slot0._tf:SetSiblingIndex(0)
	slot0:UpdateFilterButtons()
	slot0:FilterFormulas()
	slot0:UpdateFormulaList()
end

slot0_0.UpdateFilterButtons = function(slot0)
	local slot6
	for slot4, slot5 in pairs(slot0.formulaFilterButtons) do
		slot6 = slot0.contextData.filterType ~= slot0_0.FilterAll

		setActive(slot5:Find("Selected"), slot6 and bit.band(slot0.contextData.filterType, bit.lshift(1, slot4 - 1)) > 0)
	end
end

slot1_0 = {
	[AtelierFormula.TYPE.EQUIP] = "ryza_word_equip",
	[AtelierFormula.TYPE.ITEM] = "word_item",
	[AtelierFormula.TYPE.TOOL] = "word_tool",
	[AtelierFormula.TYPE.OTHER] = "word_other"
}

slot0_0.UpdateFormulaItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot8, slot10, slot11, slot12, slot4_1, slot7_1, slot9_1
	slot3 = tf(slot2)
	slot4_1 = slot0_1.filterFormulas[slot1]
	slot5 = slot4_1:GetProduction()
	slot8 = slot3:Find("BG/Icon")

	slot0_1._parentClass:UpdateRyzaDrop(slot8, {
		type = slot5[1],
		id = slot5[2]
	}, true)

	slot7_1 = slot4_1:GetType() ~= AtelierFormula.TYPE.TOOL and not slot0_1.activity:IsCompleteAllTools(slot4_1:getConfig("version"))

	setActive(slot3:Find("Lock"), slot7_1)
	setActive(slot3:Find("BG"), not slot7_1)
	setText(slot3:Find("BG/Type"), i18n(slot1_0[slot4_1:GetType()]))
	setScrollText(slot3:Find("BG/Name/Text"), slot4_1:GetName())

	slot8 = nil
	slot8 = slot4_1:GetMaxLimit() > 0 and slot4_1:GetMaxLimit() - slot4_1:GetUsedCount() .. "/" .. slot4_1:GetMaxLimit() or "∞"
	slot9_1 = slot4_1:IsAvaliable()

	setActive(slot3:Find("BG/Count"), slot9_1)
	setActive(slot3:Find("Completed"), not slot9_1)

	if slot9_1 then
		slot10 = AtelierFormula.IsFormualCanComposite(slot4_1, slot0_1.activity, slot0_1.contextData.versionIndex)
		slot11 = slot0_1.contextData.versionIndex
		slot12 = "ffffff"

		setTextColor(slot3:Find("BG/Count"), (not slot11 or slot11 ~= 2 or SummerFeastScene.TransformColor(slot10 and "62e587" or "f27878")) and SummerFeastScene.TransformColor(slot10 and "4fb3a3" or "d55a54"))
	end

	setText(slot3:Find("BG/Count"), slot8)
	onButton(slot0_1, slot3, function ()
		if not slot9_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_composite_invalid"))

			return
		end

		if slot7_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_unlock_all_tools"))

			return
		end

		slot0_1._parentClass:OnClickFormula(slot4_1)
	end, SFX_PANEL)
end

slot0_0.FilterFormulas = function(slot0_1)
	local slot1, slot5
	slot0_1.filterFormulas = {}
	slot1 = slot0_1.contextData.versionIndex
	slot5 = slot1

	for slot5, slot6 in pairs(slot0_1.activity:GetFormulasByVersion(slot5)) do
		if slot0_1:IsFormulaTypeFit(slot6) and (not slot0_1.showOnlyComposite or slot6:IsAvaliable() and AtelierFormula.IsFormualCanComposite(slot6, slot0_1.activity, slot1)) then
			table.insert(slot0_1.filterFormulas, slot6)
		end
	end

	table.sort(slot0_1.filterFormulas, function (slot0, slot1)
		local slot8, slot9
		for slot6, slot7 in ipairs({
			function (slot0)
				return slot0:IsAvaliable() and 0 or 1
			end,
			function (slot0)
				if slot0:GetType() ~= AtelierFormula.TYPE.TOOL and not slot0_1.activity:IsCompleteAllTools(slot0:getConfig("version")) then
					return 1
				else
					return 0
				end
			end,
			function (slot0)
				return slot0:GetConfigID()
			end
		}) do
			slot8 = slot7(slot0)
			slot9 = slot7(slot1)

			if slot8 ~= slot9 then
				return slot8 < slot9
			end
		end

		return false
	end)
end

slot0_0.IsFormulaTypeFit = function(slot0, slot1)
	local slot4, slot2_1
	slot2_1 = slot0.contextData.filterType

	if slot2_1 == slot0_0.FilterAll then
		return true
	end

	slot4 = slot1:GetType()

	return switch(slot4, {
		[AtelierFormula.TYPE.EQUIP] = function ()
			return bit.band(slot2_1, 1) > 0
		end,
		[AtelierFormula.TYPE.ITEM] = function ()
			return bit.band(slot2_1, 2) > 0
		end,
		[AtelierFormula.TYPE.TOOL] = function ()
			return bit.band(slot2_1, 4) > 0
		end,
		[AtelierFormula.TYPE.OTHER] = function ()
			return bit.band(slot2_1, 4) > 0
		end
	})
end

slot0_0.UpdateFormulaList = function(slot0)
	local slot1
	slot1 = #slot0.filterFormulas
	slot2 = slot1 == 0

	setActive(slot0._tf:Find("Frame/Empty"), slot2)
	setActive(slot0._tf:Find("Frame/ScrollView"), not slot2)
	slot0.formulaRect:SetTotalCount(slot1)
end

slot0_0.willExit = function(slot0)
	slot0:detach()
end

return slot0_0
