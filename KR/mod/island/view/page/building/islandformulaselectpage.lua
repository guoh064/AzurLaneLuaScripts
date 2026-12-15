slot0 = class("IslandFormulaSelectPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandFormulaSelectNewUI"
end

slot0.OnLoaded = function(slot0)
	slot0.backBtn = slot0._tf:Find("adapt/top/back")
	slot0.title = slot0._tf:Find("adapt/top/title")
	slot0.rightInfo = slot0._tf:Find("rightInfo")
	slot0.rightInfoEmpty = slot0._tf:Find("rightInfo_empty")
	slot0.currentformulaIcon = slot0._tf:Find("rightInfo/formula/currentformula")
	slot0.sureBtn = slot0._tf:Find("rightInfo/sure")
	slot0.formulaItem = slot0._tf:Find("rightInfo/formula")
	slot0.curCountTips = slot0.formulaItem:Find("curCount")
	slot0.addCountTips = slot0.formulaItem:Find("addCount")
	slot0.reduceBtn = slot0.formulaItem:Find("limit/reduce")
	slot0.addBtn = slot0.formulaItem:Find("limit/add")
	slot0.maxBtn = slot0.formulaItem:Find("limit/max")
	slot0.curCountNumSlider = slot0.formulaItem:Find("limit/num_bg")
	slot0.extraProduct = slot0.formulaItem:Find("extra")
	slot0.extraProductIcon = slot0.extraProduct:Find("icon")
	slot0.extraProductNum = slot0.extraProductIcon:Find("product_count_bg/product_count")
	slot0.extraProductName = slot0.extraProduct:Find("Text")
	slot0.extraProductAddnum = slot0.extraProduct:Find("Text/addCount")
	slot0.needTimeText = slot0.sureBtn:Find("adapt/time/time_text")
	slot0.barLimit = slot0.formulaItem:Find("limit/hasLimit")
	slot0.extraProductList = UIItemList.New(slot0.extraProduct:Find("process"), slot0.extraProduct:Find("process/item"))
	slot0.uiList = UIItemList.New(slot0._tf:Find("formulaView/content"), slot0._tf:Find("formulaView/content/tpl"))
	slot0.costuiList = UIItemList.New(slot0._tf:Find("rightInfo/formula/needItem/content"), slot0._tf:Find("rightInfo/formula/needItem/content/IslandItemTpl"))

	setText(slot0._tf:Find("adapt/top/title/Text"), i18n("island_select_product"))
	setText(slot0.formulaItem:Find("tips"), i18n("island_production_count"))

	slot0.baseEffectSpeed = pg.island_set.base_efficiency.key_value_int
	slot0.selectShipTf = slot0.rightInfo:Find("selectShip")
	slot0.selectShipName = slot0.selectShipTf:Find("info/name")
	slot0.selectShipLv = slot0.selectShipTf:Find("info/lv")
	slot0.selectShipIcon = slot0.selectShipTf:Find("bg/icon")
	slot0.skillTf = slot0.selectShipTf:Find("skill")
	slot0.skillInUse = slot0.skillTf:Find("skillBg/skillTabBg/skill_bright")
	slot0.skillUnUse = slot0.skillTf:Find("skillBg/skillTabBg/skill_dark")
	slot0.skillName = slot0.skillTf:Find("skillBg/skillText"):GetComponent(typeof(Text))
	slot0.energyBarTf = slot0.selectShipTf:Find("ener_bar")
	slot0.energyBarUseTf = slot0.selectShipTf:Find("ener_bar_1")
	slot0.energy_countTf = slot0.selectShipTf:Find("energy_count")
	slot0.enoughSureBg = slot0.sureBtn:Find("okBg")
	slot0.notenoughSureBg = slot0.sureBtn:Find("notBg")
	slot0.animationPlayer = slot0.rightInfo:GetComponent(typeof(Animation))
	slot0.addExpTF = slot0.selectShipTf:Find("exp")
	slot0.addExp = slot0.selectShipTf:Find("exp/addExp")
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_SHOP_OP_DONE, slot0.RefreshCurrentSelectFormula)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_SHOP_OP_DONE, slot0.RefreshCurrentSelectFormula)
end

slot0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("adapt/top/title/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_commission.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
		existCall(slot0_1.cancelFunc)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.reduceBtn, function ()
		local slot0
		slot0_1.curSelectCount = slot0_1.curSelectCount - 1
		slot0 = slot0_1.addDelegateFormulaTimes and slot0_1.addDelegateFormulaTimes + 1
		slot0 = slot0 or 1
		slot0_1.curSelectCount = slot0_1.curSelectCount < slot0 and slot0 or slot0_1.curSelectCount

		slot0_1:RefreshCost()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.addBtn, function ()
		local slot0, slot1
		slot0 = slot0_1.curSelectCount + 1

		if slot0_1.addDelegateFormulaTimes then
			slot1 = slot0_1:CheckCanAddMaxTimes() + slot0_1.addDelegateFormulaTimes

			if slot0_1.productMaxTime < slot1 then
				slot1 = slot0_1.productMaxTime or slot1
			end

			if slot1 < slot0 then
				slot0 = slot1 or slot0
			end

			if slot0 < slot0_1.addDelegateFormulaTimes + 1 then
				slot0 = slot0_1.addDelegateFormulaTimes + 1
			end

			slot0_1.curSelectCount = slot0
		else
			slot1 = slot0_1:CheckCanAddMaxTimes()
			slot0_1.curSelectCount = slot1 < slot0 and slot1 or slot0

			if slot0_1.curSelectCount < 1 then
				slot0_1.curSelectCount = 1
			end
		end

		slot0_1:RefreshCost()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.maxBtn, function ()
		local slot0
		if slot0_1.addDelegateFormulaTimes then
			slot0 = slot0_1:CheckCanAddMaxTimes() + slot0_1.addDelegateFormulaTimes
			slot0_1.curSelectCount = slot0_1.productMaxTime < slot0 and slot0_1.productMaxTime or slot0

			if slot0_1.curSelectCount < 1 then
				slot0_1.curSelectCount = 1
			end
		else
			slot0_1.curSelectCount = slot0_1:CheckCanAddMaxTimes()

			if slot0_1.curSelectCount < 1 then
				slot0_1.curSelectCount = 1
			end
		end

		slot0_1:RefreshCost()
	end, SFX_PANEL)
	onSlider(slot0_1, slot0_1.curCountNumSlider, function (slot0)
		local slot1
		if slot0_1.addDelegateFormulaTimes then
			slot1 = slot0_1:CheckCanAddMaxTimes() + slot0_1.addDelegateFormulaTimes

			if slot0_1.productMaxTime < slot1 then
				slot1 = slot0_1.productMaxTime or slot1
			end

			if slot1 < slot0 then
				slot0 = slot1 or slot0
			end

			if slot0 < slot0_1.addDelegateFormulaTimes + 1 then
				slot0 = slot0_1.addDelegateFormulaTimes + 1
			end

			slot0_1.curSelectCount = slot0
		else
			slot1 = slot0_1:CheckCanAddMaxTimes()
			slot0_1.curSelectCount = slot1 < slot0 and slot1 or slot0

			if slot0_1.curSelectCount < 1 then
				slot0_1.curSelectCount = 1
			end
		end

		slot0_1:RefreshCost()
	end)
	onButton(slot0_1, slot0_1.skillTf, function ()
		slot0_1:ShowMsgBox({
			type = IslandMsgBox.TYPE_SHIP_SKILL,
			skill = slot0_1.selectedShip:GetSkill()
		})
	end, SFX_PANEL)

	slot1 = slot0_1.uiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitFormulaItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateFormulaItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.costuiList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			slot0_1:InitCostItem(slot1, slot2)
		elseif slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCostItem(slot1, slot2)
		end
	end)

	slot1 = slot0_1.extraProductList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			-- Nothing
		elseif slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("inprocess"), slot1 < slot0_1.extraProcess)
		end
	end)
end

slot0.InitFormulaItem = function(slot0_1, slot1_1, slot2)
	onButton(slot0_1, slot2, function ()
		slot0_1:OnSelectFormulaIndex(slot1_1 + 1)
	end, SFX_PANEL)
end

slot0.OnSelectFormulaIndex = function(slot0, slot1)
	local slot2
	slot0.selectedIdx = slot1
	slot0.selectFormulaId = slot0.formulaList[slot0.selectedIdx]
	slot0.formulaCfg = pg.island_formula[slot0.selectFormulaId]
	slot0.productMaxTime = slot0.formulaCfg.production_limit
	slot2 = slot0.addDelegateFormulaTimes and slot0.addDelegateFormulaTimes + 1
	slot0.curSelectCount = slot2 or 1

	slot0.uiList:align(#slot0.formulaList)
end

slot0.UpdateFormulaItem = function(slot0, slot1, slot2)
	local slot3, slot6, slot7, slot8, slot9
	slot3 = slot1 + 1
	slot6 = pg.island_formula[slot0.formulaList[slot1 + 1]]
	slot7 = slot6.item_id
	slot8 = getProxy(IslandProxy):GetIsland():GetInventoryAgency():GetItemById(slot7)
	slot9 = slot8 and slot8:GetCount()
	slot9 = slot9 or 0

	updateCustomDrop(slot2, Drop.New({
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot7,
		count = slot9
	}))
	setActive(slot2:Find("icon_bg/count_bg"), true)
	setScrollTextWithSize(slot2:Find("name"), slot2:Find("scroll_name/name"), slot6.name, 6)
	setText(slot2:Find("icon_bg/product_count_bg/product_count"), "×" .. slot6.commission_product[1][2])
	setText(slot2:Find("icon_bg/count_bg/count"), i18n("island_production_hold", slot9))

	if slot0.selectedIdx == slot3 then
		slot0:RefreshCurrentSelectFormula()
	end

	setActive(slot2:Find("selected"), slot0.selectedIdx == slot3)
end

slot0.InitCostItem = function(slot0, slot1, slot2)
end

slot0.UpdateCostItem = function(slot0_1, slot1, slot2)
	local slot4, slot3_1
	slot3_1 = slot0_1.commission_Cost_List[slot1 + 1]

	updateCustomDrop(slot2, slot3_1)

	slot4 = string.format("%d/%d", slot3_1.itemCount, slot3_1.costCount)

	if slot3_1.extraCostCount and slot3_1.extraCostCount > 0 then
		slot4 = string.format("%d/(%d<color=#ffae22>+%d</color>)", slot3_1.itemCount, slot3_1.costCount, slot3_1.extraCostCount)
	end

	setActive(slot2:Find("icon_bg/count_bg"), true)
	setText(slot2:Find("icon_bg/count_bg/count"), slot4)
	onButton(slot0_1, slot2:Find("icon_bg/icon"), function ()
		slot0_1:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot3_1
		})
	end)
	onButton(slot0_1, slot2:Find("icon_bg/icon"), function ()
		slot0_1:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot3_1
		})
	end)
end

slot0.RefreshCurrentSelectFormula = function(slot0_1)
	local slot4, slot2_1
	slot2_1 = Drop.New({
		count = 0,
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot0_1.formulaCfg.item_id
	})
	slot4 = IslandItemRarity.Rarity2FrameName(slot2_1:getConfigTable().rarity)

	onButton(slot0_1, slot0_1.currentformulaIcon, function ()
		slot0_1:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot2_1
		})
	end)
	GetImageSpriteFromAtlasAsync("island/islandframe", slot4, slot0_1.currentformulaIcon:Find("icon_bg"))
	GetImageSpriteFromAtlasAsync("island/" .. slot2_1:getConfigTable().icon, "", slot0_1.currentformulaIcon:Find("icon_bg/icon"))
	slot0_1:RefreshCost()
end

slot0.GetAniExtraGainByConfigName = function(slot0, slot1)
	local slot2
	slot2 = 0

	if slot0.placeId ~= IslandProductConst.PasturePlaceId then
		return slot2
	end

	for slot9, slot10 in ipairs(getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0.placeId):GetDelegationSlotData(slot0.slotId):GetPartList()) do
		slot2 = slot2 + pg.island_ranch_animal[slot10][slot1]
	end

	return slot2
end

slot0.RefreshCost = function(slot0)
	local slot9, slot11
	slot0.commission_Cost_List = {}
	slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot2 = slot0:GetAniExtraGainByConfigName("efficiency_cost")

	for slot6, slot7 in ipairs(slot0.formulaCfg.commission_cost) do
		slot9 = slot1:GetItemById(slot7[1])
		slot10 = slot9 and slot9:GetCount() or 0
		slot11 = slot0.addDelegateFormulaTimes and slot0.curSelectCount - slot0.addDelegateFormulaTimes
		slot11 = slot11 or slot0.curSelectCount

		table.insert(slot0.commission_Cost_List, Drop.New({
			count = 0,
			type = DROP_TYPE_ISLAND_ITEM,
			id = slot7[1],
			itemCount = slot10,
			costCount = slot7[2] * slot11,
			extraCostCount = slot2 * slot11
		}))
	end

	slot0.costuiList:align(#slot0.commission_Cost_List)
	slot0:RefreshCurSelectCount()
	slot0:RefreshShipEnergy()
	slot0:RefreshCanStart()
end

slot0.CheckCanAddMaxTimes = function(slot0)
	local slot2, slot10
	slot0.commission_Cost_List = {}
	slot1 = getProxy(IslandProxy):GetIsland():GetInventoryAgency()
	slot2 = slot0.productMaxTime
	slot3 = slot0:GetAniExtraGainByConfigName("efficiency_cost")

	for slot7, slot8 in ipairs(slot0.formulaCfg.commission_cost) do
		slot10 = slot1:GetItemById(slot8[1])
		slot2 = math.min(slot2, math.floor((slot10 and slot10:GetCount() or 0) / (slot8[2] + slot3)))
	end

	return math.min(math.floor(slot0.selectedShip:GetCurrentEnergy() / slot0:GetOneFormulaEnergyCost()), slot2)
end

slot0.RefreshCanStart = function(slot0_1)
	local slot2, slot3_1
	slot2 = function()
		local slot0
		slot0 = slot0_1.addDelegateFormulaTimes and slot0_1.curSelectCount - slot0_1.addDelegateFormulaTimes

		if slot0_1.selectedShip:GetCurrentEnergy() < slot0_1:GetOneFormulaEnergyCost() * (slot0 or slot0_1.curSelectCount) then
			return false
		end

		return true
	end

	slot3_1 = function()
		local slot2, slot3, slot4, slot5, slot6
		slot2 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0_1.placeId)
		slot3 = pg.island_production_slot[slot0_1.slotId]
		slot4 = slot3.exclusion_slot == "" and {}
		slot4 = slot4 or slot3.exclusion_slot
		slot5 = {}
		slot6 = false

		for slot10, slot11 in ipairs(slot4) do
			if slot2:GetHandPlantSlotData(slot11).state == 1 then
				slot6 = true

				table.insert(slot5, slot11)
			end
		end

		return slot6, slot5
	end

	if (function ()
		for slot3, slot4 in ipairs(slot0_1.commission_Cost_List) do
			if slot4.itemCount < slot4.costCount + slot4.extraCostCount then
				return false
			end
		end

		return true
	end)() and slot2() then
		setActive(slot0_1.enoughSureBg, true)
		setActive(slot0_1.notenoughSureBg, false)
		onButton(slot0_1, slot0_1.sureBtn, function ()
			local slot0, slot1, slot3, slot2_2
			if slot0_1.addDelegateFormula then
				slot0_1.placeId = pg.island_production_slot[slot0_1.slotId].place
				slot1 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0_1.placeId):GetDelegationSlotData(slot0_1.slotId)

				if slot1 and not slot1:GetSlotRoleData() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("island_additional_production_tip2"))

					return
				end
			end

			slot0 = slot0_1.formulaToActivityDic[slot0_1.selectFormulaId]

			if slot0 then
				slot1 = getProxy(ActivityProxy):getActivityById(slot0)

				if not slot1 or slot1:isEnd() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("island_activity_expired"))

					return
				end
			end

			slot1, slot2_2 = slot3_1()

			if slot1 then
				slot0_1:ShowMsgBox({
					type = IslandMsgBox.TYPE_COMMON,
					content = i18n("island_production_manually_cancel"),
					onYes = function ()
						local slot0
						pg.m02:sendNotification(GAME.ISLAND_STOP_HANDLE_PLANT_HALFWAY, {
							build_id = slot0_1.placeId,
							slot_list = slot2_2
						})
						existCall(slot0_1.unLoadCharacterFunc)

						slot0 = slot0_1:GetAniExtraGainByConfigName("efficiency_cost")

						if slot0_1.addDelegateFormula then
							slot0_1:emit(IslandMediator.ADD_DELEGATION, slot0_1.placeId, slot0_1.slotId, slot0_1.curSelectCount - slot0_1.addDelegateFormulaTimes, slot0)
						else
							slot0_1:emit(IslandMediator.START_DELEGATION, slot0_1.placeId, slot0_1.slotId, slot0_1.selectedShipId, slot0_1.selectFormulaId, slot0_1.curSelectCount, slot0)
						end

						existCall(slot0_1.confirmFunc)
						slot0_1:Hide()
					end,
					onNo = function ()
					end
				})

				return
			end

			existCall(slot0_1.unLoadCharacterFunc)

			slot3 = slot0_1:GetAniExtraGainByConfigName("efficiency_cost")

			if slot0_1.addDelegateFormula then
				slot0_1:emit(IslandMediator.ADD_DELEGATION, slot0_1.placeId, slot0_1.slotId, slot0_1.curSelectCount - slot0_1.addDelegateFormulaTimes, slot3)
			else
				slot0_1:emit(IslandMediator.START_DELEGATION, slot0_1.placeId, slot0_1.slotId, slot0_1.selectedShipId, slot0_1.selectFormulaId, slot0_1.curSelectCount, slot3)
			end

			existCall(slot0_1.confirmFunc)
			slot0_1:Hide()
		end, SFX_PANEL)
	else
		setActive(slot0_1.enoughSureBg, false)
		setActive(slot0_1.notenoughSureBg, true)
		onButton(slot0_1, slot0_1.sureBtn, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_production_cost_notenough"))
		end, SFX_PANEL)
	end
end

slot0.OnShow = function(slot0_1, slot1)
	slot0_1:BlurPanel()

	slot0_1.commissionId = slot1.commissionId
	slot0_1.selectedShipId = slot1.selectedShipId
	slot0_1.cancelFunc = slot1.cancelFunc
	slot0_1.confirmFunc = slot1.confirmFunc
	slot0_1.unLoadCharacterFunc = slot1.unLoadCharacterFunc
	slot0_1.addDelegateFormula = slot1.addDelegateFormula
	slot0_1.addDelegateFormulaTimes = slot1.addDelegateFormulaTimes
	slot0_1.canRewardTime = slot1.canRewardTime
	slot0_1.selectFormulaId = slot1.selectFormulaId

	setActive(slot0_1.addExpTF, slot0_1.selectedShipId ~= 1)

	if slot0_1.addDelegateFormulaTimes then
		setActive(slot0_1.barLimit, true)

		slot0_1.barLimit.sizeDelta = Vector2(slot0_1.addDelegateFormulaTimes / (pg.island_formula[slot0_1.addDelegateFormula].production_limit or 5) * 352.6, 22)

		setActive(slot0_1.addCountTips, true)
	else
		setActive(slot0_1.barLimit, false)
		setActive(slot0_1.addCountTips, false)
	end

	setText(slot0_1.sureBtn:Find("adapt/time/Text"), slot0_1.addDelegateFormulaTimes and i18n("island_additional_production_tip1") or i18n("island_production_start"))

	slot0_1.slotId = pg.island_production_commission[slot0_1.commissionId].slot
	slot0_1.placeId = pg.island_production_slot[slot0_1.slotId].place
	slot0_1.selectedShip = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0_1.selectedShipId)

	slot0_1:InitUnlockedFormulaList()

	if #slot0_1.formulaList > 0 then
		local slot5_1
		slot5_1 = 1

		if slot0_1.selectFormulaId then
			for slot9, slot10 in ipairs(slot0_1.formulaList) do
				if slot10 == slot0_1.selectFormulaId then
					slot5_1 = slot9

					break
				end
			end
		end

		slot0_1:OnSelectFormulaIndex(slot5_1)
		onNextTick(function ()
			local slot0
			slot0 = slot0_1._tf:Find("formulaView/content")

			setAnchoredPosition(slot0, {
				y = math.min((slot5_1 - 1) * slot0_1._tf:Find("formulaView/content/tpl").rect.height, slot0.sizeDelta.y)
			})
		end)
	else
		slot0_1.uiList:align(#slot0_1.formulaList)
		setActive(slot0_1.rightInfo, false)
		setActive(slot0_1.rightInfoEmpty, true)
	end

	slot0_1:RefreshShip()
end

slot0.RefreshShip = function(slot0)
	GetImageSpriteFromAtlasAsync("SquareIcon/" .. IslandShip.StaticGetPrefab(slot0.selectedShipId), "", slot0.selectShipIcon)
	setText(slot0.selectShipName, slot0.selectedShip:GetName())
	setText(slot0.selectShipLv, string.format("-Lv.%d", slot0.selectedShip:GetLevel()))

	slot2 = slot0.selectedShip:GetSkill()
	slot3 = slot2:IsEffectiveInPlace(slot0.placeId)

	setActive(slot0.skillInUse, slot3)
	setActive(slot0.skillUnUse, not slot3)
	setActive(slot0.skillUnUse, not slot3)

	slot0.skillName.text = string.format("%s - %s", slot2:GetName(), "Lv." .. slot2:GetLevel() .. "")
end

slot0.RefreshShipEnergy = function(slot0_1)
	local slot1, slot3_1
	slot1 = slot0_1.addDelegateFormulaTimes and slot0_1.curSelectCount - slot0_1.addDelegateFormulaTimes
	slot1 = slot1 or slot0_1.curSelectCount
	slot3_1 = slot0_1:GetOneFormulaEnergyCost() * slot1

	if slot0_1.selectedShipId == 1 then
		slot3_1 = 0
	else
		slot0_1.animationPlayer:Play("anim_IslandFormulaSelectNewUI_bar_Loop")
	end

	setText(slot0_1.addExp, "EXP+" .. slot0_1.formulaCfg.ship_exp * slot1)

	if slot0_1.eneryTimer then
		slot0_1.eneryTimer:Stop()
	end

	slot0_1.eneryTimer = Timer.New(function ()
		local slot0, slot1
		slot0 = slot0_1.selectedShip:GetCurrentEnergy()
		slot1 = slot0_1.selectedShip:GetMaxEnergy()

		setSlider(slot0_1.energyBarTf, 0, 1, (slot0 - slot3_1) / slot1)
		setSlider(slot0_1.energyBarUseTf, 0, 1, slot0 / slot1)
		setText(slot0_1.energy_countTf, string.format("%d-<color=#f7c35f>%d</color>/%d", slot0, slot3_1, slot1))
	end, 1, -1)

	slot0_1.eneryTimer:Start()
	slot0_1.eneryTimer.func()
end

slot0.InitUnlockedFormulaList = function(slot0)
	local slot1, slot7, slot8, slot9, slot11, slot17
	slot0.formulaList = {}
	slot0.formulaToActivityDic = {}

	if slot0.addDelegateFormula then
		table.insert(slot0.formulaList, slot0.addDelegateFormula)

		return
	end

	slot1 = getProxy(IslandProxy):GetIsland():GetAblityAgency()
	slot2 = ipairs
	slot3 = pg.island_production_slot[slot0.slotId].activity_formula or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = slot6[1]
		slot8 = slot6[2]
		slot9 = getProxy(ActivityProxy):getActivityById(slot7)

		if slot9 then
			slot11 = slot9

			if not slot9.isEnd(slot11) then
				slot10 = ipairs
				slot11 = slot8 or {}

				for slot13, slot14 in slot10(slot11) do
					if pg.island_formula[slot14].unlock_type == 0 or slot1:IsUnlockFormuate(slot14) then
						table.insert(slot0.formulaList, slot14)

						slot0.formulaToActivityDic[slot14] = slot7
					end
				end
			end
		end
	end

	slot2 = ipairs
	slot3 = pg.island_production_slot[slot0.slotId].formula or {}

	for slot5, slot6 in slot2(slot3) do
		slot7 = pg.island_formula[slot6].unlock_type == 0
		slot8 = pg.island_formula[slot6].unlock_type == -1
		slot9 = true

		if slot8 then
			slot11 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetFormulaNums()

			for slot15, slot16 in ipairs(pg.island_combo[slot6].unlock_condition) do
				slot17 = slot16[1]
				slot18 = slot16[2]

				if not slot11[slot17] or slot11[slot17] < slot18 then
					slot9 = false

					break
				end
			end
		end

		if slot7 or slot1:IsUnlockFormuate(slot6) or slot8 and slot9 then
			table.insert(slot0.formulaList, slot6)
		end
	end
end

slot0.RefreshCurSelectCount = function(slot0)
	local slot2, slot4, slot7, slot8
	setText(slot0.curCountTips, tostring(slot0.addDelegateFormulaTimes or slot0.curSelectCount))

	slot2 = slot0.addDelegateFormulaTimes and slot0.curSelectCount - slot0.addDelegateFormulaTimes

	setText(slot0.addCountTips, "+" .. (slot2 or 0))
	setSlider(slot0.curCountNumSlider, 1, slot0.productMaxTime, slot0.curSelectCount)
	slot0:RefreshExtraProduct()

	slot3 = "×" .. slot0.formulaCfg.commission_product[1][2]
	slot4 = slot0:GetAniExtraGainByConfigName("efficiency_gains_num")

	if slot4 > 0 then
		slot3 = string.format("×(%s<color=#7df39f>+%d</color>)", slot0.formulaCfg.commission_product[1][2], slot4)
	end

	setText(slot0.currentformulaIcon:Find("icon_bg/product_count_bg/product_count"), slot3 .. i18n("island_production_tip"))

	slot5, slot6 = slot0:CacaluteProductTime()
	slot7 = 0

	for slot11, slot12 in ipairs(slot5) do
		slot7 = slot7 + slot12
	end

	slot8 = slot6 - slot7
	slot9 = pg.TimeMgr.GetInstance():DescCDTime(slot7)

	if slot8 > 0 then
		slot9 = string.format("%s(<color=#7df39f>-%s</color>)", slot9, pg.TimeMgr.GetInstance():DescCDTime(slot8))
	end

	setText(slot0.needTimeText, slot9)
end

slot0.RefreshExtraProduct = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot6, slot7, slot13, slot16, slot17, slot18, slot19, slot5_1
	slot1 = getProxy(IslandProxy):GetIsland():GetAblityAgency()

	if #slot0_1.formulaCfg.second_product == 0 or not slot1:IsUnlcokSecondProduct(slot0_1.selectFormulaId) then
		setActive(slot0_1.extraProduct, false)

		return
	end

	setActive(slot0_1.extraProduct, true)

	slot2 = slot0_1.formulaCfg.second_product_display[1][1]
	slot3 = slot0_1.formulaCfg.second_product_display[1][2]
	slot4 = pg.island_item_data_template[slot2]
	slot5_1 = Drop.New({
		count = 0,
		type = DROP_TYPE_ISLAND_ITEM,
		id = slot2
	})

	onButton(slot0_1, slot0_1.extraProductIcon, function ()
		slot0_1:ShowMsgBox({
			title = i18n("island_word_desc"),
			type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
			dropData = slot5_1
		})
	end)
	GetImageSpriteFromAtlasAsync("island/" .. slot4.icon, "", slot0_1.extraProductIcon)

	slot6 = "×" .. slot3
	slot7 = slot0_1:GetAniExtraGainByConfigName("efficiency_gains_bonus_num")

	if slot7 > 0 then
		slot6 = string.format("×(%s<color=#7df39f>+%d</color>)", slot3, slot7)
	end

	setText(slot0_1.extraProductNum, slot6 .. i18n("island_production_tip"))

	slot13 = slot0_1.formulaCfg.second_product[1]
	slot16 = (getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(pg.island_production_slot[slot0_1.slotId].place):GetDelegationSlotData(slot0_1.slotId):GetFromulaTatalCount(slot0_1.formulaCfg.id) + (slot0_1.canRewardTime or 0)) % slot13
	slot17 = slot0_1.addDelegateFormulaTimes and slot0_1.curSelectCount - slot0_1.addDelegateFormulaTimes
	slot18 = slot16 + (slot17 or slot0_1.curSelectCount)
	slot19 = math.floor(slot18 / slot13)
	slot0_1.extraProcess = slot18 % slot13

	setText(slot0_1.extraProductName, slot4.name .. "×" .. slot19)

	if slot0_1.addDelegateFormulaTimes then
		setActive(slot0_1.extraProductAddnum, true)
		setText(slot0_1.extraProductAddnum, "+" .. math.floor((slot16 + slot0_1.curSelectCount - slot0_1.addDelegateFormulaTimes) / slot13))
	else
		setActive(slot0_1.extraProductAddnum, false)
	end

	slot0_1.extraProductList:align(slot13)
end

slot0.CacaluteProductTime = function(slot0)
	local slot1
	slot1 = slot0.addDelegateFormulaTimes and slot0.curSelectCount - slot0.addDelegateFormulaTimes
	slot1 = slot1 or slot0.curSelectCount

	return IslandProductTimeHelper.CalculateTimeToProductFormula(slot0.selectedShipId, slot0.selectFormulaId, slot1, slot0.placeId, slot0.slotId), math.ceil(slot0.formulaCfg.workload / pg.island_set.base_efficiency.key_value_int) * slot1
end

slot0.CheckInPlace = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		if slot7 == slot1 then
			return true
		end
	end

	return false
end

slot0.GetAttrGrade = function(slot0, slot1)
	slot2 = pg.island_chara_att.all[#pg.island_chara_att.all]

	for slot6, slot7 in ipairs(pg.island_chara_att.all) do
		slot8 = pg.island_chara_att[slot7]
		slot10 = slot8.range[2]

		if slot8.range[1] <= slot1 and slot1 <= slot10 then
			slot2 = slot7

			break
		end
	end

	return slot2
end

slot0.GetAttrGrowingValueByBuff = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot2) do
		if slot7[1] == slot1 then
			return slot7[2]
		end
	end

	return 0
end

slot0.GetOneFormulaEnergyCost = function(slot0)
	return math.max(math.floor(slot0.formulaCfg.stamina_cost * (1 - IslandProductCostHelper.GetReducePercentInPlace(slot0.selectedShipId, slot0.placeId))), 1)
end

slot0.OnHide = function(slot0)
	slot0:UnBlurPanel()

	if slot0.eneryTimer then
		slot0.eneryTimer:Stop()
	end
end

slot0.OnDisable = function(slot0)
	slot0:OnHide()
end

slot0.OnDestroy = function(slot0)
	slot0:OnHide()
end

slot0.Show = function(slot0, ...)
	slot0:AddListeners()
	slot0.islandUIController:Show(true)
	slot0:OnShow(...)
end

slot0.Hide = function(slot0_1, slot1, slot2_1)
	local slot4
	slot4 = function()
		slot0_1:ClosePage(slot0_1)
		slot0_1:RemoveListeners()
		slot0_1:OnHide()

		if not slot2_1 then
			slot0_1:OnExit()
		end
	end

	if defaultValue(slot1, true) then
		slot0_1.islandUIController:Hide(true, slot4)
	else
		slot4()
	end
end

return slot0
