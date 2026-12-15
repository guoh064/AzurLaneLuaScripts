local slot0_0
slot0_0 = class("AtelierFormulaListYumiaView", import("view.activity.Atelier.base.AtelierFormulaListView"))
slot0_0.FilterAll = bit.bor(1)
slot0_0.FORMULA_TYPE = {
	EQUIP = 1,
	ITEM = 2
}

slot0_0.InitCustom = function(slot0_1)
	slot0_1.formulaFilterButtons = _.map({
		1,
		2
	}, function (slot0)
		return slot0_1._tf:Find("Frame/Tabs"):GetChild(slot0 - 1)
	end)

	setText(slot0_1._tf:Find("Bar/Text"), i18n("yumia_atelier_tip5"))
	setText(slot0_1._tf:Find("Frame/Tabs/Equip/UnSelected/Text"), i18n("yumia_atelier_tip2"))
	setText(slot0_1._tf:Find("Frame/Tabs/Equip/Selected/Text"), i18n("yumia_atelier_tip2"))
	setText(slot0_1._tf:Find("Frame/Tabs/Item/UnSelected/Text"), i18n("yumia_atelier_tip3"))
	setText(slot0_1._tf:Find("Frame/Tabs/Item/Selected/Text"), i18n("yumia_atelier_tip3"))
	setText(slot0_1._tf:Find("Frame/title/Text"), i18n("yumia_atelier_tip4"))
	setCanvasGroupAlpha(slot0_1._tf:Find("Frame"), 0)
end

slot0_0.didEnter = function(slot0_1)
	local slot3
	slot0_1.contextData.filterType = slot0_0.FORMULA_TYPE.EQUIP

	for slot4_1, slot5 in pairs(slot0_1.formulaFilterButtons) do
		onButton(slot0_1, slot5, function ()
			slot0_1.contextData.filterType = slot4_1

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

slot0_0.UpdateFilterButtons = function(slot0)
	for slot4, slot5 in pairs(slot0.formulaFilterButtons) do
		setActive(slot5:Find("Selected"), slot0.contextData.filterType == slot4)
	end
end

slot0_0.FilterFormulas = function(slot0_1)
	local slot1, slot5
	slot0_1.filterFormulas = {}
	slot1 = slot0_1.contextData.versionIndex
	slot5 = slot1

	for slot5, slot6 in pairs(slot0_1.activity:GetFormulasByVersion(slot5)) do
		if slot0_1:IsFormulaTypeFit(slot6) then
			if not slot0_1.showOnlyComposite then
				table.insert(slot0_1.filterFormulas, slot6)
			elseif slot6:IsAvaliable() and AtelierFormula.IsFormualCanComposite(slot6, slot0_1.activity, slot1) then
				table.insert(slot0_1.filterFormulas, slot6)
			end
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
	slot4 = slot1:GetType()

	return switch(slot4, {
		[AtelierFormula.TYPE.EQUIP] = function ()
			return slot2_1 == slot0_0.FORMULA_TYPE.EQUIP
		end,
		[AtelierFormula.TYPE.ITEM] = function ()
			return slot2_1 == slot0_0.FORMULA_TYPE.ITEM
		end,
		[AtelierFormula.TYPE.TOOL] = function ()
			return slot2_1 == slot0_0.FORMULA_TYPE.ITEM
		end,
		[AtelierFormula.TYPE.OTHER] = function ()
			return slot2_1 == slot0_0.FORMULA_TYPE.ITEM
		end
	})
end

return slot0_0
