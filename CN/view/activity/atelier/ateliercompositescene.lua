local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0
slot0_0 = class("AtelierCompositeScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "AtelierCompositeUI"
end

slot1_0 = import("model.vo.AtelierFormula")
slot2_0 = import("model.vo.AtelierFormulaCircle")
slot0_0.FilterAll = bit.bor(1, 2, 4)

slot0_0.init = function(slot0_1)
	local slot2
	slot0_1.layerEmpty = slot0_1._tf:Find("Empty")
	slot0_1.layerFormula = slot0_1._tf:Find("FormulaList")
	slot0_1.painting = slot0_1._tf:Find("Painting")
	slot0_1.chat = slot0_1.painting:Find("Chat")
	slot0_1.layerFormulaDetail = slot0_1._tf:Find("FormulaDetail")
	slot0_1.layerFormulaOverlay = slot0_1.layerFormulaDetail:Find("Overlay")
	slot0_1.layerMaterialSelect = slot0_1.layerFormulaOverlay:Find("AvaliableMaterials")
	slot0_1.layerCompositeConfirm = slot0_1._tf:Find("CompositeConfirmWindow")
	slot0_1.layerCompositeResult = slot0_1._tf:Find("CompositeResultWindow")
	slot0_1.layerStoreHouse = slot0_1._tf:Find("StoreHouseWindow")
	slot0_1.layerMaterialsPreview = slot0_1._tf:Find("FormulaMaterialsPreview")
	slot0_1.top = slot0_1._tf:Find("Top")
	slot0_1.formulaRect = slot0_1.layerFormula:Find("Frame/ScrollView"):GetComponent("LScrollRect")

	setActive(slot0_1.layerFormula:Find("Frame/Item"), false)

	slot0_1.formulaRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateFormulaItem(slot0 + 1, slot1)
	end

	slot0_1.formulaFilterButtons = _.map({
		1,
		2,
		3
	}, function (slot0)
		return slot0_1.layerFormula:Find("Frame/Tabs"):GetChild(slot0 - 1)
	end)
	slot0_1.candicatesRect = slot0_1.layerMaterialSelect:Find("Frame/List"):GetComponent("LScrollRect")
	slot2 = slot0_1.layerMaterialSelect:Find("Frame/Item")

	setActive(slot2, false)

	slot0_1.candicatesRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateCandicateItem(slot0 + 1, slot1)
	end

	slot0_1.storehouseRect = slot0_1.layerStoreHouse:Find("Window/ScrollView"):GetComponent("LScrollRect")

	setActive(slot0_1.layerStoreHouse:Find("Window/ScrollView/Item"), false)
	setActive(slot0_1.layerFormula, false)
	setActive(slot0_1.layerFormulaDetail, false)
	setActive(slot0_1.layerMaterialSelect, false)
	setActive(slot0_1.layerEmpty, false)
	setActive(slot0_1.layerStoreHouse, false)
	setActive(slot0_1.chat, false)
	pg.ViewUtils.SetSortingOrder(slot0_1._tf:Find("Mask/BG"):GetChild(0), -1)
	setText(slot0_1._tf:Find("Empty/Bar/Text"), i18n("ryza_tip_composite_unlock"))
	setText(slot0_1.layerFormula:Find("Frame/Filter/Text"), i18n("ryza_toggle_only_composite"))
	setText(slot0_1.layerFormula:Find("Frame/Empty"), i18n("ryza_tip_no_recipe"))
	setText(slot0_1.layerFormula:Find("Frame/Item/Lock/Text"), i18n("ryza_tip_unlock_all_tools"))
	setText(slot0_1.layerFormula:Find("Bar/Text"), i18n("ryza_tip_select_recipe"))
	setText(slot0_1.layerStoreHouse:Find("Window/Empty"), i18n("ryza_tip_no_item"))
	setText(slot0_1.layerCompositeResult:Find("Window/CountBG/Tip"), i18n("ryza_composite_count"))
	setText(slot0_1.layerMaterialsPreview:Find("Frame/Text"), i18n("ryza_tip_item_access"))
	setText(slot2:Find("IconBG/Lack/Text"), i18n("ryza_ui_show_acess"))
end

slot0_0.SetEnabled = function(slot0, slot1)
	slot0.unlockSystem = slot1
end

slot0_0.SetActivity = function(slot0, slot1)
	slot0.activity = slot1
end

slot3_0 = "ui/AtelierCompositeUI_atlas"
slot4_0 = "ui/AtelierCommonUI_atlas"

slot0_0.preload = function(slot0_1, slot1)
	table.ParallelIpairsAsync({
		slot3_0,
		slot4_0
	}, function (slot0, slot1, slot2)
		slot0_1._loader:StoreBundle(slot1, slot2)
	end, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	for slot6, slot7 in ipairs({
		slot3_0,
		slot4_0,
		"ui/laisha_ui_huo_o",
		"ui/laisha_ui_huo_6",
		"ui/laisha_ui_bing_o",
		"ui/laisha_ui_bing_6",
		"ui/laisha_ui_lei_o",
		"ui/laisha_ui_lei_6",
		"ui/laisha_ui_feng_o",
		"ui/laisha_ui_feng_6",
		"ui/laisha_ui_sairen_o",
		"ui/laisha_ui_sairen_6",
		"ui/laisha_ui_wupinshanguang",
		"ui/laisha_ui_jiesuo",
		"ui/laisha_ui_lianjie01",
		"ui/laisha_ui_lianjie02",
		"ui/laisha_ui_lianjie_qiehuan",
		"ui/laisha_ui_wupinzhiru",
		"ui/laisha_ui_baoshi"
	}) do
		if noEmptyStr(slot7) and not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.contextData.filterType = slot0_0.FilterAll

	table.Foreach(slot0_1.formulaFilterButtons, function (slot0_2, slot1)
		onButton(slot0_1, slot1, function ()
			if slot0_1.contextData.filterType == slot0_0.FilterAll then
				slot0_1.contextData.filterType = bit.lshift(1, slot0_2 - 1)
			else
				slot0_1.contextData.filterType = bit.bxor(slot0_1.contextData.filterType, bit.lshift(1, slot0_2 - 1))

				if slot0_1.contextData.filterType == 0 then
					slot0_1.contextData.filterType = slot0_0.FilterAll
				end
			end

			slot0_1:UpdateFilterButtons()
			slot0_1:FilterFormulas()
			slot0_1:UpdateFormulaList()
		end, SFX_PANEL)
	end)
	onToggle(slot0_1, slot0_1.layerFormula:Find("Frame/Filter/Toggle"), function (slot0)
		slot0_1.showOnlyComposite = slot0

		slot0_1:FilterFormulas()
		slot0_1:UpdateFormulaList()
	end)
	onButton(slot0_1, slot0_1.layerFormulaOverlay:Find("Description/List"), function ()
		slot0_1:HideFormulaDetail()

		slot0_1.contextData.formulaId = nil

		slot0_1:ShowFormulaList()
	end)
	onButton(slot0_1, slot0_1._tf:Find("Top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("ryza_composite_help_tip")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.layerMaterialSelect:Find("BG"), function ()
		slot0_1:CloseCandicatePanel()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.layerCompositeConfirm:Find("BG"), function ()
		slot0_1:HideCompositeConfirmWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.layerCompositeConfirm:Find("Window/Cancel"), function ()
		slot0_1:HideCompositeConfirmWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.layerCompositeResult:Find("BG"), function ()
		slot0_1:HideCompositeResult()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/StoreHouse"), function ()
		slot0_1.contextData.showStoreHouse = true

		slot0_1:ShowStoreHouseWindow()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.layerStoreHouse:Find("Window/Close"), function ()
		slot0_1:CloseStoreHouseWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.layerStoreHouse:Find("BG"), function ()
		slot0_1:CloseStoreHouseWindow()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.layerMaterialsPreview:Find("BG"), function ()
		slot0_1:HideMaterialsPreview()
	end, SFX_CANCEL)
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1.top)

	if not slot0_1.unlockSystem then
		setActive(slot0_1.layerEmpty, true)
		setActive(slot0_1.painting, false)
	else
		if slot0_1.contextData.formulaId then
			slot0_1:ShowFormulaDetail(slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId])
		else
			slot0_1:DispalyChat({
				"ryza_atellier1"
			})
			slot0_1:ShowFormulaList()
		end

		if slot0_1.contextData.showStoreHouse then
			slot0_1:ShowStoreHouseWindow()
		end
	end

	if slot0_1.unlockSystem and PlayerPrefs.GetInt("first_enter_ryza_atelier_" .. getProxy(PlayerProxy):getRawData().id, 0) == 0 then
		triggerButton(slot0_1._tf:Find("Top/Help"))
		PlayerPrefs.SetInt("first_enter_ryza_atelier_" .. getProxy(PlayerProxy):getRawData().id, 1)
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.animating then
		return true
	end

	if slot0:CloseStoreHouseWindow() then
		return true
	end

	if slot0:HideMaterialsPreview() then
		return true
	end

	if slot0:HideCompositeResult() then
		return true
	end

	if slot0:HideCompositeConfirmWindow() then
		return true
	end

	if slot0:HideCandicatePanel() then
		return true
	end

	if slot0:HideFormulaDetail() then
		slot0.contextData.formulaId = nil

		slot0:ShowFormulaList()

		return true
	end

	slot0:emit(slot0_0.ON_BACK_PRESSED)
end

slot0_0.UpdateFilterButtons = function(slot0_1)
	table.Foreach(slot0_1.formulaFilterButtons, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.contextData.filterType ~= slot0_0.FilterAll

		setActive(slot1:Find("Selected"), slot2 and bit.band(slot0_1.contextData.filterType, bit.lshift(1, slot0 - 1)) > 0)
	end)
end

slot0_0.AddIdleTimer = function(slot0_1)
	slot0_1:RemoveIdleTimer()

	slot0_1.idleTimer = Timer.New(function ()
		slot0_1:DispalyChat({
			"ryza_atellier1"
		})
		slot0_1:AddIdleTimer()
	end, 8 + math.random() * 4)

	slot0_1.idleTimer:Start()
end

slot0_0.RemoveIdleTimer = function(slot0)
	if not slot0.idleTimer then
		return
	end

	slot0.idleTimer:Stop()

	slot0.idleTimer = nil
end

slot0_0.ShowFormulaList = function(slot0)
	slot0:AddIdleTimer()
	setActive(slot0.layerFormula, true)
	setParent(slot0.layerFormula, slot0.top)
	slot0.layerFormula:SetSiblingIndex(0)
	slot0:UpdateFilterButtons()
	slot0:FilterFormulas()
	slot0:UpdateFormulaList()
end

slot0_0.HideFormulaList = function(slot0)
	if not slot0.layerFormula then
		return
	end

	slot0:RemoveIdleTimer()
	setParent(slot0.layerFormula, slot0._tf)
	setActive(slot0.layerFormula, false)

	return true
end

slot0_0.FilterFormulas = function(slot0_1)
	local slot2, slot5, slot6, slot1_1
	slot0_1.filterFormulas = {}
	slot1_1 = slot0_1.contextData.filterType

	slot2 = function(slot0)
		local slot2
		if slot1_1 == slot0_0.FilterAll then
			return true
		end

		slot2 = slot0:GetType()

		return switch(slot2, {
			[slot1_0.TYPE.EQUIP] = function ()
				return bit.band(slot1_1, 1) > 0
			end,
			[slot1_0.TYPE.ITEM] = function ()
				return bit.band(slot1_1, 2) > 0
			end,
			[slot1_0.TYPE.TOOL] = function ()
				return bit.band(slot1_1, 4) > 0
			end,
			[slot1_0.TYPE.OTHER] = function ()
				return bit.band(slot1_1, 4) > 0
			end
		})
	end

	slot5 = slot0_1.activity
	slot6 = slot5

	for slot6, slot7 in ipairs(_.values(slot5.GetFormulas(slot6))) do
		if slot2(slot7) and (not slot0_1.showOnlyComposite or slot7:IsAvaliable() and slot1_0.IsFormualCanComposite(slot7, slot0_1.activity)) then
			table.insert(slot0_1.filterFormulas, slot7)
		end
	end

	table.sort(slot0_1.filterFormulas, function (slot0, slot1)
		local slot8, slot9
		for slot6, slot7 in ipairs({
			function (slot0)
				return slot0:IsAvaliable() and 0 or 1
			end,
			function (slot0)
				if slot0:GetType() ~= slot1_0.TYPE.TOOL and not slot0_1.activity:IsCompleteAllTools() then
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

slot0_0.UpdateFormulaList = function(slot0)
	slot1 = #slot0.filterFormulas == 0

	setActive(slot0.layerFormula:Find("Frame/Empty"), slot1)
	setActive(slot0.layerFormula:Find("Frame/ScrollView"), not slot1)
	slot0.formulaRect:SetTotalCount(#slot0.filterFormulas)
end

slot5_0 = {
	[slot1_0.TYPE.EQUIP] = "ryza_word_equip",
	[slot1_0.TYPE.ITEM] = "word_item",
	[slot1_0.TYPE.TOOL] = "word_tool",
	[slot1_0.TYPE.OTHER] = "word_other"
}

slot0_0.UpdateFormulaItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot8, slot4_1, slot7_1, slot9_1
	slot3 = tf(slot2)
	slot4_1 = slot0_1.filterFormulas[slot1]
	slot5 = slot4_1:GetProduction()
	slot8 = slot3:Find("BG/Icon")

	slot0_1:UpdateRyzaDrop(slot8, {
		type = slot5[1],
		id = slot5[2]
	}, true)

	slot7_1 = slot4_1:GetType() ~= slot1_0.TYPE.TOOL and not slot0_1.activity:IsCompleteAllTools()

	setActive(slot3:Find("Lock"), slot7_1)
	setActive(slot3:Find("BG"), not slot7_1)
	setText(slot3:Find("BG/Type"), i18n(slot5_0[slot4_1:GetType()]))
	setScrollText(slot3:Find("BG/Name/Text"), slot4_1:GetName())

	slot8 = nil
	slot8 = slot4_1:GetMaxLimit() > 0 and slot4_1:GetMaxLimit() - slot4_1:GetUsedCount() .. "/" .. slot4_1:GetMaxLimit() or "∞"
	slot9_1 = slot4_1:IsAvaliable()

	setActive(slot3:Find("BG/Count"), slot9_1)
	setActive(slot3:Find("Completed"), not slot9_1)

	if slot9_1 then
		setTextColor(slot3:Find("BG/Count"), SummerFeastScene.TransformColor(slot1_0.IsFormualCanComposite(slot4_1, slot0_1.activity) and "4fb3a3" or "d55a54"))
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

		slot0_1:HideFormulaList()
		slot0_1:ShowFormulaDetail(slot4_1)
		slot0_1:DispalyChat({
			"ryza_atellier2",
			"ryza_atellier3",
			"ryza_atellier4"
		})
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_1")
	end, SFX_PANEL)
end

slot0_0.UpdateRyzaDrop = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot5
	updateDrop(slot1, slot2_1)
	SetCompomentEnabled(slot1:Find("icon_bg"), typeof(Image), false)
	setActive(slot1:Find("bg"), false)
	setActive(slot1:Find("icon_bg/frame"), false)
	setActive(slot1:Find("icon_bg/stars"), false)

	slot4 = slot2_1:getConfig("rarity")

	if slot2_1.type == DROP_TYPE_EQUIP or slot2_1.type == DROP_TYPE_EQUIPMENT_SKIN then
		slot4 = slot4 - 1
	end

	slot5 = "icon_frame_" .. slot4

	if slot3 then
		slot5 = slot5 .. "_small"
	end

	slot0_1._loader:GetImageSprite(slot4_0, slot5, slot1)

	if slot2_1.type == DROP_TYPE_EQUIP or slot2_1.type == DROP_TYPE_SPWEAPON then
		onButton(slot0_1, slot1, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot2_1)
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end
end

slot6_0 = {
	[slot2_0.TYPE.BASE] = "circle",
	[slot2_0.TYPE.NORMAL] = "hexagon",
	[slot2_0.TYPE.SAIREN] = "doubleHexagon",
	[slot2_0.TYPE.ANY] = "anyHexagon"
}

slot0_0.ShowFormulaDetail = function(slot0_1, slot1)
	local slot4
	setActive(slot0_1.layerFormulaDetail, true)
	setParent(slot0_1.layerFormulaOverlay, slot0_1.top)
	slot0_1.layerFormulaOverlay:SetSiblingIndex(0)
	setParent(slot0_1.painting, slot0_1.layerFormulaOverlay)
	slot0_1.painting:SetSiblingIndex(0)

	if not slot0_1.nodePools then
		slot4 = slot0_1.layerFormulaDetail
		slot4 = slot0_1.layerFormulaDetail
		slot4 = slot0_1.layerFormulaDetail
		slot4 = slot0_1.layerFormulaDetail
		slot0_1.nodePools = {
			circle = PoolUtil.New(slot4:Find("CircleNode").gameObject, 100),
			hexagon = PoolUtil.New(slot4:Find("HexagonNode").gameObject, 100),
			anyHexagon = PoolUtil.New(slot4:Find("AnyHexagonNode").gameObject, 100),
			doubleHexagon = PoolUtil.New(slot4:Find("DoubleHexagonNode").gameObject, 100)
		}

		table.Foreach(slot0_1.nodePools, function (slot0, slot1)
			setActive(slot1.prefab, false)
		end)
	end

	slot0_1.pluralRoot = slot0_1.pluralRoot or pg.PoolMgr.GetInstance().root
	slot0_1.nodeList = slot0_1.nodeList or {}

	_.each(slot0_1.nodeList, function (slot0)
		SetCompomentEnabled(tf(slot0.GO):Find("Item"), typeof(Image), false)

		if not slot0_1.nodePools[slot6_0[slot0.Data:GetType()]]:Enqueue(go(slot0.GO)) then
			setParent(go(slot0.GO), slot0_1.pluralRoot)
			setActive(go(slot0.GO), false)
		end
	end)
	table.clean(slot0_1.nodeList)
	slot0_1:InitFormula(slot1)
end

slot0_0.HideFormulaDetail = function(slot0)
	if not isActive(slot0.layerFormulaDetail) then
		return
	end

	slot0:HideCandicatePanel()
	setParent(slot0.painting, slot0._tf)
	slot0.painting:SetSiblingIndex(1)
	setParent(slot0.layerFormulaOverlay, slot0.layerFormulaDetail)
	setActive(slot0.layerFormulaDetail, false)

	return true
end

slot7_0 = {
	{
		0,
		1
	},
	{
		-1,
		1
	},
	{
		-1,
		0
	},
	{
		0,
		-1
	},
	{
		1,
		-1
	},
	{
		1,
		0
	}
}
slot8_0 = {
	[slot1_0.TYPE.EQUIP] = "text_equip",
	[slot1_0.TYPE.ITEM] = "text_item",
	[slot1_0.TYPE.TOOL] = "text_other",
	[slot1_0.TYPE.OTHER] = "text_other"
}

slot0_0.InitFormula = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot7, slot5_1, slot8_1, slot11_1, slot9_1, slot10_1
	slot0_1.contextData.formulaId = slot1_1:GetConfigID()
	slot2 = slot0_1.layerFormulaOverlay:Find("Description")
	slot3 = slot0_1._loader

	slot3:GetImageSprite(slot3_0, slot8_0[slot1_1:GetType()], slot2:Find("Type"))
	slot0_1:UpdateRyzaDrop(slot2:Find("Icon"), {
		type = slot1_1:GetProduction()[1],
		id = slot1_1:GetProduction()[2]
	})
	setText(slot2:Find("Name"), slot1_1:GetName())
	setText(slot2:Find("Description/Text"), slot1_1:GetDesc())

	slot4 = tostring(slot1_1:GetMaxLimit() - slot1_1:GetUsedCount())

	if slot1_1:GetMaxLimit() < 0 then
		slot4 = "∞"
	end

	setText(slot2:Find("RestCount/Text"), i18n("ryza_rest_produce_count", slot4))
	setActive(slot0_1.layerMaterialSelect, false)

	slot5_1 = slot0_1.layerFormulaDetail:Find("ScrollView/Content")

	setAnchoredPosition(slot5_1, Vector2.zero)
	_.each(slot1_1:GetCircleList(), function (slot0)
		local slot1, slot2
		slot1 = slot2_0.New({
			configId = slot0
		})
		slot2 = slot0_1.nodePools[slot6_0[slot1:GetType()]]:Dequeue()
		slot2.name = slot0

		setActive(slot2, true)
		setParent(tf(slot2), slot5_1)
		table.insert(slot0_1.nodeList, {
			Change = true,
			Data = slot1,
			GO = slot2
		})
	end)

	slot6 = 280
	slot7 = math.deg2Rad * 30
	slot8_1 = slot6 * Vector2.New(math.cos(slot7), math.sin(slot7))
	slot11_1 = 1
	slot9_1 = slot6 * Vector2(0, slot11_1)
	slot10_1 = Vector2.zero

	slot11_1 = function(slot0_2, slot1_2)
		local slot2
		setAnchoredPosition(slot0_2.GO, slot1_2)

		slot2 = slot0_2.Data:GetNeighbors()
		slot0_2.links = {}

		_.each(slot2, function (slot0)
			local slot1, slot3, slot5, slot6, slot2_3
			slot1 = slot0[1]
			slot2_3 = slot0[2]
			slot3 = slot7_0[slot1]
			slot5 = _.detect(slot0_1.nodeList, function (slot0)
				return slot0.Data:GetConfigID() == slot2_3
			end)
			slot5.prevLink = {
				(slot1 + 2) % 5 + 1,
				slot0_2
			}
			slot0_2.links[slot1] = slot5
			slot6 = slot1_2 + slot3[1] * slot8_1 + slot3[2] * slot9_1

			slot11_1(slot5, slot6)

			slot10_1 = Vector2.Max(slot10_1, -slot6)
			slot10_1 = Vector2.Max(slot10_1, slot6)
		end)
	end

	slot11_1(slot0_1.nodeList[1], Vector2.zero)
	setSizeDelta(slot5_1, (slot10_1 + Vector2.New(slot6, slot6)) * 2)
	onButton(slot0_1, slot0_1.layerFormulaDetail:Find("Composite"), function ()
		if not _.all(slot0_1.nodeList, function (slot0)
			return slot0.Instance
		end) then
			slot0_1:ShowMaterialsPreview()

			return
		end

		if not slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]:IsAvaliable() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_composite_invalid"))

			return
		end

		slot0_1:ShowCompositeConfirmWindow()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.layerFormulaDetail:Find("AutoFill"), function ()
		local slot0_2, slot1_2, slot2_2, slot3_2, slot4_2, slot5_2, slot6_2, slot7_2, slot8_2
		slot0_2 = {}
		slot1_2 = slot0_1.activity:GetItems()

		slot2_2 = function(slot0)
			local slot1
			slot1 = slot0_2[slot0:GetConfigID()]
			slot1 = slot1 or Clone(slot1_2[slot0:GetConfigID()])

			assert(slot1, "Using Unexist material")

			slot1.count = slot1.count - 1
			slot0_2[slot0:GetConfigID()] = slot1
		end

		slot3_2 = {}

		_.each(slot0_1.nodeList, function (slot0)
			if slot0.Instance then
				slot2_2(slot0.Instance)
			else
				table.insert(slot3_2, slot0)
			end
		end)

		if #slot3_2 <= 0 then
			return
		end

		slot4_2 = true

		slot5_2 = function()
			if not slot4_2 then
				return
			end

			slot0_1:DispalyChat({
				"ryza_atellier5",
				"ryza_atellier6",
				"ryza_atellier7"
			})

			slot4_2 = false
		end

		slot6_2 = false
		slot7_2 = nil

		slot8_2 = function()
			local slot0, slot1
			if slot7_2 and coroutine.status(slot7_2) == "suspended" then
				slot0, slot1 = coroutine.resume(slot7_2)

				assert(slot0, debug.traceback(slot7_2, slot1))
			end
		end

		slot7_2 = coroutine.create(function ()
			_.each(slot3_2, function (slot0)
				local slot1, slot2, slot3
				slot1 = slot0.Data

				if slot1:GetType() == slot2_0.TYPE.BASE or slot1:GetType() == slot2_0.TYPE.SAIREN then
					slot2 = slot1:GetLimitItemID()
					slot3 = slot0_2[slot2]
					slot3 = slot3 or slot1_2[slot2]

					if slot3 and slot3.count > 0 then
						slot2_2(slot3)
						slot5_2()
						slot0_1:FillNodeAndPlayAnim(slot0, AtelierMaterial.New({
							count = 1,
							configId = slot2
						}), slot8_2, true)
						coroutine.yield()
					else
						slot6_2 = true
					end
				end
			end)

			if not slot6_2 then
				local slot0_3, slot1_3, slot2_3, slot3_3, slot4_3, slot5_3
				slot0_3 = false
				slot1_3 = false

				slot0_1:DisPlayUnlockEffect(function ()
					slot0_3 = true

					if slot1_3 then
						slot8_2()
					end
				end)

				if not slot0_3 then
					slot1_3 = true

					coroutine.yield()
				end

				slot2_3 = true

				slot3_3 = function()
					if not slot2_3 then
						return
					end

					pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_5")

					slot2_3 = false
				end

				slot4_3 = AtelierMaterial.bindConfigTable()

				slot5_3 = function(slot0)
					local slot1, slot7
					slot1 = slot0.Data

					for slot5, slot6 in ipairs(slot4_3.all) do
						slot7 = slot0_2[slot6]
						slot7 = slot7 or slot1_2[slot6]

						if slot7 and slot7.count > 0 and slot7:IsNormal() and slot1:CanUseMaterial(slot7, slot1_1) then
							slot2_2(slot7)
							slot5_2()
							slot3_3()
							slot0_1:FillNodeAndPlayAnim(slot0, AtelierMaterial.New({
								count = 1,
								configId = slot7:GetConfigID()
							}), true)

							return
						end
					end

					slot6_2 = true
				end

				_.each(slot3_2, function (slot0)
					if slot0.Data:GetType() == slot2_0.TYPE.NORMAL then
						slot5_3(slot0)
					end
				end)
				_.each(slot3_2, function (slot0)
					if slot0.Data:GetType() == slot2_0.TYPE.ANY then
						slot5_3(slot0)
					end
				end)
			end

			if slot6_2 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_material_not_enough"))
			end

			slot0_1:UpdateFormulaDetail()
		end)

		slot8_2()
	end, SFX_PANEL)
	slot0_1:UpdateFormulaDetail()
end

slot0_0.CleanNodeInstance = function(slot0)
	local slot1
	slot1 = slot0.activity:GetFormulas()[slot0.contextData.formulaId]

	if not slot1:IsAvaliable() then
		slot0:HideFormulaDetail()

		slot0.contextData.formulaId = nil

		slot0:ShowFormulaList()

		return
	end

	_.each(slot0.nodeList, function (slot0)
		slot0.Instance = nil
		slot0.Change = true
	end)
	slot0:ShowFormulaDetail(slot1)
end

slot0_0.UpdateFormulaDetail = function(slot0_1)
	local slot1_1, slot2_1, slot4_1
	slot1_1 = 0
	slot2_1 = 0
	slot0_1.unlockAllBase = true

	_.each(slot0_1.nodeList, function (slot0)
		slot1_1 = slot1_1 + 1
		slot2_1 = slot2_1 + (slot0.Instance and 1 or 0)
		slot0_1.unlockAllBase = slot0_1.unlockAllBase and (slot0.Data:GetType() ~= slot2_0.TYPE.BASE and slot0.Data:GetType() ~= slot2_0.TYPE.SAIREN or slot0.Instance)
	end)
	_.each(slot0_1.nodeList, function (slot0)
		local slot1
		slot1 = not slot0_1.unlockAllBase and slot0.Data:GetType() ~= slot2_0.TYPE.BASE and slot0.Data:GetType() ~= slot2_0.TYPE.SAIREN
		slot0.ChangeLock = slot0.ChangeLock or tobool(slot0.Lock) and not slot1
		slot0.Lock = slot1
	end)

	slot4_1 = slot0_1.unlockAllBase ~= tobool(slot0_1.unlockAllBase)

	_.each(slot0_1.nodeList, function (slot0)
		if slot4_1 then
			slot0.Change = true
		end

		slot0_1:UpdateNodeView(slot0)
	end)
	setText(slot0_1.layerFormulaDetail:Find("Bar/Text"), i18n("ryza_tip_put_materials", slot2_1, slot1_1))
	setGray(slot0_1.layerFormulaDetail:Find("AutoFill"), not slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]:IsAvaliable())
	setActive(slot0_1.layerFormulaDetail:Find("Composite/Disabled"), slot2_1 < slot1_1)
end

slot9_0 = {
	[slot2_0.ELEMENT_TYPE.PYRO] = "laisha_ui_huo",
	[slot2_0.ELEMENT_TYPE.CRYO] = "laisha_ui_bing",
	[slot2_0.ELEMENT_TYPE.ELECTRO] = "laisha_ui_lei",
	[slot2_0.ELEMENT_TYPE.ANEMO] = "laisha_ui_feng",
	[slot2_0.ELEMENT_TYPE.SAIREN] = "laisha_ui_sairen"
}
slot10_0 = "laisha_ui_wupinshanguang"
slot11_0 = "laisha_ui_jiesuo"
slot12_0 = {
	"laisha_ui_lianjie01",
	"laisha_ui_lianjie02",
	"laisha_ui_lianjie_qiehuan"
}

slot0_0.UpdateNodeView = function(slot0_1, slot1_1)
	local slot4, slot6, slot9, slot12, slot2_1, slot3_1, slot5_1, slot7_1, slot8_1
	slot2_1 = tf(slot1_1.GO)

	for slot6 = 1, 6 do
		setActive(slot2_1:Find("Links"):GetChild(slot6 - 1), false)
	end

	slot3_1 = slot1_1.Data

	_.each(slot3_1:GetNeighbors(), function (slot0)
		setActive(slot2_1:Find("Links"):GetChild(slot0[1] - 1), true)
	end)

	slot4 = slot3_1:GetElementName()
	slot5_1 = slot1_1.Lock

	setActive(slot2_1:Find("Lock"), slot5_1)

	if slot5_1 then
		if slot3_1:GetType() ~= slot2_0.TYPE.ANY then
			slot0_1._loader:GetImageSprite(slot4_0, "element_" .. slot4, slot2_1:Find("Lock/Require/Icon"))
		end

		setText(slot2_1:Find("Lock/Require/Text"), "X" .. slot3_1:GetLevel())
	end

	for slot9 = 3, slot3_1:GetLevel() + 1, -1 do
		slot0_1._loader:GetImageSprite(slot3_0, "slot_BLOCKED", slot2_1:Find("Slots"):GetChild(slot9 - 1):Find("Image"))
	end

	slot6 = slot1_1.Instance

	if not slot6 then
		if slot3_1:GetType() == slot2_0.TYPE.ANY then
			setActive(slot2_1:Find("All"), true)
		else
			setActive(slot2_1:Find("Icon"), true)
			slot0_1._loader:GetImageSprite(slot3_0, "icon_" .. slot4, slot2_1:Find("Icon"), true)
		end

		setActive(slot2_1:Find("Item"), false)

		if slot3_1:GetType() == slot2_0.TYPE.BASE or slot3_1:GetType() == slot2_0.TYPE.SAIREN then
			slot7_1 = AtelierMaterial.New({
				configId = slot3_1:GetLimitItemID()
			})

			setActive(slot2_1:Find("Name"), true)
			setScrollText(slot2_1:Find("Name/Rect/Text"), slot7_1:GetName())
		else
			setActive(slot2_1:Find("Name"), false)
		end

		for slot10 = 1, slot3_1:GetLevel() do
			slot0_1._loader:GetImageSprite(slot3_0, "slot_NULL", slot2_1:Find("Slots"):GetChild(slot10 - 1):Find("Image"))
		end
	else
		slot8_1 = slot2_0.ELEMENT_NAME[slot3_1:GetRingElement(slot6)]

		if slot3_1:GetType() == slot2_0.TYPE.ANY then
			setActive(slot2_1:Find("All"), false)
		else
			setActive(slot2_1:Find("Icon"), false)
		end

		setActive(slot2_1:Find("Item"), true)

		slot9 = nil
		slot9 = (slot3_1:GetType() ~= slot2_0.TYPE.BASE and slot3_1:GetType() ~= slot2_0.TYPE.SAIREN or slot6:GetBaseCircleTransform()) and slot6:GetNormalCircleTransform()

		setLocalScale(slot2_1:Find("Item"), Vector3.New(unpack(slot9, 1, 3)))
		setAnchoredPosition(slot2_1:Find("Item"), Vector2.New(unpack(slot9, 4, 5)))
		slot0_1._loader:GetImageSprite(slot6:GetIconPath(), "", slot2_1:Find("Item"), true)
		setActive(slot2_1:Find("Name"), true)
		setScrollText(slot2_1:Find("Name/Rect/Text"), slot6:GetName())

		for slot13 = 1, slot3_1:GetLevel() do
			slot0_1._loader:GetImageSprite(slot3_0, "slot_" .. slot8_1, slot2_1:Find("Slots"):GetChild(slot13 - 1):Find("Image"))
		end
	end

	slot7_1 = slot2_1:Find("Ring")

	setImageColor(slot7_1, slot3_1:GetElementRingColor(slot6))

	if slot1_1.Change then
		slot8_1 = slot1_1.Data:GetRingElement(slot6)

		if slot5_1 then
			slot8_1 = nil
		end

		slot0_1._loader:RemoveInst(slot7_1)

		if slot9_0[slot8_1] then
			slot0_1._loader:RegisterInst(slot7_1, slot0_1._loader:GetPrefab("ui/" .. slot9_0[slot8_1] .. (slot1_1.Data:GetType() == slot2_0.TYPE.BASE and "_o" or "_6"), "", true, function (slot0)
				setParent(slot0, slot7_1)
				setAnchoredPosition(slot0, Vector2.zero)
			end))
		end

		table.Foreach(slot1_1.links, function (slot0, slot1)
			local slot3, slot4, slot7, slot2_2
			slot2_2 = slot2_1:Find("Links/" .. slot0)
			slot3 = slot12_0[3]

			if slot1.Lock and slot5_1 then
				slot3 = slot12_0[1]
			elseif not slot1.Lock and not slot5_1 then
				slot3 = slot12_0[2]
			end

			slot4 = slot0_1._loader

			slot4:RemoveInst(slot7_1)

			slot4 = slot0_1._loader
			slot7 = slot0_1._loader

			slot4:RegisterInst(slot7_1, slot7:GetPrefab("ui/" .. slot3, "", true, function (slot0)
				setParent(slot0, slot2_2:Find("Link"))
				setAnchoredPosition(slot0, Vector2.New(0, -15))
			end))
		end)

		slot1_1.Change = nil
	end

	if slot1_1.ChangeInstance then
		slot8_1 = slot2_1:Find("Item")

		slot0_1._loader:RemoveInst(slot2_1)

		if slot6 then
			slot9 = slot0_1._loader
			slot12 = slot0_1._loader

			slot9:RegisterInst(slot2_1, slot12:GetPrefab("ui/" .. slot10_0, "", true, function (slot0)
				setParent(slot0, slot8_1)
				setAnchoredPosition(slot0, Vector2.zero)
			end))
		end

		slot1_1.ChangeInstance = nil
	end

	onButton(slot0_1, slot2_1, function ()
		local slot0, slot1, slot2, slot3
		if slot5_1 then
			return
		end

		slot0 = slot0_1.layerMaterialSelect:Find("TargetBG")
		slot0.localRotation = Quaternion.identity
		slot1 = slot3_1:GetType() == slot2_0.TYPE.BASE and 300 or 245

		setSizeDelta(slot0, {
			x = slot1,
			y = slot1
		})

		slot2 = slot0_1.layerMaterialSelect:Find("Target")

		slot0_1:ShowCandicatePanel()

		slot3 = tf(Instantiate(slot2_1))

		SetCompomentEnabled(slot3, typeof(Button), false)
		setParent(slot3, slot2)
		setAnchoredPosition(slot3, Vector2.zero)

		for slot7 = 1, 6 do
			setActive(slot3:Find("Links"):GetChild(slot7 - 1), false)
		end

		setAnchoredPosition(slot0_1.layerFormulaDetail:Find("ScrollView/Content"), slot2.anchoredPosition - (slot2_1.anchoredPosition + slot0_1.layerFormulaDetail:Find("ScrollView").anchoredPosition))

		slot0_1.candicateTarget = slot1_1

		GetComponent(slot0, typeof(Animator)):SetBool("Selecting", true)
		slot0_1:UpdateCandicatePanel()
	end, SFX_PANEL)
end

slot0_0.FillNodeAndPlayAnim = function(slot0_1, slot1_1, slot2, slot3_1, slot4_1)
	local slot5_1, slot6_1
	slot0_1:LoadingOn()

	slot1_1.ChangeInstance = slot1_1.ChangeInstance or tobool(slot1_1.Instance) ~= tobool(slot2)
	slot1_1.Instance = slot2
	slot1_1.Change = true
	slot5_1 = {}
	slot6_1 = {}

	seriesAsync({
		function (slot0)
			table.ParallelIpairsAsync({
				"ui/laisha_ui_wupinzhiru",
				"ui/laisha_ui_baoshi"
			}, function (slot0_3, slot1, slot2_3)
				slot5_1[slot0_3] = slot0_1._loader:GetPrefab(slot1, "", true, function (slot0)
					setParent(slot0, tf(slot1_1.GO))
					setAnchoredPosition(slot0, Vector2.zero)

					slot6_1[slot0_3] = slot0

					setActive(slot0, false)
					slot2_3()
				end)
			end, slot0)
		end,
		function (slot0_2)
			setActive(slot6_1[1], true)
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				if not slot4_1 then
					slot0_1:UpdateFormulaDetail()
				else
					slot0_1:UpdateNodeView(slot1_1)
				end

				pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_4")
				slot0_2()
			end, 0.2, nil)
		end,
		function (slot0_2)
			setActive(slot6_1[2], true)
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 0.5, nil)
		end,
		function (slot0)
			slot0_1._loader:CancelRequest(slot5_1[1])
			slot0_1._loader:CancelRequest(slot5_1[2])
			slot0_1:LoadingOff()
			existCall(slot3_1)
		end
	})
end

slot0_0.DisPlayUnlockEffect = function(slot0_1, slot1_1)
	local slot2_1
	slot0_1.unlockAllBase = true

	_.each(slot0_1.nodeList, function (slot0)
		slot0_1.unlockAllBase = slot0_1.unlockAllBase and (slot0.Data:GetType() ~= slot2_0.TYPE.BASE and slot0.Data:GetType() ~= slot2_0.TYPE.SAIREN or slot0.Instance)
	end)
	_.each(slot0_1.nodeList, function (slot0)
		local slot1
		slot1 = not slot0_1.unlockAllBase and slot0.Data:GetType() ~= slot2_0.TYPE.BASE and slot0.Data:GetType() ~= slot2_0.TYPE.SAIREN
		slot0.ChangeLock = slot0.ChangeLock or tobool(slot0.Lock) and not slot1
		slot0.Lock = slot1
	end)

	if not _.any(slot0_1.nodeList, function (slot0)
		return slot0.ChangeLock
	end) then
		existCall(slot1_1)

		return
	end

	slot0_1:LoadingOn()

	slot2_1 = {}

	_.each(slot0_1.nodeList, function (slot0)
		local slot2, slot1_2
		slot1_2 = tf(slot0.GO)

		if slot0.ChangeLock then
			if slot0.prevLink then
				slot0.prevLink[2].Change = true
			end

			slot2 = slot0_1._loader

			table.insert(slot2_1, slot2:GetPrefab("ui/" .. slot11_0, "", true, function (slot0)
				setParent(slot0, slot1_2)
				setAnchoredPosition(slot0, Vector2.zero)
			end))

			slot0.ChangeLock = nil
		end
	end)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_3")
	end, 0.7, nil)
	slot0_1:managedTween(LeanTween.delayedCall, function ()
		_.each(slot2_1, function (slot0)
			slot0_1._loader:CancelRequest(slot0)
		end)
		slot0_1:LoadingOff()
		existCall(slot1_1)
	end, 1.7, nil)
end

slot0_0.ShowCandicatePanel = function(slot0)
	slot0:DispalyChat({
		"ryza_atellier2",
		"ryza_atellier3",
		"ryza_atellier4"
	})
	pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_1")
	pg.UIMgr.GetInstance():BlurPanel(slot0.top)
	setActive(slot0.layerMaterialSelect, true)
	SetCompomentEnabled(slot0.layerFormulaDetail:Find("ScrollView"), typeof(ScrollRect), false)
	removeAllChildren(slot0.layerMaterialSelect:Find("Target"))
end

slot0_0.CloseCandicatePanel = function(slot0_1)
	local slot1_1
	slot0_1:LoadingOn()

	slot1_1 = GetComponent(slot0_1.layerMaterialSelect:Find("TargetBG"), typeof(DftAniEvent))

	slot1_1:SetEndEvent(function ()
		slot0_1:LoadingOff()
		slot0_1:HideCandicatePanel()
		slot1_1:SetEndEvent(nil)
	end)
	GetComponent(slot0_1.layerMaterialSelect:Find("TargetBG"), typeof(Animator)):SetBool("Selecting", false)
end

slot0_0.HideCandicatePanel = function(slot0)
	if not isActive(slot0.layerMaterialSelect) then
		return
	end

	pg.UIMgr.GetInstance():OverlayPanel(slot0.top)
	slot0.painting:SetSiblingIndex(1)
	setActive(slot0.layerMaterialSelect, false)
	removeAllChildren(slot0.layerMaterialSelect:Find("Target"))
	SetCompomentEnabled(slot0.layerFormulaDetail:Find("ScrollView"), typeof(ScrollRect), true)

	slot0.candicateTarget = nil

	return true
end

slot0_0.UpdateCandicatePanel = function(slot0_1)
	local slot4, slot1_1, slot2_1
	slot0_1.candicates = {}
	slot1_1 = slot0_1.activity:GetItems()
	slot2_1 = slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]
	slot4 = _.map(AtelierMaterial.bindConfigTable().all, function (slot0_2)
		local slot1
		slot1 = slot1_1[slot0_2]
		slot1 = slot1 or AtelierMaterial.New({
			configId = slot0_2
		})

		if slot0_1.candicateTarget.Data:CanUseMaterial(slot1, slot2_1) then
			if slot1_1[slot0_2] then
				slot1 = AtelierMaterial.New({
					configId = slot0_2,
					count = slot1_1[slot0_2].count
				})
				slot1.count = _.reduce(slot0_1.nodeList, slot1.count, function (slot0, slot1)
					if slot1.Instance and slot1.Instance:GetConfigID() == slot0_2 then
						slot0 = slot0 - 1
					end

					return slot0
				end)
			end

			return slot1
		end
	end)

	table.sort(slot4, function (slot0, slot1)
		if slot0.count * slot1.count == 0 and slot0.count - slot1.count ~= 0 then
			return slot0.count < slot1.count
		else
			return slot0:GetConfigID() < slot1:GetConfigID()
		end
	end)
	_.each(slot4, function (slot0)
		local slot4
		slot4 = 1

		for slot4 = 1, math.max(slot0.count, slot4) do
			table.insert(slot0_1.candicates, slot0)
		end
	end)
	slot0_1.candicatesRect:SetTotalCount(#slot0_1.candicates, 0)
end

slot0_0.UpdateCandicateItem = function(slot0_1, slot1, slot2)
	local slot3, slot4_1, slot5_1
	slot3 = tf(slot2)
	slot4_1 = slot0_1.candicates[slot1]

	slot0_1:UpdateRyzaItem(slot3:Find("IconBG"), slot4_1, true)

	slot5_1 = slot4_1.count <= 0

	setActive(slot3:Find("IconBG/Lack"), slot5_1)
	onButton(slot0_1, slot3, function ()
		if slot5_1 then
			slot4_1 = CreateShell(slot4_1)
			slot4_1.count = false

			slot0_1:ShowItemDetail(slot4_1)
		else
			local slot0_2
			slot0_1:DispalyChat({
				"ryza_atellier5",
				"ryza_atellier6",
				"ryza_atellier7"
			})
			pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_2")

			slot0_2 = slot0_1.candicateTarget

			slot0_1:HideCandicatePanel()
			seriesAsync({
				function (slot0)
					slot0_1:FillNodeAndPlayAnim(slot0_2, AtelierMaterial.New({
						count = 1,
						configId = slot4_1:GetConfigID()
					}), slot0, true)
				end,
				function (slot0)
					slot0_1:DisPlayUnlockEffect(slot0)
				end,
				function (slot0)
					slot0_1:UpdateFormulaDetail()
				end
			})
		end
	end, SFX_PANEL)
end

slot0_0.UpdateRyzaItem = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = "icon_frame_" .. slot2:GetRarity()

	if slot3 then
		slot4 = slot4 .. "_small"
	end

	slot0._loader:GetImageSprite(slot4_0, slot4, slot1)
	slot0._loader:GetImageSprite(slot2:GetIconPath(), "", slot1:Find("Icon"))

	if not IsNil(slot1:Find("Lv")) then
		setText(slot1:Find("Lv/Text"), slot2:GetLevel())
	end

	slot5 = slot2:GetProps()

	for slot10, slot11 in ipairs(CustomIndexLayer.Clone2Full(slot1:Find("List"), #slot5)) do
		slot0._loader:GetImageSprite(slot4_0, "element_" .. slot2_0.ELEMENT_NAME[slot5[slot10]], slot11)
	end

	if not IsNil(slot1:Find("Text")) then
		setText(slot1:Find("Text"), slot2.count)
	end
end

slot0_0.ShowItemDetail = function(slot0, slot1)
	slot0:emit(AtelierMaterialDetailMediator.SHOW_DETAIL, slot1)
end

slot13_0 = 41
slot14_0 = 5

slot0_0.ShowCompositeConfirmWindow = function(slot0_1)
	local slot4, slot5, slot6, slot7, slot10, slot14, slot1_1, slot2_1, slot3_1, slot9_1, slot11_1, slot12_1
	setActive(slot0_1.layerCompositeConfirm, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.layerCompositeConfirm)

	slot1_1 = 1
	slot2_1 = {}
	slot3_1 = {}

	_.each(slot0_1.nodeList, function (slot0)
		local slot1
		slot1 = slot0.Instance:GetConfigID()

		table.insert(slot2_1, {
			key = slot0.Data:GetConfigID(),
			value = slot1
		})

		slot3_1[slot1] = (slot3_1[slot1] or 0) + 1
	end)
	onButton(slot0_1, slot0_1.layerCompositeConfirm:Find("Window/Confirm"), function ()
		slot0_1:emit(GAME.COMPOSITE_ATELIER_RECIPE, slot2_1, slot1_1)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3("event:/ui/ryza_atellier_ui_6")
	end, SFX_PANEL)

	slot4 = slot0_1.activity:GetFormulas()[slot0_1.contextData.formulaId]
	slot5 = slot4:GetMaxLimit() ~= 1
	slot6 = slot4:GetMaxLimit() > 0 and slot4:GetMaxLimit() - slot4:GetUsedCount()
	slot6 = slot6 or 10000
	slot7 = slot0_1.activity:GetItems()

	for slot11_1, slot12_1 in pairs(slot3_1) do
		slot6 = math.min(slot6, math.floor((slot7[slot11_1] and slot7[slot11_1].count or 0) / slot12_1))
	end

	slot9_1 = {
		1,
		slot5 and slot6 or 1
	}
	slot10 = Drop.New({
		type = slot4:GetProduction()[1],
		id = slot4:GetProduction()[2]
	})

	slot0_1:UpdateRyzaDrop(slot0_1.layerCompositeConfirm:Find("Window/Icon"), slot10)

	slot11_1 = slot0_1.layerCompositeConfirm:Find("Window/Counters")
	slot12_1 = slot10:getConfig("name")

	setActive(slot11_1, slot5)

	if slot5 then
		local slot13_1
		slot14 = slot0_1.layerCompositeConfirm
		slot14 = slot14:Find("Window/Icon")

		setAnchoredPosition(slot14, {
			y = slot13_0
		})

		slot13_1 = function()
			setText(slot11_1:Find("Number"), slot1_1)
			setText(slot0_1.layerCompositeConfirm:Find("Window/Text"), i18n("ryza_composite_confirm", slot12_1, slot1_1))
		end

		slot13_1()
		onButton(slot0_1, slot11_1:Find("Plus"), function ()
			slot1_1 = slot1_1 + 1
			slot1_1 = math.clamp(slot1_1, slot9_1[1], slot9_1[2])

			if slot1_1 == slot1_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_max_composite_count"))

				return
			end

			slot13_1()
		end)
		onButton(slot0_1, slot11_1:Find("Minus"), function ()
			slot1_1 = slot1_1 - 1
			slot1_1 = math.clamp(slot1_1, slot9_1[1], slot9_1[2])

			slot13_1()
		end)
		onButton(slot0_1, slot11_1:Find("Plus10"), function ()
			slot1_1 = slot1_1 + 10
			slot1_1 = math.clamp(slot1_1, slot9_1[1], slot9_1[2])

			if slot1_1 == slot1_1 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("ryza_tip_max_composite_count"))

				return
			end

			slot13_1()
		end)
		onButton(slot0_1, slot11_1:Find("Minus10"), function ()
			slot1_1 = slot1_1 - 10
			slot1_1 = math.clamp(slot1_1, slot9_1[1], slot9_1[2])

			slot13_1()
		end)

		return
	end

	slot14 = slot0_1.layerCompositeConfirm:Find("Window/Icon")

	setAnchoredPosition(slot14, {
		y = slot14_0
	})
	setText(slot0_1.layerCompositeConfirm:Find("Window/Text"), i18n("ryza_composite_confirm_single", slot12_1, slot1_1))
end

slot0_0.HideCompositeConfirmWindow = function(slot0)
	if not isActive(slot0.layerCompositeConfirm) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.layerCompositeConfirm, slot0._tf)
	setActive(slot0.layerCompositeConfirm, false)

	return true
end

slot15_0 = "laisha_lianjin"

slot0_0.OnCompositeResult = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	slot0_1:LoadingOn()
	slot0_1:DispalyChat({
		"ryza_atellier8",
		"ryza_atellier9"
	})

	slot2_1 = 1.5
	slot3_1 = 0.5

	if slot0_1.CompositeResult then
		slot0_1._loader:CancelRequest(slot0_1.CompositeResult)

		slot0_1.CompositeResult = nil
	end

	slot4 = slot0_1._loader
	slot0_1.CompositeResult = slot4:GetPrefab("ui/" .. slot15_0, "", true, function (slot0_2)
		local slot1
		slot1 = pg.UIMgr.GetInstance()

		slot1:OverlayPanel(tf(slot0_2))
		setAnchoredPosition(slot0_2, Vector2.zero)

		slot1 = slot0_1
		slot1 = slot1:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1._tf, typeof(CanvasGroup)), 0, slot2_1)

		slot1:setFrom(1)

		slot1 = slot0_1
		slot1 = slot1:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1.top, typeof(CanvasGroup)), 0, slot2_1)

		slot1:setFrom(1)

		slot1 = slot0_1
		slot1 = slot1:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1.layerCompositeConfirm, typeof(CanvasGroup)), 0, slot2_1)

		slot1:setFrom(1)

		slot1 = slot0_1

		slot1:managedTween(LeanTween.delayedCall, function ()
			local slot0
			slot0 = slot0_1

			slot0:HideCompositeConfirmWindow()
			setCanvasGroupAlpha(slot0_1.layerCompositeConfirm, 1)

			slot0 = slot0_1

			slot0:CleanNodeInstance()

			slot0 = slot0_1

			slot0:ShowCompositeResult(slot1_1)

			slot0 = slot0_1

			slot0:DispalyChat({
				"ryza_atellier10",
				"ryza_atellier11"
			})

			slot0 = slot0_1
			slot0 = slot0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1._tf, typeof(CanvasGroup)), 1, slot3_1)

			slot0:setFrom(0)

			slot0 = slot0_1
			slot0 = slot0:managedTween(LeanTween.alphaCanvas, nil, GetComponent(slot0_1.top, typeof(CanvasGroup)), 1, slot3_1)

			slot0:setFrom(0)

			slot0 = slot0_1
			slot0 = slot0:managedTween(LeanTween.alphaCanvas, nil, GetOrAddComponent(slot0_1.layerCompositeResult, typeof(CanvasGroup)), 1, slot3_1)

			slot0:setFrom(0)

			slot0 = slot0_1

			slot0:managedTween(LeanTween.delayedCall, function ()
				slot0_1:LoadingOff()
				pg.UIMgr.GetInstance():UnOverlayPanel(tf(slot0_2), slot0_1._tf)

				if slot0_1.CompositeResult then
					slot0_1._loader:CancelRequest(slot0_1.CompositeResult)

					slot0_1.CompositeResult = nil
				end
			end, go(slot0_1.layerCompositeResult), slot3_1, nil)
		end, go(slot0_1.layerCompositeResult), slot2_1, nil)
	end)
end

slot0_0.ShowCompositeResult = function(slot0, slot1)
	local slot2
	setActive(slot0.layerCompositeResult, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0.layerCompositeResult)

	slot2 = slot1[1]

	if slot2 == nil then
		return
	end

	slot0:UpdateRyzaDrop(slot0.layerCompositeResult:Find("Window/Icon"), slot2)
	setScrollText(slot0.layerCompositeResult:Find("Window/NameBG/Rect/Name"), slot2:getName())
	setText(slot0.layerCompositeResult:Find("Window/CountBG/Text"), slot2.count)
end

slot0_0.HideCompositeResult = function(slot0)
	if not isActive(slot0.layerCompositeResult) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.layerCompositeResult, slot0._tf)
	setActive(slot0.layerCompositeResult, false)

	if pg.NewStoryMgr.GetInstance():IsPlayed("NG0032") then
		pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0033", {
			2
		})
	end

	return true
end

slot0_0.ShowStoreHouseWindow = function(slot0_1)
	local slot1_1
	setActive(slot0_1.layerStoreHouse, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.layerStoreHouse)

	slot1_1 = _.filter(_.values(slot0_1.activity:GetItems()), function (slot0)
		return slot0.count > 0
	end)

	table.sort(slot1_1, function (slot0, slot1)
		return slot0:GetConfigID() < slot1:GetConfigID()
	end)
	setActive(slot0_1.layerStoreHouse:Find("Window/Empty"), #slot1_1 == 0)
	setActive(slot0_1.layerStoreHouse:Find("Window/ScrollView"), #slot1_1 > 0)

	if #slot1_1 == 0 then
		return
	end

	slot0_1.storehouseRect.onUpdateItem = function(slot0, slot1)
		local slot2, slot3_2
		slot2 = tf(slot1)
		slot3_2 = slot1_1[slot0 + 1]

		slot0_1:UpdateRyzaItem(slot2:Find("IconBG"), slot3_2)
		setScrollText(slot2:Find("NameBG/Rect/Name"), slot3_2:GetName())
		onButton(slot0_1, slot2, function ()
			slot0_1:ShowItemDetail(slot3_2)
		end, SFX_PANEL)
	end

	slot0_1.storehouseRect:SetTotalCount(#slot1_1)
end

slot0_0.CloseStoreHouseWindow = function(slot0)
	slot0.contextData.showStoreHouse = nil

	return slot0:HideStoreHouseWindow()
end

slot0_0.HideStoreHouseWindow = function(slot0)
	if not isActive(slot0.layerStoreHouse) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.layerStoreHouse, slot0._tf)
	setActive(slot0.layerStoreHouse, false)

	return true
end

slot0_0.ShowMaterialsPreview = function(slot0_1)
	local slot9, slot1_1, slot2_1, slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
	setActive(slot0_1.layerMaterialsPreview, true)

	slot1_1 = pg.UIMgr.GetInstance()

	slot1_1:BlurPanel(slot0_1.layerMaterialsPreview)

	slot1_1 = slot0_1.activity
	slot1_1 = slot1_1:GetItems()
	slot2_1 = slot0_1.activity
	slot2_1 = slot2_1:GetFormulas()[slot0_1.contextData.formulaId]
	slot3_1 = AtelierMaterial.bindConfigTable()
	slot4_1 = {}
	slot5_1 = {}
	slot6_1 = {}

	slot7_1 = function(slot0)
		local slot1
		slot1 = slot6_1[slot0:GetConfigID()]
		slot1 = slot1 or Clone(slot1_1[slot0:GetConfigID()])

		assert(slot1, "Using Unexist material")

		slot1.count = slot1.count - 1
		slot6_1[slot0:GetConfigID()] = slot1
	end

	_.each(slot0_1.nodeList, function (slot0)
		local slot1, slot2, slot3, slot4
		slot1 = slot0.Data

		if slot1:GetType() == slot2_0.TYPE.BASE or slot1:GetType() == slot2_0.TYPE.SAIREN then
			slot2 = slot1:GetLimitItemID()
			slot3 = slot6_1[slot2]
			slot3 = slot3 or slot1_1[slot2]

			if slot3 and slot3.count > 0 then
				slot4 = AtelierMaterial.New({
					configId = slot2
				})
				slot4.count = false

				table.insert(slot4_1, slot4)
				slot7_1(slot3)
			else
				slot4 = AtelierMaterial.New({
					configId = slot2
				})
				slot4.count = false

				table.insert(slot5_1, slot4)
			end
		end
	end)

	slot8_1 = function(slot0)
		local slot1, slot2, slot3, slot8, slot9
		if slot0.Instance then
			slot1 = AtelierMaterial.New({
				configId = slot0.Instance:GetConfigID()
			})
			slot1.count = false

			table.insert(slot4_1, slot1)
			slot7_1(slot0.Instance)

			return
		end

		slot1 = slot0.Data
		slot2 = nil

		for slot6, slot7 in ipairs(slot3_1.all) do
			slot8 = slot6_1[slot7]
			slot8 = slot8 or slot1_1[slot7] or AtelierMaterial.New({
				configId = slot7
			})

			if slot8:IsNormal() and slot1:CanUseMaterial(slot8, slot2_1) then
				slot2 = slot2 or slot7

				if slot8.count > 0 then
					slot9 = AtelierMaterial.New({
						configId = slot7
					})
					slot9.count = false

					table.insert(slot4_1, slot9)
					slot7_1(slot8)

					return
				end
			end
		end

		slot3 = AtelierMaterial.New({
			configId = slot2
		})
		slot3.count = false

		table.insert(slot5_1, slot3)
	end

	_.each(slot0_1.nodeList, function (slot0)
		if slot0.Data:GetType() == slot2_0.TYPE.NORMAL then
			slot8_1(slot0)
		end
	end)
	_.each(slot0_1.nodeList, function (slot0)
		if slot0.Data:GetType() == slot2_0.TYPE.ANY then
			slot8_1(slot0)
		end
	end)

	slot9 = function(slot0, slot1)
		return slot0:GetConfigID() < slot1:GetConfigID()
	end

	table.sort(slot4_1, slot9)
	table.sort(slot5_1, slot9);
	(function ()
		local slot0
		slot0 = slot0_1.layerMaterialsPreview:Find("Frame/Scroll/Content/Owned/List")

		setActive(slot0.parent, #slot4_1 > 0)

		if #slot4_1 == 0 then
			return
		end

		table.Foreach(CustomIndexLayer.Clone2Full(slot0, #slot4_1), function (slot0, slot1)
			local slot3, slot2_3
			slot2_3 = slot4_1[slot0]
			slot3 = slot0_1

			slot3:UpdateRyzaItem(slot1:Find("IconBG"), slot2_3, true)
			onButton(slot0_1, slot1, function ()
				slot0_1:ShowItemDetail(slot2_3)
			end, SFX_PANEL)
		end)
	end)();
	(function ()
		local slot0
		slot0 = slot0_1.layerMaterialsPreview:Find("Frame/Scroll/Content/Lack/List")

		setActive(slot0.parent, #slot5_1 > 0)

		if #slot5_1 == 0 then
			return
		end

		table.Foreach(CustomIndexLayer.Clone2Full(slot0, #slot5_1), function (slot0, slot1)
			local slot3, slot2_3
			slot2_3 = slot5_1[slot0]
			slot3 = slot0_1

			slot3:UpdateRyzaItem(slot1:Find("IconBG"), slot2_3, true)
			onButton(slot0_1, slot1, function ()
				slot0_1:ShowItemDetail(slot2_3)
			end, SFX_PANEL)
		end)
	end)()
end

slot0_0.HideMaterialsPreview = function(slot0)
	if not isActive(slot0.layerMaterialsPreview) then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.layerMaterialsPreview, slot0._tf)
	setActive(slot0.layerMaterialsPreview, false)

	return true
end

slot0_0.OnReceiveFormualRequest = function(slot0, slot1)
	slot0:HideCandicatePanel()
	slot0:HideCompositeConfirmWindow()
	slot0:HideCompositeResult()
	slot0:HideMaterialsPreview()
	slot0:CloseStoreHouseWindow()
	slot0:HideFormulaList()
	slot0:ShowFormulaDetail(slot0.activity:GetFormulas()[slot1])
end

slot0_0.DispalyChat = function(slot0_1, slot1)
	local slot5, slot6, slot3_1
	slot0_1:HideChat()
	setActive(slot0_1.chat, true)

	slot0_1.chatTween = LeanTween.delayedCall(go(slot0_1.chat), 4, System.Action(function ()
		slot0_1:HideChat()
	end)).uniqueId
	slot3_1 = slot1[math.random(#slot1)]
	slot6 = pg.gametip.ryza_composite_words.tip
	slot5 = _.detect(slot6, function (slot0)
		return slot0[1] == slot3_1
	end)

	setText(slot0_1.chat:Find("Text"), slot5 and slot5[2])
	slot0_1:PlaySound("event:/cv/" .. 1090001 .. "/" .. slot3_1)
end

slot0_0.HideChat = function(slot0)
	if slot0.chatTween then
		LeanTween.cancel(slot0.chatTween)

		slot0.chatTween = nil
	end

	setActive(slot0.chat, false)
end

slot0_0.PlaySound = function(slot0_1, slot1, slot2_1)
	local slot3
	if not slot0_1.playbackInfo or slot1 ~= slot0_1.prevCvPath or slot0_1.playbackInfo.channelPlayer == nil then
		slot0_1:StopSound()

		slot3 = pg.CriMgr.GetInstance()

		slot3:PlaySoundEffect_V3(slot1, function (slot0)
			if slot0 then
				slot0_1.playbackInfo = slot0

				slot0_1.playbackInfo:SetIgnoreAutoUnload(true)

				if slot2_1 then
					slot2_1(slot0_1.playbackInfo.cueInfo)
				end
			elseif slot2_1 then
				slot2_1()
			end
		end)

		slot0_1.prevCvPath = slot1

		if slot0_1.playbackInfo == nil then
			return nil
		end

		return slot0_1.playbackInfo.cueInfo
	elseif slot0_1.playbackInfo then
		slot0_1.playbackInfo:PlaybackStop()
		slot0_1.playbackInfo:SetStartTimeAndPlay()

		if slot2_1 then
			slot2_1(slot0_1.playbackInfo.cueInfo)
		end

		return slot0_1.playbackInfo.cueInfo
	elseif slot2_1 then
		slot2_1()
	end

	return nil
end

slot0_0.StopSound = function(slot0)
	if slot0.playbackInfo then
		pg.CriMgr.GetInstance():StopPlaybackInfoForce(slot0.playbackInfo)
		slot0.playbackInfo:SetIgnoreAutoUnload(false)
	end
end

slot0_0.ClearSound = function(slot0)
	slot0:StopSound()

	if slot0.playbackInfo then
		slot0.playbackInfo:Dispose()

		slot0.playbackInfo = nil
	end
end

slot0_0.LoadingOn = function(slot0)
	if slot0.animating then
		return
	end

	slot0.animating = true

	pg.UIMgr.GetInstance():LoadingOn(false)
end

slot0_0.LoadingOff = function(slot0)
	if not slot0.animating then
		return
	end

	pg.UIMgr.GetInstance():LoadingOff()

	slot0.animating = false
end

slot0_0.willExit = function(slot0)
	slot0:LoadingOff()
	slot0:HideChat()
	slot0:ClearSound()
	slot0:HideStoreHouseWindow()
	slot0:HideMaterialsPreview()
	slot0:HideCompositeResult()
	slot0:HideCompositeConfirmWindow()
	slot0:HideCandicatePanel()
	slot0:HideFormulaDetail()
	slot0:HideFormulaList()
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.top, slot0._tf)

	if slot0.nodePools then
		for slot4, slot5 in pairs(slot0.nodePools) do
			slot5:ClearItems()
		end
	end
end

return slot0_0
