local slot0, slot1_0, slot2_0
slot0 = class("IslandShipSelectPage", import("...base.IslandBasePage"))

slot0.getUIName = function(slot0)
	return "IslandShipSelectUI"
end

slot0.OnLoaded = function(slot0_1)
	slot0_1.backBtn = slot0_1._tf:Find("adapt/top/back")
	slot0_1.title = slot0_1._tf:Find("adapt/top/title/Text")

	setText(slot0_1.title, i18n("island_select_ship"))

	slot0_1.frameTF = slot0_1._tf:Find("frame")
	slot0_1.shipRectCom = slot0_1.frameTF:Find("ships"):GetComponent("LScrollRect")

	setText(slot0_1.frameTF:Find("selected/Text"), i18n("island_select_ship_label_1"))

	slot0_1.selectedTextCom = slot0_1.frameTF:Find("selected/num"):GetComponent("Text")
	slot0_1.benefitsTF = slot0_1._tf:Find("benefits")
	slot0_1.benefitTipBtn = slot0_1.benefitsTF:Find("tip/help")

	setText(slot0_1.benefitsTF:Find("tip/Text"), i18n("island_select_ship_overview"))

	slot0_1.mainAttrBar = slot0_1.benefitsTF:Find("main/slider/bar")

	setText(slot0_1.benefitsTF:Find("main/Text"), IslandShipAttr.ATTRS_CH[IslandShipAttr.MANAGE_KEY])

	slot0_1.subAttrUIList = UIItemList.New(slot0_1.benefitsTF:Find("subs"), slot0_1.benefitsTF:Find("subs/tpl"))
	slot0_1.infoEmptyTF = slot0_1._tf:Find("info/empty")

	setText(slot0_1.infoEmptyTF:Find("Image/Text"), i18n("island_select_ship"))

	slot0_1.infoEmptyTitleTF = slot0_1.infoEmptyTF:Find("name")
	slot0_1.infoPanel = slot0_1._tf:Find("info/content")
	slot0_1.nameTF = slot0_1.infoPanel:Find("name")
	slot0_1.levelTF = slot0_1.infoPanel:Find("name/level")
	slot0_1.attrUIList = UIItemList.New(slot0_1.infoPanel:Find("attrs"), slot0_1.infoPanel:Find("attrs/tpl"))
	slot0_1.skillTF = slot0_1.infoPanel:Find("skill")
	slot0_1.energyTFInfo = slot0_1.infoPanel:Find("selectShipEnergyInfo")
	slot0_1.energyTF = slot0_1.energyTFInfo:Find("energy")
	slot0_1.energyCostSilderTF = slot0_1.energyTF:Find("energy_bar_cost")
	slot0_1.giftBtn = slot0_1.energyTFInfo:Find("gift")
	slot0_1.statusTF = slot0_1.infoPanel:Find("status")
	slot0_1.sureBtn = slot0_1._tf:Find("sure")

	setText(slot0_1.sureBtn:Find("Text"), i18n("island_shipselect_confirm"))

	slot0_1.indexBtn = slot0_1._tf:Find("frame/filter_panel/IndexIco")
	slot0_1.orderBtn = slot0_1._tf:Find("frame/filter_panel/index")
	slot0_1.orderIco = slot0_1._tf:Find("frame/filter_panel/index/content/icon/icon")
	slot0_1.orderTxt = slot0_1._tf:Find("frame/filter_panel/index/content/Text"):GetComponent(typeof(Text))
	slot0_1.shipIconTF = slot0_1.energyTFInfo:Find("icon_mask/icon")
	slot0_1.energyTimeTextTf = slot0_1.energyTFInfo:Find("time_Text")
	slot0_1.recoveryTimeTips = slot0_1.infoPanel:Find("selectShipEnergyInfo/recoveryTimeTips")
	slot0_1.skill = slot0_1.infoPanel:Find("skill")
	slot0_1.skillEmp = slot0_1.infoPanel:Find("skillEmp")
	slot0_1.skillEmpDes = slot0_1.skillEmp:Find("Text")
	slot0_1.skillInuse = slot0_1.skill:Find("skill_tab_bg/iconBright")
	slot0_1.skillUnuse = slot0_1.skill:Find("skill_tab_bg/iconDark")
	slot0_1.skillName = slot0_1.skill:Find("name"):GetComponent(typeof(Text))
	slot0_1.skillDes = slot0_1.skill:Find("desc/Text"):GetComponent(typeof(Text))
	slot0_1.shipContent = slot0_1.frameTF:Find("ships")
	slot0_1.shipEmpty = slot0_1.frameTF:Find("empShip")
	slot0_1.addStutasTF = slot0_1._tf:Find("addStutas")
	slot0_1.energyStutasTF = slot0_1._tf:Find("energyStutas")
	slot0_1.energyStutasTFNum = slot0_1._tf:Find("energyStutas/num")
	slot0_1.addStutasNum = slot0_1._tf:Find("addStutas/num")
	slot0_1.addStutasBtn = slot0_1._tf:Find("addStutas/num/tipbtn")
	slot0_1.addStutasInfoPanel = slot0_1._tf:Find("addinfo_panel")
	slot0_1.buffInfoUIList = UIItemList.New(slot0_1.addStutasInfoPanel:Find("effects"), slot0_1.addStutasInfoPanel:Find("effects/tpl"))

	setText(slot0_1.addStutasInfoPanel:Find("Text"), i18n("island_production_speed_tip2"))

	slot0_1.buffInfoEmptyTF = slot0_1.addStutasInfoPanel:Find("empty")

	setText(slot0_1.buffInfoEmptyTF:Find("Text"), i18n("island_manage_no_addition"))
	slot0_1.buffInfoUIList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.buffInfos[slot1 + 1]

			setText(slot2:Find("bg/name"), slot3.name)
			setText(slot2:Find("bg/effect"), slot3.effect)
		end
	end)
	setText(slot0_1.shipEmpty:Find("Text"), i18n("island_production_selected_tip2"))
	setText(slot0_1.recoveryTimeTips, i18n("island_ship_energy_recoverytips"))
end

slot0.AddListeners = function(slot0)
	slot0:AddListener(GAME.ISLAND_FOLLOWER_OP_DONE, slot0.OnFollowerOp)
	slot0:AddListener(GAME.ISLAND_GIVE_GIFT_DONE, slot0.OnUseItem)
end

slot0.RemoveListeners = function(slot0)
	slot0:RemoveListener(GAME.ISLAND_FOLLOWER_OP_DONE, slot0.OnFollowerOp)
	slot0:RemoveListener(GAME.ISLAND_GIVE_GIFT_DONE, slot0.OnUseItem)
end

slot0.OnUseItem = function(slot0)
	slot0:ClosePage(IslandShipStatusBox)
	slot0:FlushInfo()
end

slot0.OnFollowerOp = function(slot0, slot1)
	for slot5, slot6 in pairs(slot0.cards) do
		if slot6.id == slot1 then
			slot6:UpdateFollowMask()
		end
	end
end

slot0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:Hide()
		existCall(slot0_1.cancelFunc)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.addStutasBtn, function ()
		if isActive(slot0_1.addStutasInfoPanel) then
			setActive(slot0_1.addStutasInfoPanel, false)
		else
			setActive(slot0_1.addStutasInfoPanel, true)
			slot0_1.buffInfoUIList:align(#slot0_1.buffInfos)
			setActive(slot0_1.buffInfoEmptyTF, #slot0_1.buffInfos == 0)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.sureBtn, function ()
		local slot1, slot2_2
		slot1 = getProxy(IslandProxy):GetIsland():GetFollowerAgency()
		slot2_2 = {}

		for slot6, slot7 in ipairs(slot0_1.selectedIds) do
			if slot1:Following(slot7) then
				table.insert(slot2_2, slot7)
			end
		end

		if #slot2_2 > 0 then
			slot0_1:ShowMsgBox({
				type = IslandMsgBox.TYPE_COMMON,
				content = i18n("island_cancel_follow_tip"),
				onYes = function ()
					local slot0
					slot0 = {}

					for slot4, slot5_3 in ipairs(slot2_2) do
						table.insert(slot0, function (slot0)
							slot0_1:emit(IslandMediator.DEL_FOLLOWER, slot5_3, slot0)
						end)
					end

					seriesAsync(slot0, function ()
						slot0_1:Hide()
						existCall(slot0_1.confirmFunc, slot0_1.selectedIds)
					end)
				end
			})

			return
		end

		slot0_1:Hide()
		existCall(slot0_1.confirmFunc, slot0_1.selectedIds)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.indexBtn, function (slot0)
		if slot0 then
			slot0_1:emit(IslandMediator.OPEN_SHIP_INDEX, {
				OnFilter = function (slot0)
					slot0_1:OnFilter(slot0)
				end,
				defaultIndex = slot0_1.sortData,
				needWorkSpeed = slot0_1.needWorkSpeed
			})
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.orderBtn, function ()
		slot0_1.selectAsc = not slot0_1.selectAsc

		slot0_1:UpdateSortBtn()
		slot0_1:FlushShips()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.benefitTipBtn, function ()
		slot0_1:ShowMsgBox({
			hideNo = true,
			type = IslandMsgBox.TYPE_COMMON,
			content = i18n("island_manage_help_tip")
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("adapt/top/title/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.island_help_commission.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.giftBtn, function ()
		if not slot0_1.showId or slot0_1.showId == IslandCharacterAgency.NPC_CONFIG_ID then
			return
		end

		slot0_1:OpenPage(IslandShipStatusBox, slot0_1.showId)
	end, SFX_PANEL)

	slot1 = slot0_1.subAttrUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventInit then
			slot3 = IslandShipAttr.ATTRS[slot1 + 1]
			slot2.name = slot3

			setText(slot2:Find("Text"), IslandShipAttr.ToChinese(slot3))
		elseif slot0 == UIItemList.EventUpdate then
			setFillAmount(slot2:Find("slider/bar"), slot0_1:GetShipsAttrProgress(IslandShipAttr.ATTRS[slot1 + 1]))
		end
	end)

	slot0_1.shipRectCom.onInitItem = function(slot0)
		slot0_1:OnInitShip(slot0)
	end

	slot0_1.shipRectCom.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateShip(slot0, slot1)
	end

	slot0_1.cards = {}
	slot0_1.selectAsc = true
	slot0_1.sortData = {
		sortIndex = IslandShipIndexLayer.SortLevel,
		campIndex = ShipIndexConst.CampAll,
		rarityIndex = ShipIndexConst.RarityAll,
		extraIndex = IslandShipIndexLayer.ExtraALL
	}

	slot0_1:UpdateSortBtn()

	slot0_1.timeMgr = pg.TimeMgr.GetInstance()
end

slot0.OnFilter = function(slot0, slot1)
	slot0.sortData = slot1

	slot0:UpdateSortBtn()
	slot0:FlushShips()
end

slot0.UpdateSortBtn = function(slot0)
	slot0.orderIco.localScale = slot0.selectAsc and Vector3(1, 1, 1) or Vector3(1, -1, 1)
	slot1, slot2 = IslandShipIndexLayer.getSortFuncAndName(slot0.sortData.sortIndex, slot0.selectAsc)
	slot0.orderTxt.text = i18n(slot2)
end

slot0.UpdateAttrs = function(slot0_1, slot1_1)
	local slot2_1
	slot2_1 = IslandShipAttr.ATTRS

	slot0_1.attrUIList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateAttr(slot2, slot2_1, slot1 + 1, slot1_1)
		end
	end)
	slot0_1.attrUIList:align(#slot2_1)
end

slot0.UpdateAttr = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot11
	slot5 = slot2[slot3]
	slot6 = slot4:GetAttr(slot5)

	setText(slot1:Find("name"), IslandShipAttr.ToChinese(slot5))

	slot7 = IslandProductTimeHelper.GetAttributeAddPercentByAttribute(slot4.id, slot3)
	slot8 = nil

	setTextColor(slot1:Find("value"), Color.NewHex(slot7 > 0 and "#00B91E" or slot7 < 0 and "#FF6767" or "#393A3C"))

	slot9 = slot7 ~= 0 and math.floor(slot6 * (1 + 0.01 * slot7))
	slot9 = slot9 or slot6

	setText(slot1:Find("value"), slot9)

	if slot7 ~= 0 then
		local slot10_1
		slot10_1 = _.select(slot4:GetDisplayStatus(), function (slot0)
			return slot0:GetBuffType() == IslandBuffType.SHIP_ATTR
		end)

		onButton(slot0_1, slot1, function ()
			slot0_1:ShowMsgBox({
				hideNo = true,
				type = IslandMsgBox.TYPE_SHIP_OWN_STATUS,
				title = i18n("island_word_ship_buff_desc"),
				statusList = slot10_1
			})
		end, SFX_PANEL)
	else
		removeOnButton(slot1)
	end

	slot11 = IslandShipAttr.Grade2Img(slot4:GetAttrGradeByValue(slot9))
	slot1:Find("grade"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/IslandShipUI_atlas", slot11[1])
	slot1:Find("grade_bg"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("ui/IslandShipUI_atlas", slot11[2])

	setActive(slot1:Find("vx_tpl"), slot0_1.attrType == slot3)
end

slot0.OnShow = function(slot0, slot1)
	slot0:BlurPanel()

	slot0.showType = slot1.showType or IslandSelectShipCard.SHOW_TYPE.PLACE
	slot0.selectNum = slot1.selectNum or 1
	slot0.selectedIds = slot1.selectedIds or {}
	slot0.attrType = slot1.attrType
	slot0.confirmFunc = slot1.confirmFunc
	slot0.cancelFunc = slot1.cancelFunc
	slot0.placeId = slot1.placeId
	slot0.restId = slot1.restId
	slot0.showBenefits = slot1.showBenefits
	slot0.needWorkSpeed = slot1.needWorkSpeed or false
	slot0.autoCollectionSelectShip = slot1.autoCollectionSelectShip

	setText(slot0.infoEmptyTitleTF, slot1.emptyInfoTitle or "")

	slot0.energyCost = slot1.energyCost or 0
	slot0.characterAgency = getProxy(IslandProxy):GetIsland():GetCharacterAgency()

	if slot0.needWorkSpeed then
		slot0.sortData.sortIndex = IslandShipIndexLayer.SortWorkSpeed
	else
		slot0.sortData.sortIndex = IslandShipIndexLayer.SortLevel
	end

	slot0:UpdateSortBtn()
	slot0:FlushShips(#slot0.selectedIds == 0 and slot0.selectNum == 1)
end

slot0.CheckHasSelected = function(slot0, slot1)
	if not slot0.autoCollectionSelectShip then
		return false
	end

	slot2 = false

	for slot6, slot7 in pairs(slot0.autoCollectionSelectShip) do
		if slot1 == slot7 then
			slot2 = true
		end
	end

	return slot2
end

slot0.OnInitShip = function(slot0, slot1)
	slot0.cards[slot1] = IslandSelectShipCard.New(slot1)
end

slot0.OnUpdateShip = function(slot0_1, slot1, slot2)
	local slot3_1, slot4_1, slot5_1
	slot3_1 = slot0_1.cards[slot2]

	if not slot3_1 then
		slot0_1:OnInitItem(slot2)

		slot3_1 = slot0_1.cards[slot2]
	end

	slot4_1 = slot0_1.showShips[slot1 + 1]
	slot5_1 = slot0_1.characterAgency
	slot5_1 = slot5_1:GetShipById(slot4_1)

	onButton(slot0_1, slot3_1.go, function ()
		if slot0_1:CheckHasSelected(slot4_1) then
			return
		end

		if getProxy(IslandProxy):GetIsland():GetFollowerAgency():Following(slot4_1) then
			slot0_1:ShowMsgBox({
				content = i18n("island_cancel_follow_tip"),
				onYes = function ()
					slot0_1:emit(IslandMediator.DEL_FOLLOWER, slot4_1)
				end
			})

			return
		end

		if not slot5_1:IsDelegable() then
			return
		end

		if slot0_1.showId == slot3_1.id then
			slot0_1.showId = nil
		else
			slot0_1.showId = slot3_1.id
		end

		if table.contains(slot0_1.selectedIds, slot3_1.id) then
			table.removebyvalue(slot0_1.selectedIds, slot3_1.id)
		elseif slot0_1.selectNum == 1 then
			slot0_1.selectedIds = {
				slot3_1.id
			}
		else
			if slot0_1.selectNum <= #slot0_1.selectedIds then
				return
			end

			table.insert(slot0_1.selectedIds, slot3_1.id)
		end

		for slot3, slot4 in pairs(slot0_1.cards) do
			slot4:UpdateSelected(slot0_1.selectedIds)
		end

		slot0_1:FlushInfo()
	end, SFX_PANEL)

	if slot0_1.showType == IslandSelectShipCard.SHOW_TYPE.PLACE then
		slot3_1:Update(slot0_1.showType, slot4_1, slot0_1.attrType, slot0_1.placeId, slot0_1.selectedIds, slot0_1.autoCollectionSelectShip)
	elseif slot0_1.showType == IslandSelectShipCard.SHOW_TYPE.RESTAURANT then
		slot3_1:Update(slot0_1.showType, slot4_1, slot0_1.attrType, slot0_1.restId, slot0_1.selectedIds, slot0_1.autoCollectionSelectShip)
	end
end

slot0.FlushShips = function(slot0, slot1)
	local slot2
	slot0.showShips = slot0:GetShips()

	if #slot0.showShips ~= 0 and slot1 then
		slot2 = slot0:GetFristSelectableShipId()

		if slot2 then
			slot0.showId = slot2

			table.insert(slot0.selectedIds, slot2)
		end
	end

	slot0.showId = slot0.selectedIds[1]

	setActive(slot0.shipContent, #slot0.showShips ~= 0)
	setActive(slot0.shipEmpty, #slot0.showShips == 0)
	slot0.shipRectCom:SetTotalCount(#slot0.showShips)
	slot0:FlushInfo()
end

slot0.GetFristSelectableShipId = function(slot0)
	for slot4, slot5 in ipairs(slot0.showShips) do
		if slot0.characterAgency:GetShipById(slot5):GetState() == IslandShip.STATE_NORMAL and not slot0:CheckHasSelected(slot5) then
			return slot5
		end
	end

	return nilGetShipsAttrProgress
end

slot0.UpdateTimer = function(slot0, slot1)
	setText(slot0.energyTimeTextTf, slot0.timeMgr:DescCDTime(slot1 - slot0.timeMgr:GetServerTime()))
end

slot0.StopTimer = function(slot0)
	if slot0.energyTimer ~= nil then
		slot0.energyTimer:Stop()

		slot0.energyTimer = nil
	end
end

slot0.FlushInfo = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6, slot8
	slot0_1.selectedTextCom.text = #slot0_1.selectedIds .. "/" .. slot0_1.selectNum

	slot0_1:FlushBenefits()
	setActive(slot0_1.sureBtn, slot0_1.showId)
	setActive(slot0_1.infoPanel, slot0_1.showId)
	setActive(slot0_1.infoEmptyTF, not slot0_1.showId)
	slot0_1:FlushAddPercent()
	slot0_1:FlushEnergyPercent()

	if not slot0_1.showId then
		return
	end

	setActive(slot0_1.giftBtn, slot0_1.showId ~= IslandCharacterAgency.NPC_CONFIG_ID)

	slot1 = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0_1.showId)

	setText(slot0_1.nameTF, slot1:GetName())
	setText(slot0_1.levelTF, string.format("-Lv.%d", slot1:GetLevel()))
	slot0_1:UpdateAttrs(slot1)
	GetImageSpriteFromAtlasAsync("ShipYardIcon/" .. IslandShip.StaticGetPrefab(slot1.id), "", slot0_1.shipIconTF)

	slot3 = slot1:GetCurrentEnergy()
	slot4 = slot1:GetMaxEnergy()

	setText(slot0_1.energyTF:Find("text"), slot3 .. "/" .. slot4)
	setSlider(slot0_1.energyTF:Find("energy_bar"), 0, 1, slot3 / slot4)

	if slot3 ~= slot4 then
		local slot5_1
		setActive(slot0_1.recoveryTimeTips, true)
		setActive(slot0_1.energyTimeTextTf, true)

		slot5_1 = slot1:GetEnergyMaxTime()

		slot0_1:StopTimer()
		slot0_1:UpdateTimer(slot5_1)

		slot0_1.energyTimer = Timer.New(function ()
			slot0_1:UpdateTimer(slot5_1)
		end, 1, -1)

		slot0_1.energyTimer:Start()
	else
		slot0_1:StopTimer()
		setActive(slot0_1.recoveryTimeTips, false)
		setActive(slot0_1.energyTimeTextTf, false)
	end

	slot5 = slot1:GetSkill()
	slot6 = slot5:IsUnlock()

	setActive(slot0_1.skill, slot6)
	setActive(slot0_1.skillEmp, not slot6)
	setText(slot0_1.skillEmpDes, i18n("island_need_star", slot1:GetSkillUnlockLevel()))

	slot8 = slot6 and IslandSelectShipCard.GetSkillEffective(slot1, slot0_1.showType, slot0_1.showType == IslandSelectShipCard.SHOW_TYPE.PLACE and slot0_1.placeId or slot0_1.restId)

	setActive(slot0_1.skillInuse, slot8)
	setActive(slot0_1.skillUnuse, not slot8)

	slot0_1.skillName.text = string.format("%s - %s", slot5:GetName(), "[Lv." .. slot5:GetLevel() .. "]")
	slot0_1.skillDes.text = slot5:GetEffectDesc()

	slot0_1:FlushAddPercent()
	slot0_1:FlushEnergyPercent()
	slot0_1:FlushEnergyCostAnim(slot1)
end

slot0.FlushEnergyCostAnim = function(slot0_1, slot1_1)
	local slot2, slot4, slot3_1
	slot0_1:StopCostTimer()

	slot2 = slot0_1.energyCost ~= 0 and slot0_1.showType == IslandSelectShipCard.SHOW_TYPE.PLACE

	setActive(slot0_1.energyCostSilderTF, slot2)

	if not slot2 then
		return
	end

	if slot1_1.id == IslandCharacterAgency.NPC_CONFIG_ID then
		slot3_1 = slot1_1:GetCurrentEnergy()
		slot4 = slot1_1:GetMaxEnergy()

		setActive(slot0_1.energyCostSilderTF, false)
		setSlider(slot0_1.energyTF:Find("energy_bar"), 0, 1, slot3_1 / slot4)
		setText(slot0_1.energyTF:Find("text"), string.format("%d-<color=#fadfb6>%d</color>/%d", slot3_1, 0, slot4))

		return
	end

	slot3_1 = math.max(math.floor(slot0_1.energyCost * (1 - IslandProductCostHelper.GetReducePercentInPlace(slot1_1.id, slot0_1.placeId))), 1)
	slot0_1.energyCostTimer = Timer.New(function ()
		local slot0, slot1
		slot0 = slot1_1:GetCurrentEnergy()
		slot1 = slot1_1:GetMaxEnergy()

		setSlider(slot0_1.energyTF:Find("energy_bar"), 0, 1, (slot0 - slot3_1) / slot1)
		setSlider(slot0_1.energyCostSilderTF, 0, 1, slot0 / slot1)
		setText(slot0_1.energyTF:Find("text"), string.format("%d-<color=#fadfb6>%d</color>/%d", slot0, slot3_1, slot1))
	end, 1, -1)

	slot0_1.energyCostTimer:Start()
	slot0_1.energyCostTimer.func()
end

slot0.FlushEnergyPercent = function(slot0)
	if not slot0.showId or not slot0.autoCollectionSelectShip then
		setActive(slot0.energyStutasTF, false)

		return
	end

	setActive(slot0.energyStutasTF, true)
	setText(slot0.energyStutasTFNum, i18n("island_chara_gather_skill_effect") .. string.format("<color=#39bfff> -%d%%</color>", IslandAutoCollectHelper.GetAttributeReducePercent(slot0.showId)))
end

slot0.FlushAddPercent = function(slot0)
	if not slot0.showId or not slot0.needWorkSpeed then
		setActive(slot0.addStutasTF, false)
		setActive(slot0.addStutasInfoPanel, false)

		return
	end

	slot1, slot2, slot3, slot4 = IslandProductTimeHelper.GetAllAddPercent(slot0.showId, slot0.placeId, slot0.attrType)

	setActive(slot0.addStutasTF, true)
	setText(slot0.addStutasNum, i18n("island_production_speed_tip1", slot1 + slot2 + slot3 + slot4))

	slot0.buffInfos = {}
	slot6 = IslandProductTimeHelper.GetAttributeAddPercent(slot0.showId, slot0.attrType)

	if slot1 > 0 then
		table.insert(slot0.buffInfos, {
			name = i18n("island_production_speed_addition1", IslandShipAttr.ToChinese(IslandShipAttr.GetAtrrName(slot0.attrType))),
			effect = "+" .. slot1 .. "%"
		})
	end

	if slot2 > 0 then
		table.insert(slot0.buffInfos, {
			name = i18n("island_production_speed_addition2"),
			effect = "+" .. slot2 .. "%"
		})
	end

	if slot3 > 0 then
		table.insert(slot0.buffInfos, {
			name = getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot0.showId):GetSkill():GetName(),
			effect = "+" .. slot3 .. "%"
		})
	end

	if slot4 > 0 then
		table.insert(slot0.buffInfos, {
			name = i18n("island_production_speed_addition3"),
			effect = "+" .. slot4 .. "%"
		})
	end

	slot0.buffInfoUIList:align(#slot0.buffInfos)
	setActive(slot0.buffInfoEmptyTF, #slot0.buffInfos == 0)
end

slot0.FlushBenefits = function(slot0)
	setActive(slot0.benefitsTF, slot0.showBenefits)

	if slot0.showBenefits then
		setFillAmount(slot0.mainAttrBar, slot0:GetShipsAttrProgress(IslandShipAttr.ATTRS[1]))
		slot0.subAttrUIList:align(#IslandShipAttr.ATTRS)
	end
end

slot0.GetShipsAttrProgress = function(slot0, slot1)
	local slot2, slot4
	slot2 = pg.island_chara_att.all[#pg.island_chara_att.all]
	slot3 = slot2 * slot0.selectNum
	slot4 = 0

	for slot8, slot9 in ipairs(slot0.selectedIds) do
		slot4 = slot4 + slot2 - slot0.characterAgency:GetShipById(slot9):GetAttrGrade(slot1) + 1
	end

	return slot4 / slot3
end

slot0.ToVShip = function(slot0_1, slot1)
	if not slot0_1.vship then
		slot0_1.vship = {
			getNation = function ()
				return slot0_1.vship.config.nationality
			end,
			getShipType = function ()
				return slot0_1.vship.config.type
			end,
			getTeamType = function ()
				return ShipType.GetTeamFromShipType(slot0_1.vship.config.type)
			end,
			getRarity = function ()
				return slot0_1.vship.config.rarity
			end
		}
	end

	slot0_1.vship.config = slot1

	return slot0_1.vship
end

slot1_0 = function(slot0, slot1)
	if not slot1 or slot1 == "" then
		return true
	end

	return string.find(string.lower(IslandShip.StaticGetName(slot0)), string.lower(string.gsub(slot1, "%.", "%%.")))
end

slot2_0 = function(slot0, slot1, slot2)
	local slot5
	slot5 = slot0:ToVShip(ShipGroup.getDefaultShipConfig(slot1))
	slot6 = slot0.characterAgency:GetShipById(slot1)

	if ShipIndexConst.filterByCamp(slot5, slot2.campIndex) and ShipIndexConst.filterByRarity(slot5, slot2.rarityIndex) and IslandShipIndexLayer.filterByExtra(slot6, slot2.extraIndex) then
		return true
	end

	return false
end

slot0.GetShips = function(slot0_1)
	local slot1, slot2, slot4, slot8
	slot1 = {}
	slot2 = {}

	for slot7, slot8_1 in ipairs(slot0_1.characterAgency:GetShipsContainNpc()) do
		if slot1_0(slot8_1.id, slot0_1.searchKey) and slot2_0(slot0_1, slot8_1.id, slot0_1.sortData) then
			if slot0_1.needWorkSpeed then
				table.insert(slot2, setmetatable({
					GetWorkSpeed = function ()
						local slot0, slot1, slot2, slot3
						slot0, slot1, slot2, slot3 = IslandProductTimeHelper.GetAllAddPercent(slot8_1.id, slot0_1.placeId, slot0_1.attrType)

						return slot0 + slot1 + slot2 + slot3
					end
				}, {
					__index = slot8_1
				}))
			elseif slot0_1.autoCollectionSelectShip then
				if slot8_1.id ~= 1 then
					table.insert(slot2, slot8_1)
				end
			else
				table.insert(slot2, slot8_1)
			end
		end
	end

	slot4 = IslandShipIndexLayer.getSortFuncAndName(slot0_1.sortData.sortIndex, slot0_1.selectAsc)
	slot8 = slot4

	table.sort(slot2, CompareFuncs(slot8))

	for slot8, slot9 in ipairs(slot2) do
		table.insert(slot1, slot9.id)
	end

	return slot1
end

slot0.StopCostTimer = function(slot0)
	if slot0.energyCostTimer ~= nil then
		slot0.energyCostTimer:Stop()

		slot0.energyCostTimer = nil
	end
end

slot0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0.shipRectCom)
	slot0:StopTimer()
	slot0:StopCostTimer()
	slot0:OnHide()
end

slot0.OnHide = function(slot0)
	if isActive(slot0.addStutasInfoPanel) then
		setActive(slot0.addStutasInfoPanel, false)
	end

	slot0:UnBlurPanel()
end

slot0.OnDisable = function(slot0)
	slot0:OnHide()
end

return slot0
