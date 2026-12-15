local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("AnniversaryIslandComposite2023Scene", import("view.base.BaseUI"))
slot0_0.FilterAll = bit.bor(1, 2)

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)

	slot0.loader = AutoLoader.New()
end

slot0_0.getUIName = function(slot0)
	return "AnniversaryIslandComposite2023UI"
end

slot1_0 = "ui/AnniversaryIslandComposite2023UI_atlas"
slot2_0 = "ui/AtelierCommonUI_atlas"

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	table.insert(slot1, slot1_0)
	table.insert(slot1, slot2_0)

	return slot1
end

slot0_0.preload = function(slot0_1, slot1)
	table.ParallelIpairsAsync({
		slot1_0,
		slot2_0
	}, function (slot0, slot1, slot2)
		slot0_1.loader:LoadBundle(slot1, slot2)
	end, slot1)
end

slot0_0.init = function(slot0_1)
	slot0_1.layerFormulaList = slot0_1._tf:Find("Panel/FormulaList")
	slot0_1.layerFormulaDetail = slot0_1._tf:Find("Panel/FormulaDetail")
	slot0_1.top = slot0_1._tf:Find("Top")
	slot0_1.formulaRect = slot0_1.layerFormulaList:Find("ScrollView"):GetComponent("LScrollRect")

	setActive(slot0_1.layerFormulaList:Find("Item"), false)

	slot0_1.formulaRect.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateFormulaListItem(slot0 + 1, slot1)
	end

	slot0_1.formulaFilterButtons = _.map({
		1,
		2
	}, function (slot0)
		return slot0_1.layerFormulaList:Find("Tabs"):GetChild(slot0 - 1)
	end)
	slot0_1.lastEnv = nil
	slot0_1.env = {}
	slot0_1.listeners = {}

	setText(slot0_1.layerFormulaList:Find("Empty"), i18n("workbench_tips5"))
	setText(slot0_1.layerFormulaList:Find("Tabs/Furniture/UnSelected/Text"), i18n("word_furniture"))
	setText(slot0_1.layerFormulaList:Find("Tabs/Furniture/Selected/Text"), i18n("word_furniture"))
	setText(slot0_1.layerFormulaList:Find("Tabs/Item/UnSelected/Text"), i18n("workbench_tips7"))
	setText(slot0_1.layerFormulaList:Find("Tabs/Item/Selected/Text"), i18n("workbench_tips7"))
	setText(slot0_1.layerFormulaList:Find("Filter/Text"), i18n("workbench_tips10"))
	setText(slot0_1.layerFormulaDetail:Find("Counters/Text"), i18n("workbench_tips8"))
	setText(slot0_1.layerFormulaDetail:Find("MaterialsBG/MaterialsTitle"), i18n("workbench_tips9"))
end

slot0_0.didEnter = function(slot0_1)
	slot0_1.contextData.filterType = slot0_1.contextData.filterType or slot0_0.FilterAll

	table.Foreach(slot0_1.formulaFilterButtons, function (slot0_2, slot1)
		onButton(slot0_1, slot1, function ()
			local slot0
			slot0 = bit.lshift(1, slot0_2 - 1)

			if slot0_1.contextData.filterType == slot0_0.FilterAll then
				slot0_1.contextData.filterType = slot0
			elseif slot0_1.contextData.filterType == slot0 then
				slot0_1.contextData.filterType = slot0_0.FilterAll
			else
				slot0_1.contextData.filterType = slot0
			end

			slot0_1:UpdateFilterButtons()
			slot0_1:FilterFormulas()
			slot0_1:UpdateView()
		end, SFX_PANEL)
	end)

	slot0_1.showOnlyComposite = PlayerPrefs.GetInt("workbench_show_composite_avaliable", 0) == 1

	triggerToggle(slot0_1.layerFormulaList:Find("Filter/Toggle"), slot0_1.showOnlyComposite)
	onToggle(slot0_1, slot0_1.layerFormulaList:Find("Filter/Toggle"), function (slot0)
		slot0_1.showOnlyComposite = slot0

		PlayerPrefs.SetInt("workbench_show_composite_avaliable", slot0 and 1 or 0)
		PlayerPrefs.Save()
		slot0_1:FilterFormulas()
		slot0_1:UpdateView()
	end)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:onBackPressed()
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
			helps = i18n("workbench_help")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/Upgrade"), function ()
		slot0_1:emit(AnniversaryIslandComposite2023Mediator.OPEN_UPGRADE_PANEL)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Top/StoreHouse"), function ()
		slot0_1:emit(AnniversaryIslandComposite2023Mediator.OPEN_STOREHOUSE)
	end, SFX_PANEL)
	slot0_1:BindEnv({
		"filterFormulas",
		"formulas",
		"bagAct",
		"formulaId"
	}, function ()
		slot0_1:UpdateFormulaList()
	end)
	slot0_1:BindEnv({
		"formulaId",
		"formulas",
		"bagAct"
	}, function (slot0, slot1)
		slot0_1:UpdateFormulaDetail(slot0[1])
	end)
	slot0_1:BindEnv({
		"BuildingLv"
	}, function (slot0)
		slot0_1.loader:GetSpriteQuiet("ui/AnniversaryIslandComposite2023UI_atlas", "title_" .. slot0[1], slot0_1.top:Find("Title/Number"))
	end)
	slot0_1:BindEnv({
		"tip"
	}, function (slot0)
		setActive(slot0_1._tf:Find("Top/Upgrade/Tip"), slot0[1])
	end)

	slot0_1.env.formulaId = slot0_1.contextData.formulaId

	slot0_1:UpdateFilterButtons()
	slot0_1:BuildActivityEnv()
	slot0_1:UpdateView()
end

slot0_0.InitCounter = function(slot0, slot1, slot2_1, slot3_1, slot4_1)
	local slot10, slot5_1, slot6_1, slot7_1
	slot2_1[2] = math.max(slot2_1[1], slot2_1[2])
	slot5_1 = slot1
	slot6_1 = slot0.layerFormulaDetail
	slot6_1 = slot6_1:Find("Counters")

	assert(slot6_1)

	slot7_1 = function()
		local slot0
		slot0 = slot5_1

		if slot5_1 == 0 then
			slot0 = setColorStr(slot0, "#f9c461")
		end

		setText(slot6_1:Find("Number"), slot0)
		slot3_1(slot5_1)
	end

	slot7_1()
	pressPersistTrigger(slot6_1:Find("Plus"), 0.5, function (slot0)
		slot5_1 = slot5_1 + 1
		slot5_1 = math.clamp(slot5_1, slot2_1[1], slot2_1[2])

		if slot5_1 == slot5_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("workbench_tips3"))
			slot0()

			return
		end

		slot7_1()
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot6_1:Find("Minus"), 0.5, function (slot0)
		slot5_1 = slot5_1 - 1
		slot5_1 = math.clamp(slot5_1, slot2_1[1], slot2_1[2])

		if slot5_1 == slot5_1 then
			slot0()

			return
		end

		slot7_1()
	end, nil, true, true, 0.1, SFX_PANEL)
	onButton(slot0, slot6_1:Find("Plus10"), function ()
		slot5_1 = slot5_1 + 10
		slot5_1 = math.clamp(slot5_1, slot2_1[1], slot2_1[2])

		if slot5_1 == slot5_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("workbench_tips3"))

			return
		end

		slot7_1()
	end)
	onButton(slot0, slot6_1:Find("Minus10"), function ()
		slot5_1 = slot5_1 - 10
		slot5_1 = math.clamp(slot5_1, slot2_1[1], slot2_1[2])

		slot7_1()
	end)

	slot10 = slot0.layerFormulaDetail

	onButton(slot0, slot10:Find("Composite"), function ()
		existCall(slot4_1, slot5_1)
	end, SFX_PANEL)
end

slot3_0 = {
	[DROP_TYPE_FURNITURE] = "word_furniture",
	[DROP_TYPE_WORKBENCH_DROP] = "workbench_tips7"
}

slot0_0.UpdateFormulaListItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot10, slot11, slot4_1, slot8_1, slot9_1
	slot3 = tf(slot2)
	slot4_1 = slot0_1.env.filterFormulas[slot1]
	slot5 = slot4_1:GetProduction()
	slot6 = slot3:Find("BG/Icon")

	assert(slot6)
	slot0_1:UpdateActivityDrop(slot6, {
		type = slot5[1],
		id = slot5[2]
	}, true)

	slot7 = slot3_0[slot5[1]]
	slot8_1 = not slot4_1:IsUnlock()

	setActive(slot3:Find("Lock"), slot8_1)
	setActive(slot3:Find("BG"), not slot8_1)

	if slot8_1 then
		setText(slot3:Find("Lock/Text"), slot4_1:GetLockDesc())
	end

	setText(slot3:Find("BG/Type"), i18n(slot7))
	setScrollText(slot3:Find("BG/Name/Text"), slot4_1:GetName())
	setActive(slot3:Find("Selected"), slot4_1:GetConfigID() == slot0_1.env.formulaId)

	slot9_1 = slot4_1:IsAvaliable()

	setActive(slot3:Find("Completed"), not slot9_1)

	slot10 = nil

	if slot4_1:GetMaxLimit() > 0 then
		slot11 = slot4_1:GetMaxLimit() - slot4_1:GetUsedCount()
		slot10 = (slot11 <= 0 and setColorStr(slot11, "#bb6754") or slot11) .. "/" .. slot4_1:GetMaxLimit()
	else
		slot10 = "∞"
	end

	setText(slot3:Find("BG/Count"), slot10)
	onButton(slot0_1, slot3, function ()
		local slot0
		if not slot9_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("workbench_tips1"))

			return
		end

		if slot8_1 then
			slot0 = slot4_1:GetLockLimit()

			pg.TipsMgr.GetInstance():ShowTips(i18n("workbench_tips4", slot0 and slot0[3]))

			return
		end

		slot0_1.env.formulaId = slot4_1:GetConfigID()

		slot0_1:UpdateView()
	end, SFX_PANEL)
end

slot0_0.UpdateFilterButtons = function(slot0_1)
	table.Foreach(slot0_1.formulaFilterButtons, function (slot0, slot1)
		local slot2
		slot2 = slot0_1.contextData.filterType ~= slot0_0.FilterAll
		slot2 = slot2 and bit.band(slot0_1.contextData.filterType, bit.lshift(1, slot0 - 1)) > 0

		setActive(slot1:Find("Selected"), slot2)
		setActive(slot1:Find("UnSelected"), not slot2)
	end)
end

slot0_0.BuildActivityEnv = function(slot0_1)
	local slot1, slot2
	slot0_1.env.formulas = _.map(pg.activity_workbench_recipe.all, function (slot0)
		slot1 = WorkBenchFormula.New({
			configId = slot0
		})

		slot1:BuildFromActivity()

		return slot1
	end)

	if slot0_1.env.formulaId then
		slot1 = _.detect(slot0_1.env.formulas, function (slot0)
			return slot0:GetConfigID() == slot0_1.env.formulaId
		end)

		if not slot1 or not slot1:IsAvaliable() then
			slot0_1.env.formulaId = nil
		end
	end

	slot0_1.env.bagAct = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_VIRTUAL_BAG)
	slot2 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BUILDING_BUFF_2)
	slot0_1.env.BuildingLv = slot2:GetBuildingLevel(table.keyof(AnniversaryIsland2023Scene.Buildings, "craft"))
	slot0_1.env.tip = AnniversaryIsland2023Scene.UpdateBuildingTip(nil, slot2, table.keyof(AnniversaryIsland2023Scene.Buildings, "craft"))

	slot0_1:FilterFormulas()
end

slot0_0.FilterFormulas = function(slot0_1)
	local slot1, slot3, slot2_1
	slot1 = {}
	slot2_1 = slot0_1.contextData.filterType

	slot3 = function(slot0)
		if slot2_1 == slot0_0.FilterAll then
			return true
		end

		return switch(slot0:GetProduction()[1], {
			[DROP_TYPE_WORKBENCH_DROP] = function ()
				return bit.band(slot2_1, 1) > 0
			end
		}, function ()
			return bit.band(slot2_1, 2) > 0
		end)
	end

	for slot7, slot8 in ipairs(_.values(slot0_1.env.formulas)) do
		if slot3(slot8) and (not slot0_1.showOnlyComposite or slot8:IsUnlock() and slot8:IsAvaliable() and _.all(slot8:GetMaterials(), function (slot0)
			local slot1
			slot1 = slot0[1]

			return slot0[3] <= slot0_1.env.bagAct:getVitemNumber(slot0[2])
		end)) then
			table.insert(slot1, slot8)
		end
	end

	table.sort(slot1, CompareFuncs({
		function (slot0)
			return slot0:IsAvaliable() and 0 or 1
		end,
		function (slot0)
			return slot0:IsUnlock() and 0 or 1
		end,
		function (slot0)
			return slot0:GetConfigID()
		end
	}))

	slot0_1.env.filterFormulas = slot1
end

slot0_0.UpdateFormulaList = function(slot0)
	slot1 = #slot0.env.filterFormulas == 0

	setActive(slot0.layerFormulaList:Find("Empty"), slot1)
	setActive(slot0.layerFormulaList:Find("ScrollView"), not slot1)
	slot0.formulaRect:SetTotalCount(#slot0.env.filterFormulas)
end

slot0_0.UpdateFormulaDetail = function(slot0_1, slot1_1)
	local slot9, slot10, slot11, slot2_1, slot3_1, slot4_1, slot5_1, slot7_1, slot8_1
	slot0_1.contextData.formulaId = slot1_1

	setActive(slot0_1.layerFormulaDetail, slot1_1)

	if not slot1_1 then
		return
	end

	slot2_1 = _.detect(slot0_1.env.formulas, function (slot0)
		return slot0:GetConfigID() == slot1_1
	end)

	assert(slot2_1)

	slot3_1 = slot2_1:GetProduction()
	slot4_1 = slot2_1:GetMaterials()
	slot5_1 = 100

	(function ()
		local slot1, slot2, slot3, slot0_2
		slot0_2 = {
			type = slot3_1[1],
			id = slot3_1[2],
			count = slot3_1[3]
		}
		slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_WORKBENCH)
		slot2 = slot2_1:GetMaxLimit()

		if slot2 > 0 then
			slot5_1 = slot2 - slot1:GetFormulaUseCount(slot1_1)
		end

		slot3 = slot0_1.layerFormulaDetail:Find("Icon")

		assert(slot3)
		slot0_1:UpdateActivityDrop(slot3, slot0_2)
		onButton(slot0_1, slot3, function ()
			if slot0_2.type == DROP_TYPE_WORKBENCH_DROP then
				slot0_1:emit(WorkBenchItemDetailMediator.SHOW_DETAIL, WorkBenchItem.New({
					configId = slot0_2.id,
					count = slot0_2.count
				}))
			else
				slot0_1:emit(BaseUI.ON_DROP, slot0_2)
			end
		end)
		setText(slot0_1.layerFormulaDetail:Find("Name"), slot0_2:getConfig("name"))
	end)()

	slot7_1 = slot5_1
	slot8_1 = slot0_1.env.bagAct
	slot10 = slot0_1.layerFormulaDetail
	slot11 = slot0_1.layerFormulaDetail

	UIItemList.StaticAlign(slot10:Find("Materials"), slot11:Find("Materials/Item"), #slot4_1, function (slot0, slot1, slot2)
		local slot3, slot6, slot7, slot4_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot4_1[slot1 + 1]
		slot4_2 = {
			type = slot3[1],
			id = slot3[2],
			count = slot3[3]
		}

		slot0_1:UpdateActivityDrop(slot2:Find("Icon"), slot4_2)
		onButton(slot0_1, slot2:Find("Icon"), function ()
			if slot4_2.type == DROP_TYPE_WORKBENCH_DROP then
				slot0_1:emit(WorkBenchItemDetailMediator.SHOW_DETAIL, WorkBenchItem.New({
					configId = slot4_2.id,
					count = slot4_2.count
				}))
			else
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end
		end)

		slot6 = slot3[3]
		slot7 = slot8_1:getVitemNumber(slot3[2])

		if slot6 > 0 then
			slot7_1 = math.min(slot7_1, math.floor(slot7 / slot6))
		end
	end)

	slot9 = function(slot0_2)
		local slot2, slot3
		slot2 = slot0_1.layerFormulaDetail
		slot3 = slot0_1.layerFormulaDetail

		UIItemList.StaticAlign(slot2:Find("Materials"), slot3:Find("Materials/Item"), #slot4_1, function (slot0, slot1, slot2)
			local slot3, slot6, slot7
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot3 = slot4_1[slot1 + 1]
			slot6 = slot8_1:getVitemNumber(slot3[2])
			slot0_2 = math.max(slot0_2, 1)
			slot7 = slot3[3] * slot0_2

			setText(slot2:Find("Text"), setColorStr(slot6, slot6 < slot7 and "#bb6754" or "#6b5a48") .. "/" .. slot7)
		end)
	end

	slot10 = math.min(1, slot7_1)

	slot0_1:InitCounter(slot10, {
		0,
		slot7_1
	}, slot9, function (slot0)
		slot0_1:emit(GAME.WORKBENCH_COMPOSITE, slot1_1, slot0)
	end)
	slot9(slot10)
end

slot0_0.BindEnv = function(slot0, slot1, slot2)
	table.insert(slot0.listeners, {
		keys = slot1,
		func = slot2
	})
end

slot0_0.RefreshData = function(slot0_1)
	local slot3, slot9, slot1_1, slot2_1
	slot0_1.lastEnv = slot0_1.lastEnv or {}
	slot1_1 = {}
	slot2_1 = nil

	slot3 = function(slot0_2, slot1)
		local slot2
		if slot1_1[slot0_2] then
			return
		end

		slot1_1[slot0_2] = slot1
		slot2 = slot2_1
		slot2_1 = slot2 or {}

		_.each(_.select(slot0_1.listeners, function (slot0)
			return table.contains(slot0.keys, slot0_2)
		end), function (slot0)
			slot2_1[slot0] = true
		end)
	end

	for slot7, slot8 in pairs(slot0_1.env) do
		if slot8 ~= slot0_1.lastEnv[slot7] then
			slot3(slot7, slot8)
		end
	end

	for slot7, slot8 in pairs(slot0_1.lastEnv) do
		slot9 = slot0_1.env[slot7]

		if slot8 ~= slot9 then
			slot3(slot7, slot9)
		end
	end

	if slot2_1 then
		table.Foreach(slot2_1, function (slot0)
			slot0.func(table.map(slot0.keys, function (slot0)
				return slot0_1.env[slot0]
			end), table.map(slot0.keys, function (slot0)
				return slot0_1.lastEnv[slot0]
			end))
		end)
	end

	slot0_1.lastEnv = table.shallowCopy(slot0_1.env)
end

slot0_0.UpdateView = function(slot0)
	slot0:RefreshData()
	AnniversaryIsland2023Scene.PlayStory()
end

slot0_0.OnReceiveFormualRequest = function(slot0, slot1)
	slot0.env.formulaId = slot1

	slot0:UpdateView()
end

slot0_0.UpdateActivityDrop = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	updateDrop(slot1, slot2)
	SetCompomentEnabled(slot1:Find("icon_bg"), typeof(Image), false)
	setActive(slot1:Find("bg"), false)
	setActive(slot1:Find("icon_bg/frame"), false)
	setActive(slot1:Find("icon_bg/stars"), false)

	slot4 = slot2:getConfig("rarity")

	if slot2.type == DROP_TYPE_EQUIP or slot2.type == DROP_TYPE_EQUIPMENT_SKIN then
		slot4 = slot4 - 1
	end

	slot5 = "icon_frame_" .. slot4

	if slot3 then
		slot5 = slot5 .. "_small"
	end

	slot0.loader:GetSpriteQuiet(slot2_0, slot5, slot1)
end

slot0_0.willExit = function(slot0)
	slot0.loader:Clear()
end

return slot0_0
