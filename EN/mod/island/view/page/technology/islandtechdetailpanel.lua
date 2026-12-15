local slot0_0
slot0_0 = class("IslandTechDetailPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "IslandTechDetailPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.selectedTF = slot0._tf:Find("selected")
	slot0.panel = slot0._tf:Find("panel")
	slot0.iconTF = slot0.panel:Find("icon_bg/icon")
	slot0.nameTF = slot0.panel:Find("title/Text")
	slot0.descPanel = slot0.panel:Find("desc")
	slot0.descTF = slot0.descPanel:Find("Text")
	slot0.unlockTF = slot0.panel:Find("unlock")

	setText(slot0.unlockTF:Find("title"), i18n("island_tech_unlock_need"))

	slot0.unlockUIList = UIItemList.New(slot0.unlockTF:Find("list"), slot0.unlockTF:Find("list/tpl"))
	slot0.normalTimeTextTF = slot0.panel:Find("status/normal/content/time/Text")
	slot0.timeTextTF = slot0.panel:Find("status/studying/time/Text")
	slot1 = slot0.panel:Find("status")

	setText(slot1:Find("lock/content/Text"), i18n("island_tech_unlock_dev"))
	setText(slot1:Find("unlock/Text"), i18n("island_tech_unlock_dev"))
	setText(slot1:Find("normal/content/Text"), i18n("island_tech_dev_start"))
	setText(slot1:Find("normal/cost/title"), i18n("island_tech_dev_cost"))
	setText(slot1:Find("studying/Text"), i18n("island_tech_dev_starting"))
	setText(slot1:Find("receive/Text"), i18n("island_tech_dev_success"))
	setText(slot1:Find("finished/normal/Text"), i18n("island_tech_dev_finish"))

	slot0.noramlFinsh = slot1:Find("finished/normal")
	slot0.mapFinsh = slot1:Find("finished/map")
	slot0.mapFinshIcon = slot0.mapFinsh:Find("mapicon")
	slot0.mapFinshName = slot0.mapFinsh:Find("maptitle/name")
	slot0.npcTF = slot0.mapFinsh:Find("npc")
	slot0.npcIcon = slot0.npcTF:Find("npcicon")
	slot2 = slot0.npcTF
	slot0.npcName = slot2:Find("npcName")
	slot0.statusTFs = {
		[IslandTechnology.STATUS.LOCK] = slot1:Find("lock"),
		[IslandTechnology.STATUS.UNLOCK] = slot1:Find("unlock"),
		[IslandTechnology.STATUS.NORMAL] = slot1:Find("normal"),
		[IslandTechnology.STATUS.STUDYING] = slot1:Find("studying"),
		[IslandTechnology.STATUS.RECEIVE] = slot1:Find("receive"),
		[IslandTechnology.STATUS.FINISHED] = slot1:Find("finished")
	}
	slot0.costTF = slot0.panel:Find("status/normal/cost")
	slot0.costUIList = UIItemList.New(slot0.costTF:Find("list"), slot0.costTF:Find("list/tpl"))

	setText(slot0._tf:Find("panel/unlock/title"), i18n("island_tech_detail_unlocktitle"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("close"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1 = slot0_1.unlockUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.unlockCondList[slot1 + 1]

			setText(slot2:Find("Text"), IslandTechnology.GetUnlockText(slot3))

			slot5 = slot0_1.showTechVO:MatchCondition(slot3) and "1E90FF" or "F5F5F5"

			setTextColor(slot2:Find("Text"), Color.NewHex(slot5))
			setImageColor(slot2:Find("dot"), Color.NewHex(slot5))
		end
	end)

	slot1 = slot0_1.costUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot0_1.costList[slot1 + 1]
			slot4 = slot0_1.inventoryAgency:GetOwnCount(slot3_2.id)

			updateCustomDrop(slot2, slot3_2)

			slot5 = slot2:Find("icon_bg/count_bg/count")

			if slot3_2.id == IslandItem.GOLD_ID then
				setText(slot5, slot4 < slot3_2.count and setColorStr(slot3_2.count, "#FF6767"))
			else
				setText(slot5, (slot4 < slot3_2.count and setColorStr(slot4, "#FF6767") or slot4) .. "/" .. slot3_2.count)
			end

			onButton(slot0_1, slot2, function ()
				slot0_1.contextData:ShowMsgBox({
					title = i18n("island_word_desc"),
					type = IslandMsgBox.TYPE_COMMON_DROP_DESCRIBE,
					dropData = slot3_2
				})
			end)
		end
	end)

	slot0_1.placeId = IslandTechnologyAgency.PLACE_ID
	slot0_1.baseEffectSpeed = pg.island_set.base_efficiency.key_value_int
end

slot0_0.Flush = function(slot0_1)
	local slot1, slot4, slot6, slot5_1
	slot0_1:StopTimer()

	slot1 = getProxy(IslandProxy):GetIsland()
	slot0_1.buildingAgency = slot1:GetBuildingAgency()
	slot0_1.techAgency = slot1:GetTechnologyAgency()
	slot0_1.inventoryAgency = slot1:GetInventoryAgency()
	slot0_1.showTechVO = slot0_1.techAgency:GetTechnology(slot0_1.configId)

	LoadImageSpriteAsync("island/IslandTechnology/" .. slot0_1.showTechVO:getConfig("tech_icon"), "", slot0_1.iconTF, true)
	setText(slot0_1.nameTF, slot0_1.showTechVO:getConfig("tech_name"))
	setText(slot0_1.descTF, slot0_1.showTechVO:getConfig("tech_desc"))
	setText(slot0_1.normalTimeTextTF, slot0_1.timeMgr:DescCDTime(math.floor(pg.island_formula[slot0_1.showTechVO:GetFormulaId()].workload / slot0_1.baseEffectSpeed)))

	slot0_1.unlockCondList = Clone(slot0_1.showTechVO:getConfig("sys_unlock"))
	slot4 = slot0_1.showTechVO:getConfig("island_level")

	if slot4 ~= 0 then
		table.insert(slot0_1.unlockCondList, 1, {
			0,
			slot4
		})
	end

	slot0_1.unlockUIList:align(#slot0_1.unlockCondList)

	slot5_1 = slot0_1.showTechVO:GetStatus()

	for slot9, slot10 in pairs(slot0_1.statusTFs) do
		setActive(slot10, slot9 == slot5_1)
	end

	slot6 = slot5_1 == IslandTechnology.STATUS.LOCK or slot5_1 == IslandTechnology.STATUS.UNLOCK

	setActive(slot0_1.unlockTF, slot6)
	setActive(slot0_1.descPanel, not slot6)

	slot0_1.costList = slot0_1.showTechVO:GetCostItems()

	slot0_1.costUIList:align(#slot0_1.costList)
	setText(slot0_1._tf:Find("panel/desc/name"), slot0_1.showTechVO:getConfig("complete_title"))
	switch(slot5_1, {
		[IslandTechnology.STATUS.LOCK] = function ()
			onButton(slot0_1, slot0_1.statusTFs[slot5_1], function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("island_tech_unlock_tip"))
			end, SFX_PANEL)
		end,
		[IslandTechnology.STATUS.UNLOCK] = function ()
			onButton(slot0_1, slot0_1.statusTFs[slot5_1], function ()
				slot0_1:emit(IslandMediator.ON_UNLOCK_TECH, slot0_1.showTechVO.id)
			end, SFX_PANEL)
		end,
		[IslandTechnology.STATUS.NORMAL] = function ()
			setGray(slot0_1.statusTFs[slot5_1], not slot0_1:CheckCost(), false)
			onButton(slot0_1, slot0_1.statusTFs[slot5_1], function ()
				if not slot0_1:CheckCost() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("island_production_cost_notenough"))

					return
				end

				if not slot0_1.techAgency:GetEmptySlotId() then
					pg.TipsMgr.GetInstance():ShowTips(i18n("island_tech_no_slot"))

					return
				end

				if slot0_1.showTechVO:IsAutoType() then
					existCall(slot0_1.contextData.onFinishImmd, slot0_1.showTechVO.id)
				else
					existCall(slot0_1.contextData.onSelecteShip, slot0_1.showTechVO:GetFormulaId())
				end
			end, SFX_PANEL)
		end,
		[IslandTechnology.STATUS.STUDYING] = function ()
			onButton(slot0_1, slot0_1.statusTFs[slot5_1]:Find("ticket"), function ()
				existCall(slot0_1.contextData.openTicketPage, slot0_1.showTechVO:GetSlotId())
			end, SFX_PANEL)
		end,
		[IslandTechnology.STATUS.RECEIVE] = function ()
			onButton(slot0_1, slot0_1.statusTFs[slot5_1], function ()
				slot0_1:emit(IslandMediator.GET_DELEGATION_AWARD, slot0_1.placeId, slot0_1.showTechVO:GetSlotId(), 2, function ()
					existCall(slot0_1.contextData.onGetAwardDone, slot0_1.showTechVO.id)
				end)
			end, SFX_PANEL)
		end,
		[IslandTechnology.STATUS.FINISHED] = function ()
			local slot0, slot1, slot2, slot3
			slot0 = slot0_1.showTechVO:getConfig("complete_map_id")

			if slot0 == 0 then
				setActive(slot0_1.noramlFinsh, true)
				setActive(slot0_1.mapFinsh, false)

				return
			end

			setActive(slot0_1.noramlFinsh, false)
			setActive(slot0_1.mapFinsh, true)

			slot1 = slot0

			LoadImageSpriteAsync("island/IslandMapIcon/" .. slot1, "", slot0_1.mapFinshIcon)
			setText(slot0_1.mapFinshName, pg.island_map[slot1].name)

			slot2 = slot0_1.showTechVO:getConfig("complete_character_id")

			if slot2 == "" or #slot2 == 0 then
				setActive(slot0_1.npcTF, false)

				return
			end

			setActive(slot0_1.npcTF, true)

			slot3 = pg.island_unit_character[slot2[1]]

			GetImageSpriteFromAtlasAsync("island/IslandShipIcon/" .. slot3.IslandShipIcon, "", slot0_1.npcIcon)
			setText(slot0_1.npcName, slot3.name)
		end
	}, function ()
	end)
	slot0_1:StartTimer()
	slot0_1:UpdateTime()
	setActive(slot0_1.selectedTF, slot0_1.selectedItemPos)

	if slot0_1.selectedItemPos then
		slot0_1:FlushSelectedItem()
	end
end

slot0_0.CheckCost = function(slot0_1)
	return underscore.all(slot0_1.costList or {}, function (slot0)
		return slot0.count <= slot0_1.inventoryAgency:GetOwnCount(slot0.id)
	end)
end

slot0_0.FlushSelectedItem = function(slot0)
	local slot1, slot3, slot2_1
	setAnchoredPosition(slot0.selectedTF, slot0.selectedItemPos)
	setActive(slot0.selectedTF:Find("selected"), true)

	slot0.selectedTF.name = slot0.configId
	slot1 = slot0.techAgency:GetTechnology(slot0.configId)

	IslandTechTreePanel.SetTechName(slot0.selectedTF:Find("name"), slot1:getConfig("tech_name"))

	slot2_1 = slot1:GetStatus()
	slot3 = slot2_1 == IslandTechnology.STATUS.FINISHED

	setTextColor(slot0.selectedTF:Find("name/Text"), Color.NewHex(slot3 and "1b3650" or "ffffff"))
	setTextColor(slot0.selectedTF:Find("name/ScrollText"), Color.NewHex(slot3 and "1b3650" or "ffffff"))
	LoadImageSpriteAsync("island/IslandTechnology/" .. slot1:getConfig("tech_icon"), "", slot0.selectedTF:Find("icon"), true)
	setActive(slot0.selectedTF:Find("icon"), slot2_1 ~= IslandTechnology.STATUS.STUDYING and slot2_1 ~= IslandTechnology.STATUS.RECEIVE)
	setImageColor(slot0.selectedTF:Find("icon"), Color.NewHex(slot3 and "455a81" or "ffffff"))
	eachChild(slot0.selectedTF:Find("back"), function (slot0)
		setActive(slot0, slot0.name == slot2_1)
	end)
	setActive(slot0.selectedTF:Find("back/normal"), not slot3 and slot2_1 ~= IslandTechnology.STATUS.STUDYING)
	eachChild(slot0.selectedTF:Find("front"), function (slot0)
		setActive(slot0, slot0.name == slot2_1)
	end)
end

slot0_0.Show = function(slot0, slot1, slot2)
	slot0_0.super.Show(slot0)

	slot0.configId = slot1
	slot0.timeMgr = pg.TimeMgr.GetInstance()
	slot0.selectedItemPos = slot2

	slot0:Flush()
	slot0:OverlayPanel(slot0._tf)
end

slot0_0.OnShipSelected = function(slot0, slot1)
	if getProxy(IslandProxy):GetIsland():GetCharacterAgency():GetShipById(slot1):GetCurrentEnergy() < math.max(math.floor(pg.island_formula[slot0.showTechVO:GetFormulaId()].stamina_cost * (1 - IslandProductCostHelper.GetReducePercentInPlace(slot1, slot0.placeId))), 1) then
		pg.TipsMgr.GetInstance():ShowTips(i18n("island_production_cost_notenough"))

		return
	end

	slot0:emit(IslandMediator.START_DELEGATION, slot0.placeId, slot0.techAgency:GetEmptySlotId(), slot1, slot0.showTechVO:GetFormulaId(), 1)
end

slot0_0.UpdateTime = function(slot0)
	local slot2, slot5
	slot1 = slot0.showTechVO:GetStatus()
	slot2 = slot0.buildingAgency:GetDelegationSlotDataByTechId(slot0.showTechVO.id)

	if slot2 then
		if slot2:GetSlotRewardData() then
			setText(slot0.timeTextTF, "00:00:00")
		else
			slot5 = slot2:GetSlotRoleData():GetFinishTime() - slot0.timeMgr:GetServerTime()

			setText(slot0.timeTextTF, slot5 > 0 and slot0.timeMgr:DescCDTime(slot5) or "00:00:00")
		end
	else
		setText(slot0.timeTextTF, "??:??:??")
	end
end

slot0_0.StartTimer = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:UpdateTime()
	end, 1, -1)

	slot0_1.timer:Start()
end

slot0_0.StopTimer = function(slot0)
	if slot0.timer ~= nil then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.OnHide = function(slot0)
	slot0:StopTimer()
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0:StopTimer()
	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

return slot0_0
