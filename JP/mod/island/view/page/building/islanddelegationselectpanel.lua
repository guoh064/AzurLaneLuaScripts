slot0 = class("IslandDelegationSelectPanel", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "IslandDelegationSelectPanel"
end

slot0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("close")
	slot0.layoutTF = slot0._tf:Find("layout")
	slot1 = slot0._tf:Find("layout/select_container/selectInfo")
	slot0.slotNameTF = slot1:Find("slotName")
	slot0.unlockSlot = slot1:Find("unlock")
	slot0.lockSlot = slot1:Find("lock")
	slot0.emptyAddShipTF = slot0.unlockSlot:Find("empty")
	slot0.quickBtn = slot0.unlockSlot:Find("emptyBtn")
	slot0.contentTF = slot0.unlockSlot:Find("content")
	slot0.processTF = slot0.contentTF:Find("process")
	slot0.selectShipTF = slot0.processTF:Find("ship/selectShip")
	slot0.selectShipBtn = slot0.selectShipTF:Find("selectShipButton")
	slot0.energySliderTF = slot0.selectShipTF:Find("energy/energy_bar")
	slot0.energyTFText = slot0.selectShipTF:Find("energy/Text")
	slot0.seletShipName = slot0.selectShipTF:Find("name")
	slot0.shipIconTF = slot0.selectShipTF:Find("icon_mask/icon")
	slot0.expGetTF = slot0.selectShipTF:Find("exp_get")

	setActive(slot0.expGetTF, false)

	slot0.selectFormulaBtn = slot0.processTF:Find("selectFormula")
	slot0.inprocessFormulaTF = slot0.processTF:Find("inprocess")
	slot0.inproduction = slot0.inprocessFormulaTF:Find("inproduction")
	slot0.speedupBtn = slot0.inproduction:Find("quick")
	slot0.timeTF = slot0.inproduction:Find("time/Text")
	slot0.roleDelegationSliderTF = slot0.inproduction:Find("time/time_bar")
	slot0.currentFormula = slot0.inprocessFormulaTF:Find("formulalayout/formula")
	slot0.currentFormulaIcon = slot0.currentFormula:Find("curformula")
	slot0.currentFormulaNum = slot0.currentFormulaIcon:Find("product_count_bg/product_count")
	slot0.currentFormulaLastNum = slot0.currentFormula:Find("tips_num")
	slot0.formulaProcess = slot0.currentFormula:Find("process"):GetComponent(typeof(Image))
	slot0.extraProduct = slot0.inprocessFormulaTF:Find("formulalayout/second_formula")
	slot0.extraProductIcon = slot0.extraProduct:Find("bg/icon")
	slot0.extraProductName = slot0.extraProduct:Find("name")
	slot0.extraProductNum = slot0.extraProductIcon:Find("product_count_bg/product_count")
	slot0.extraProductLastNum = slot0.extraProduct:Find("name/num")
	slot0.currentExtroFormula = slot0.inprocessFormulaTF:Find("formulalayout/second_formula")
	slot0.finishTF = slot0.contentTF:Find("finish")
	slot0.finishFurmalaIcon = slot0.finishTF:Find("formulalayout/formula/curformula")

	setText(slot0.finishTF:Find("formulalayout/formula/tips"), i18n("island_production_finish"))

	slot0.stopBtn = slot0.contentTF:Find("btns/stop")
	slot0.getBtn = slot0.contentTF:Find("btns/get")
	slot0.addBtn = slot0.contentTF:Find("btns/add")
	slot0.canRewardIcon = slot0.getBtn:Find("hasicon")
	slot0.canRewardNum = slot0.getBtn:Find("num")
	slot0.canExtraRewardIcon = slot0.getBtn:Find("extraIcon")
	slot0.canExtraRewardNum = slot0.getBtn:Find("extraNum")
	slot0.shipDetailsBtn = slot0.processTF:Find("ship/details")
	slot0.shipDetailsPanel = slot0._tf:Find("layout/ship_container")
	slot0.shipDetailBack = slot0.shipDetailsPanel:Find("back")
	slot0.shipSkillEmp = slot0.shipDetailsPanel:Find("skillEmp")
	slot0.shipSkillEmpDes = slot0.shipDetailsPanel:Find("skillEmp/Text")
	slot0.shipSkillDetails = slot0.shipDetailsPanel:Find("skill")
	slot0.shipDetailsIcon = slot0.shipSkillDetails:Find("icon")
	slot0.shipDetailsName = slot0.shipSkillDetails:Find("name"):GetComponent(typeof(Text))
	slot0.shipDetailsDes = slot0.shipSkillDetails:Find("desc/Text"):GetComponent(typeof(Text))

	setText(slot0.shipDetailsPanel:Find("title"), i18n("island_production_character_info"))
	setText(slot0.getBtn:Find("Text"), i18n("island_production_collect"))
	setText(slot0.addBtn:Find("num"), i18n("island_additional_production_tip1"))
	setText(slot0.currentFormula:Find("tips"), i18n("island_production_count"))
	setText(slot0.quickBtn:Find("Text"), i18n("island_quick_delegation"))
	slot0:ApplyDiff()

	slot0.extraProductList = UIItemList.New(slot0.extraProduct:Find("process"), slot0.extraProduct:Find("process/item"))
end

slot0.ApplyDiff = function(slot0)
	if slot0.contextData and slot0.contextData.isPermanent then
		setActive(slot0.closeBtn, false)
	end

	if slot0.contextData and slot0.contextData.alignRight then
		slot0.layoutTF.anchorMin = Vector2(1, 0.5)
		slot0.layoutTF.anchorMax = Vector2(1, 0.5)
		slot0.layoutTF.pivot = Vector2(1, 0.5)

		setAnchoredPosition(slot0.layoutTF, {
			x = -35,
			y = 0
		})
	end
end

slot0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.shipDetailsBtn, function ()
		slot0_1:ShowDetailPanel()
	end)
	onButton(slot0_1, slot0_1.shipDetailBack, function ()
		slot0_1:HideDetailPanel()
	end)
	onButton(slot0_1, slot0_1.emptyAddShipTF, function ()
		slot0_1:OpenShipSelectPage()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.selectShipBtn, function ()
		slot0_1:OpenShipSelectPage()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.selectFormulaBtn, function ()
		slot0_1:OpenFormulaSelectPage()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		local slot1
		slot1 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0_1.placeId):GetDelegationSlotData(slot0_1.slotId)

		if not slot1 then
			return
		end

		slot0_1:emit(IslandMediator.GET_DELEGATION_AWARD, slot0_1.placeId, slot0_1.slotId, not slot1:GetSlotRoleData() and slot1:GetSlotRewardData() and 2 or 1, nil, slot0_1.contextData.isPost)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.stopBtn, function ()
		slot0_1:emit(IslandMediator.STOP_DELEGATION, slot0_1.placeId, slot0_1.slotId)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.speedupBtn, function ()
		slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandTicketUsePage", {
			IslandUseTicketCommand.TYPES.APPOINT,
			slot0_1.slotId
		})
	end, SFX_PANEL)

	slot1 = slot0_1.extraProductList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventInit then
			-- Nothing
		elseif slot0 == UIItemList.EventUpdate then
			setActive(slot2:Find("inprocess"), slot1 < slot0_1.extraProcess)
		end
	end)
	onButton(slot0_1, slot0_1.quickBtn, function ()
		local slot1, slot2, slot4, slot6
		slot1, slot2 = (function ()
			return UnpackIntFromString(PlayerPrefs.GetString(IslandStartDelegationCommand.GetLocalKeyForLastData(slot0_1.slotId), ""))
		end)()
		slot4 = math.max(math.floor(pg.island_formula[slot2].stamina_cost * (1 - IslandProductCostHelper.GetReducePercentInPlace(slot1, slot0_1.placeId))), 1)
		slot6 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot1)

		if not slot6:IsDelegable() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_quick_delegation_notenough_onduty", slot6:GetName()))

			slot0_1.selectedShipId = 1
		elseif slot6:GetCurrentEnergy() < slot4 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_quick_delegation_notenough_encourage", slot6:GetName()))

			slot0_1.selectedShipId = 1
		else
			slot0_1.selectedShipId = slot1
		end

		slot0_1:OpenFormulaSelectPage(nil, nil, nil, nil, slot2)
	end, SFX_PANEL)
end

slot0.ShowDetailPanel = function(slot0)
	setActive(slot0.shipDetailsPanel, true)

	slot1 = slot0.showShip:GetSkill()
	slot2 = slot1:IsUnlock()

	setActive(slot0.shipSkillDetails, slot2)
	setActive(slot0.shipSkillEmp, not slot2)
	setText(slot0.shipSkillEmpDes, i18n("island_need_star", slot0.showShip:GetSkillUnlockLevel()))
	GetImageSpriteFromAtlasAsync("island/IslandSkillIcon/" .. slot1:GetIcon(), "", slot0.shipDetailsIcon)

	slot0.shipDetailsName.text = string.format("%s - %s", slot1:GetName(), "[Lv." .. slot1:GetLevel() .. "]")
	slot0.shipDetailsDes.text = slot1:GetEffectDesc()
end

slot0.HideDetailPanel = function(slot0)
	setActive(slot0.shipDetailsPanel, false)
end

slot0.Show = function(slot0, slot1, slot2, slot3, slot4)
	slot0.super.Show(slot0)

	slot0.loadCharacterFunc = slot3
	slot0.unLoadCharacterFunc = slot4
	slot0.selectedShipId = slot2
	slot0.commissionId = slot1 or slot0.commissionId
	slot0.slotId = pg.island_production_commission[slot0.commissionId].slot
	slot0.placeId = pg.island_production_slot[slot0.slotId].place

	if slot0.placeId == IslandProductConst.PasturePlaceId then
		IslandGuideChecker.CheckGuide("ISLAND_GUIDE_24")
	end

	slot0.timeMgr = pg.TimeMgr.GetInstance()

	slot0:HideDetailPanel()
	slot0:Flush()
end

slot0.Flush = function(slot0)
	slot0:FlushInfos()
	slot0:StopTimer()
	slot0:StartTimer()
end

slot0.FlushInfos = function(slot0_1)
	local slot4, slot5, slot6, slot7, slot8, slot10, slot11, slot13, slot14, slot16, slot17, slot18, slot19, slot21, slot22
	slot0_1.slotData = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0_1.placeId):GetDelegationSlotData(slot0_1.slotId)

	setText(slot0_1.slotNameTF, pg.island_production_place[slot0_1.placeId].name .. "-" .. pg.island_production_commission[slot0_1.commissionId].name)
	setActive(slot0_1.lockSlot, not slot0_1.slotData)
	setActive(slot0_1.unlockSlot, slot0_1.slotData)
	setActive(slot0_1.addBtn, false)
	setActive(slot0_1.canExtraRewardIcon, false)
	setActive(slot0_1.canExtraRewardNum, false)

	if not slot0_1.slotData then
		return
	end

	if slot0_1.slotData:CanStartDelegation() then
		setActive(slot0_1.finishTF, false)
		setActive(slot0_1.emptyAddShipTF, not slot0_1.selectedShipId)
		setActive(slot0_1.contentTF, slot0_1.selectedShipId)

		if PlayerPrefs.GetString(IslandStartDelegationCommand.GetLocalKeyForLastData(slot0_1.slotId), "") ~= "" then
			setActive(slot0_1.quickBtn, true)
		else
			setActive(slot0_1.quickBtn, false)
		end

		setActive(slot0_1.processTF, slot0_1.selectedShipId)
		setActive(slot0_1.selectShipBtn, slot0_1.selectedShipId)
		setActive(slot0_1.selectFormulaBtn, slot0_1.selectedShipId)
		setActive(slot0_1.inprocessFormulaTF, false)

		if slot0_1.selectedShipId then
			slot0_1.showShip = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0_1.selectedShipId)
			slot6 = slot0_1.showShip:GetCurrentEnergy()
			slot7 = slot0_1.showShip:GetMaxEnergy()

			setText(slot0_1.energyTFText, slot6 .. "/" .. slot7)
			setSlider(slot0_1.energySliderTF, 0, 1, slot6 / slot7)
			setText(slot0_1.seletShipName, slot0_1.showShip:GetName())
			GetImageSpriteFromAtlasAsync("ShipYardIcon/" .. IslandShip.StaticGetPrefab(slot0_1.selectedShipId), "", slot0_1.shipIconTF)
		end

		setActive(slot0_1.stopBtn, false)
		setActive(slot0_1.getBtn, false)
	else
		setActive(slot0_1.contentTF, true)
		setActive(slot0_1.emptyAddShipTF, false)
		setActive(slot0_1.quickBtn, false)
		setActive(slot0_1.selectShipBtn, false)
		setActive(slot0_1.selectFormulaBtn, false)

		slot4 = slot0_1.slotData:GetSlotRoleData()
		slot5 = slot0_1.slotData:GetSlotRewardData()
		slot6 = not slot4 and slot5

		setActive(slot0_1.processTF, not slot6)
		setActive(slot0_1.finishTF, slot6)
		setActive(slot0_1.getBtn, slot6)
		setActive(slot0_1.stopBtn, not slot6)
		setActive(slot0_1.inprocessFormulaTF, not slot6)

		if slot6 then
			slot7 = slot5.formula_id
			slot8 = pg.island_formula[slot7].commission_product

			GetImageSpriteFromAtlasAsync("island/" .. Drop.New({
				count = 0,
				type = DROP_TYPE_ISLAND_ITEM,
				id = slot8[1][1]
			}):getConfigTable().icon, "", slot0_1.canRewardIcon)

			slot13 = slot5.main_num
			slot13 = slot13 or 0
			slot14 = "×" .. slot5.formula_drop_list[1].num * slot8[1][2] + slot13

			if slot13 > 0 then
				setTextColor(slot0_1.canRewardNum, Color.NewHex("#7df39f"))
			else
				setTextColor(slot0_1.canRewardNum, Color.NewHex("#FFFFFF"))
			end

			setText(slot0_1.canRewardNum, slot14)
			GetImageSpriteFromAtlasAsync("island/" .. pg.island_item_data_template[pg.island_formula[slot7].item_id].icon, "", slot0_1.finishFurmalaIcon)

			if slot5.formula_drop_list[2] then
				setActive(slot0_1.canExtraRewardIcon, true)
				setActive(slot0_1.canExtraRewardNum, true)
				GetImageSpriteFromAtlasAsync("island/" .. Drop.New({
					count = 0,
					type = DROP_TYPE_ISLAND_ITEM,
					id = pg.island_formula[slot7].second_product_display[1][1]
				}):getConfigTable().icon, "", slot0_1.canExtraRewardIcon)

				slot21 = slot5.other_num
				slot21 = slot21 or 0
				slot22 = "×" .. slot5.formula_drop_list[2].num * pg.island_formula[slot7].second_product_display[1][2] + slot21

				if slot21 > 0 then
					setTextColor(slot0_1.canExtraRewardNum, Color.NewHex("#7df39f"))
				else
					setTextColor(slot0_1.canExtraRewardNum, Color.NewHex("#FFFFFF"))
				end

				setText(slot0_1.canExtraRewardNum, slot22)
			end
		end

		if slot4 then
			local slot15_1
			slot0_1.showShip = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot4.ship_id)
			slot7 = slot0_1.showShip:GetCurrentEnergy()
			slot8 = slot0_1.showShip:GetMaxEnergy()

			setText(slot0_1.energyTFText, slot7 .. "/" .. slot8)
			setSlider(slot0_1.energySliderTF, 0, 1, slot7 / slot8)
			setText(slot0_1.seletShipName, slot0_1.showShip:GetName())
			GetImageSpriteFromAtlasAsync("ShipYardIcon/" .. IslandShip.StaticGetPrefab(slot4.ship_id), "", slot0_1.shipIconTF)

			slot10 = slot4.formula_id
			slot11 = pg.island_formula[slot10]
			slot13 = slot11.commission_product[1][1]
			slot14 = pg.island_item_data_template[slot13]
			slot15_1 = Drop.New({
				count = 0,
				type = DROP_TYPE_ISLAND_ITEM,
				id = slot13
			})

			onButton(slot0_1, slot0_1.currentFormulaIcon, function ()
				slot0_1.contextData:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot15_1
				})
			end)
			GetImageSpriteFromAtlasAsync("island/" .. slot14.icon, "", slot0_1.currentFormulaIcon)
			setText(slot0_1.currentFormulaNum, "×" .. slot11.commission_product[1][2])
			GetImageSpriteFromAtlasAsync("island/" .. slot14.icon, "", slot0_1.canRewardIcon)

			slot16 = getProxy(IslandProxy):GetIsland():GetAblityAgency()

			if #slot11.second_product == 0 or not slot16:IsUnlcokSecondProduct(slot10) then
				setActive(slot0_1.extraProduct, false)
				setActive(slot0_1.canExtraRewardIcon, false)
				setActive(slot0_1.canExtraRewardNum, false)
			else
				local slot20_1
				setActive(slot0_1.extraProduct, true)

				slot17 = slot11.second_product_display
				slot18 = slot17[1][1]
				slot19 = pg.island_item_data_template[slot18]

				GetImageSpriteFromAtlasAsync("island/" .. slot19.icon, "", slot0_1.extraProductIcon)
				GetImageSpriteFromAtlasAsync("island/" .. slot19.icon, "", slot0_1.canExtraRewardIcon)
				setText(slot0_1.extraProductName, slot19.name)
				setText(slot0_1.extraProductNum, "×" .. slot17[1][2])

				slot20_1 = Drop.New({
					count = 0,
					type = DROP_TYPE_ISLAND_ITEM,
					id = slot18
				})

				onButton(slot0_1, slot0_1.extraProductIcon, function ()
					slot0_1.contextData:ShowMsgBox({
						title = i18n("island_word_desc"),
						type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
						dropData = slot20_1
					})
				end)
			end
		end
	end
end

slot0.AfterShipSelect = function(slot0, slot1)
	slot0.selectedShipId = slot1

	slot0:Flush()
	existCall(slot0.loadCharacterFunc, slot0.selectedShipId)
	slot0:OpenFormulaSelectPage()
end

slot0.OpenShipSelectPage = function(slot0_1)
	slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandShipSelectPage", {
		{
			needWorkSpeed = true,
			showType = IslandSelectShipCard.SHOW_TYPE.PLACE,
			attrType = pg.island_production_slot[slot0_1.slotId].attribute,
			confirmFunc = function (slot0)
				slot0_1:AfterShipSelect(slot0[1])
			end,
			placeId = slot0_1.placeId
		}
	})
end

slot0.OpenFormulaSelectPage = function(slot0_1, slot1, slot2, slot3, slot4, slot5)
	slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandFormulaSelectPage", {
		{
			commissionId = slot0_1.commissionId,
			selectedShipId = slot4 or slot0_1.selectedShipId,
			unLoadCharacterFunc = slot0_1.unLoadCharacterFunc,
			addDelegateFormula = slot1,
			addDelegateFormulaTimes = slot2,
			canRewardTime = slot3,
			selectFormulaId = slot5,
			confirmFunc = function ()
				if slot0_1.contextData and slot0_1.contextData.isPermanent then
					return
				end

				slot0_1:Hide()
			end
		}
	})
	slot0_1:HideDetailPanel()
end

slot0.UpdateTime = function(slot0_1)
	local slot2, slot4, slot7, slot8, slot9, slot10, slot13, slot14, slot15, slot16, slot17, slot18, slot19, slot20, slot24, slot25, slot26, slot27, slot3_1, slot5_1, slot6_1, slot12_1
	slot2 = getProxy(IslandProxy):GetIsland():GetBuildingAgency():GetBuilding(slot0_1.placeId):GetDelegationSlotData(slot0_1.slotId)

	if not slot2 then
		slot0_1:FlushInfos()

		return
	end

	slot3_1 = slot2:GetSlotRoleData()

	if not slot3_1 then
		slot0_1:FlushInfos()

		return
	end

	slot4 = slot3_1:GetFinishTime() - slot0_1.timeMgr:GetServerTime()

	setText(slot0_1.timeTF, slot0_1.timeMgr:DescCDTime(slot4))
	setSlider(slot0_1.roleDelegationSliderTF, 0, 1, 1 - slot4 / slot3_1:GetAllTime())

	slot5_1 = slot3_1:CanRewardTimes()
	slot6_1 = slot3_1.formula_id
	slot7 = pg.island_formula[slot6_1]
	slot8 = slot3_1:GetCurrentCanRewardExtraMainNum()
	slot9 = "×" .. tostring(slot7.commission_product[1][2] * slot5_1 + slot8)

	if slot8 and slot8 > 0 then
		setTextColor(slot0_1.canRewardNum, Color.NewHex("#7df39f"))
	else
		setTextColor(slot0_1.canRewardNum, Color.NewHex("#FFFFFF"))
	end

	setText(slot0_1.canRewardNum, slot9)

	slot10 = slot3_1:InCurrentTime()
	slot0_1.formulaProcess.fillAmount = (slot0_1.timeMgr:GetServerTime() - slot3_1:InCurrentTimeStart(slot10)) / slot3_1:CurrentTimeNeed(slot10)
	slot12_1 = slot3_1:LastTimes()

	setText(slot0_1.currentFormulaLastNum, slot12_1)

	slot13 = slot3_1:GetExtraMainProduct(slot10)
	slot14 = "×" .. slot7.commission_product[1][2]

	if slot13 > 0 then
		slot14 = string.format("×(%s<color=#7df39f>+%d</color>)", slot7.commission_product[1][2], slot13)
	end

	setText(slot0_1.currentFormulaNum, slot14 .. i18n("island_production_tip"))

	if slot5_1 > 0 then
		setActive(slot0_1.getBtn, true)
		setActive(slot0_1.addBtn, false)
	else
		setActive(slot0_1.addBtn, slot12_1 < (slot7.production_limit or 5))
		onButton(slot0_1, slot0_1.addBtn, function ()
			slot0_1:OpenFormulaSelectPage(slot6_1, slot12_1, slot5_1, slot3_1.ship_id)
		end, SFX_PANEL)
	end

	if #slot7.second_product == 0 or not getProxy(IslandProxy):GetIsland():GetAblityAgency():IsUnlcokSecondProduct(slot6_1) then
		return
	end

	slot15 = slot3_1:GetExtraExtraProduct(slot10)
	slot16 = "×" .. slot7.second_product_display[1][2]

	if slot15 > 0 then
		slot16 = string.format("×(%s<color=#7df39f>+%d</color>)", slot7.second_product_display[1][2], slot15)
	end

	setText(slot0_1.extraProductNum, slot16 .. i18n("island_production_tip"))

	slot17 = slot2:GetFromulaTatalCount(slot7.id)
	slot18 = slot17 + slot5_1
	slot19 = slot7.second_product[1]
	slot20 = slot18 % slot19

	if slot20 ~= slot0_1.extraProcess then
		slot0_1.extraProcess = slot20

		slot0_1.extraProductList:align(slot19)
	end

	setText(slot0_1.extraProductLastNum, "×" .. math.floor((slot12_1 + slot20) / slot19))

	slot24 = math.floor(slot18 / slot19) - math.floor(slot17 / slot19)

	setActive(slot0_1.canExtraRewardIcon, slot24 > 0)
	setActive(slot0_1.canExtraRewardNum, slot24 > 0)

	if slot24 > 0 then
		slot25 = slot17 % slot19
		slot26 = 0

		for slot30 = 1, slot24 do
			slot26 = slot26 + slot3_1:GetExtraExtraProduct(math.floor((slot10 - (slot30 - 1) * slot19 + slot25) / slot19) * slot19 - slot25)
		end

		slot27 = "×" .. slot7.second_product_display[1][2] * slot24 + slot26

		if slot26 > 0 then
			setTextColor(slot0_1.canExtraRewardNum, Color.NewHex("#7df39f"))
		else
			setTextColor(slot0_1.canExtraRewardNum, Color.NewHex("#FFFFFF"))
		end

		setText(slot0_1.canExtraRewardNum, slot27)
	end
end

slot0.StartTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1:UpdateTime()
end

slot0.StopTimer = function(slot0)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Hide = function(slot0)
	slot0.super.Hide(slot0)
	slot0:OnHide()
end

slot0.OnHide = function(slot0)
	slot0:StopTimer()
end

slot0.OnDestroy = function(slot0)
	slot0:OnHide()
end

return slot0
