local slot0_0, slot1_0
slot0_0 = class("BossRushFleetSelectView", import("view.base.BaseUI"))
slot0_0.fleetNames = {
	vanguard = 1,
	submarine = 3,
	main = 2
}

slot0_0.GetTextColor = function(slot0)
	return Color.white, Color.New(1, 1, 1, 0.5)
end

slot0_0.getUIName = function(slot0)
	return "BossRushFleetSelectUI"
end

slot0_0.init = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:InitUI()

	slot0.autoPanel = ChapterAutoPanelTypeRush.New(slot0._tf, slot0.event, slot0.contextData)
end

slot0_0.InitUI = function(slot0)
	slot1 = slot0._tf:Find("Panel")
	slot0.infoPanel = slot1:Find("Info")
	slot0.tfFleets = {
		[FleetType.Normal] = slot0._tf:Find("Panel/Fleet/Normal"),
		[FleetType.Submarine] = slot0._tf:Find("Panel/Fleet/Submarine")
	}
	slot0.btnRecommend = slot1:Find("Fleet/BtnRecommend")
	slot0.btnClear = slot1:Find("Fleet/BtnClear")
	slot0.rtCostLimit = slot1:Find("Fleet/CostLimit")
	slot0.commanderList = slot1:Find("Fleet/Commander")
	slot0.modeToggles = {
		slot1:Find("Info/Modes/Single"),
		slot1:Find("Info/Modes/Multiple")
	}
	slot0.extraAwardTF = slot0._tf:Find("Panel/Reward/Normal/Mode")
	slot2 = slot0._tf
	slot0.sonarRangeContainer = slot2:Find("Panel/Fleet/SonarRange")
	slot0.sonarRangeTexts = {
		slot0._tf:Find("Panel/Fleet/SonarRange/Values"):GetChild(0),
		slot0._tf:Find("Panel/Fleet/SonarRange/Values"):GetChild(1)
	}

	setText(slot0.sonarRangeTexts[2], "")

	slot0.btnBack = slot1:Find("Info/Title/BtnClose")
	slot0.btnGo = slot1:Find("Info/Start")
	slot0.btnAuto = slot1:Find("Info/Auto")

	setText(slot0._tf:Find("Panel/Fleet/SonarRange/Text"), i18n("fleet_antisub_range") .. ":")
	setText(slot0._tf:Find("Panel/Fleet/CostLimit/Title"), i18n("formationScene_use_oil_limit_tip_worldboss"))
	setText(slot0._tf:Find("Panel/Reward/Normal/Base/Text"), i18n("series_enemy_reward_tip1"))
	setText(slot0._tf:Find("Panel/Reward/Normal/Mode/Text"), i18n("series_enemy_reward_tip2"))
	setText(slot0._tf:Find("Panel/Reward/EX/Title"), i18n("series_enemy_reward_tip4"))
	setText(slot0._tf:Find("Panel/Reward/Tip"), i18n("limit_team_character_tips"))
	setText(slot0._tf:Find("Panel/Info/Modes/Single/On/Text"), i18n("series_enemy_mode_1"))
	setText(slot0._tf:Find("Panel/Info/Modes/Single/Off/Text"), i18n("series_enemy_mode_1"))
	setText(slot0._tf:Find("Panel/Info/Modes/Multiple/On/Text"), i18n("series_enemy_mode_2"))
	setText(slot0._tf:Find("Panel/Info/Modes/Multiple/Off/Text"), i18n("series_enemy_mode_2"))
	setText(slot0._tf:Find("Panel/Fleet/Normal/main/Item/Ship/EnergyWarn/Text"), i18n("series_enemy_mood"))
	setText(slot0._tf:Find("Panel/Fleet/Normal/vanguard/Item/Ship/EnergyWarn/Text"), i18n("series_enemy_mood"))
	setText(slot0._tf:Find("Panel/Fleet/Submarine/main/Item/Ship/EnergyWarn/Text"), i18n("series_enemy_mood"))
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot3, slot7, slot8, slot9, slot10, slot12, slot1_1, slot4_1, slot5_1, slot6_1
	slot1_1 = slot0_1.contextData.seriesData

	onButton(slot0_1, slot0_1.btnGo, function ()
		local slot2, slot3
		for slot3 = 1, #slot0_1.contextData.fleets - 1 do
			if slot0_1.contextData.fleets[slot3]:isLegalToFight() ~= true then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_team_notenough"))

				return
			end
		end

		if _.any(slot0_1.contextData.fleets, function (slot0)
			slot1, slot2 = slot0:HaveShipsInEvent()

			if slot1 then
				pg.TipsMgr.GetInstance():ShowTips(slot2)

				return true
			end
		end) then
			return
		end

		slot2 = true

		if slot1_1:GetType() == BossRushSeriesData.TYPE.SP then
			slot3 = getProxy(ActivityProxy):getActivityById(slot1_1.actId)

			if not (slot1_1:GetMaxBonusCount() - (slot3:GetUsedBonus()[table.getIndex(slot3:GetActiveSeriesIds(), function (slot0)
				return slot0 == slot1_1.id
			end)] or 0) > 0) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("series_enemy_SP_error"))

				return
			end
		end

		slot0_1:emit(BossRushFleetSelectMediator.ON_PRECOMBAT)
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.sonarRangeContainer, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.fleet_antisub_range_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:onCancelHard()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("BG"), function ()
		slot0_1:onCancelHard()
	end, SFX_CANCEL)

	slot2 = slot1_1:IsSingleFight()

	setActive(slot0_1.modeToggles[1].parent, slot2)

	if slot2 then
		table.Foreach(slot0_1.modeToggles, function (slot0, slot1)
			triggerToggle(slot1, slot0 == slot0_1.contextData.mode)
		end)
		table.Foreach(slot0_1.modeToggles, function (slot0_2, slot1)
			onToggle(slot0_1, slot1, function (slot0)
				if not slot0 then
					return
				end

				slot0_1:emit(BossRushFleetSelectMediator.ON_SWITCH_MODE, slot0_2)
				slot0_1:updateToggles()
				triggerToggle(slot0_1.fleetIndexToggles[slot0_1.contextData.fleetIndex], true)
			end, SFX_PANEL)
		end)
	end

	slot3 = slot0_1._tf:Find("Panel/Fleet/Indexes")
	slot4_1 = slot3.childCount

	UIItemList.StaticAlign(slot3, slot3:GetChild(0), slot4_1, function (slot0, slot1_2, slot2_2)
		slot1_2 = slot1_2 + 1

		if slot0 == UIItemList.EventUpdate then
			if slot1_2 < slot4_1 then
				setText(slot2_2:Find("Text"), i18n("series_enemy_fleet_prefix", GetRomanDigit(slot1_2)))
			else
				setText(slot2_2:Find("Text"), i18n("formationScene_use_oil_limit_submarine"))
			end

			onToggle(slot0_1, slot2_2, function (slot0)
				local slot1, slot2, slot3, slot4, slot5
				setActive(slot2_2:Find("Selected"), slot0)

				slot1, slot2 = slot0_1:GetTextColor()
				slot4 = slot2_2
				slot5 = slot4

				setTextColor(slot4.Find(slot5, "Text"), slot0 and slot1 or slot2)

				if slot0 then
					slot3 = slot0_1.contextData.fleets
					slot4 = slot0_1.contextData
					slot5 = slot3[slot1_2] and slot1_2
					slot4.fleetIndex = slot5 or #slot3

					slot0_1:updateEliteFleets()
				end
			end, SFX_PANEL)
		end
	end)
	setText(slot0_1._tf:Find("Panel/Info/Title/Text"), slot1_1:GetName())
	setText(slot0_1._tf:Find("Panel/Info/Title/Text/EN"), slot1_1:GetSeriesCode())
	setText(slot0_1._tf:Find("Panel/Info/Description/Text"), slot1_1:GetDescription())

	slot5_1 = slot1_1:GetExpeditionIds()
	slot6_1 = slot1_1:GetBossIcons()
	slot7 = slot0_1._tf:Find("Panel/Info/Boss")

	UIItemList.StaticAlign(slot7, slot7:GetChild(0), #slot5_1, function (slot0, slot1, slot2)
		local slot6, slot7, slot9, slot11
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot6 = pg.expedition_data_template[slot5_1[slot1 + 1]].level
		slot7 = slot2:Find("shiptpl")
		slot9 = findTF(slot7, "icon_bg/frame")

		SetCompomentEnabled(findTF(slot7, "icon_bg"), "Image", false)
		SetCompomentEnabled(slot9, "Image", false)
		setActive(slot2:Find("shiptpl/icon_bg/lv"), false)
		GetImageSpriteFromAtlasAsync("SquareIcon/" .. slot6_1[slot1 + 1][1], "", slot2:Find("shiptpl/icon_bg/icon"))

		slot11 = findTF(slot7, "ship_type")

		if slot11 then
			setActive(slot11, true)
			setImageSprite(slot11, GetSpriteFromAtlas("shiptype", shipType2print(slot6_1[slot1 + 1][2])))
		end
	end)

	slot8 = function(slot0)
		if type(slot0) ~= "table" then
			return {}
		end

		return slot0
	end

	slot9 = slot1_1:GetType() == BossRushSeriesData.TYPE.EXTRA

	setActive(slot0_1._tf:Find("Panel/Reward/Normal"), not slot9)
	setActive(slot0_1._tf:Find("Panel/Reward/EX"), slot9)

	if not slot9 then
		local slot11_1, slot13_1
		slot10 = slot0_1._tf
		slot10 = slot10:Find("Panel/Reward/Normal/Base/Items")
		slot11_1 = slot8(slot1_1:GetPassAwards())

		UIItemList.StaticAlign(slot10, slot10:GetChild(0), #slot11_1, function (slot0, slot1, slot2)
			local slot4_2
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot4_2 = Drop.Create(slot11_1[slot1 + 1])

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:ShowDropDetail(slot4_2)
			end, SFX_PANEL)
		end)

		slot12 = slot0_1.extraAwardTF
		slot12 = slot12:Find("Items")
		slot13_1 = slot8(slot1_1:GetAdditionalAwards())

		UIItemList.StaticAlign(slot12, slot12:GetChild(0), #slot13_1, function (slot0, slot1, slot2)
			local slot4_2
			if slot0 ~= UIItemList.EventUpdate then
				return
			end

			slot4_2 = Drop.Create(slot13_1[slot1 + 1])

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:ShowDropDetail(slot4_2)
			end, SFX_PANEL)
		end)
	else
		setText(slot0_1._tf:Find("Panel/Reward/EX/Title/Text"), math.floor(getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_EXTRA_BOSSRUSH_RANK):GetScore()))
	end

	slot0_1:updateToggles()
	triggerToggle(slot0_1.fleetIndexToggles[slot0_1.contextData.fleetIndex], true)
	slot0_1:UpdateAutoBtn()
end

slot1_0 = {
	[99.0] = true
}

slot0_0.ShowDropDetail = function(slot0, slot1)
	local slot2, slot4
	slot2 = Item.getConfigData(slot1.id)

	if slot2 and slot1_0[slot2.type] then
		slot4 = {}

		for slot8, slot9 in ipairs(slot2.display_icon) do
			slot4[#slot4 + 1] = {
				hideName = true,
				type = slot9[1],
				id = slot9[2]
			}
		end

		slot0:emit(slot0_0.ON_DROP_LIST, {
			item2Row = true,
			itemList = slot4,
			content = slot2.display
		})
	else
		slot0:emit(slot0_0.ON_DROP, slot1)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.autoPanel then
		slot0.autoPanel:Destroy()

		slot0.autoPanel = nil
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.onCancelHard = function(slot0)
	slot0:emit(BossRushFleetSelectMediator.ON_UPDATE_CUSTOM_FLEET)
	slot0:closeView()
end

slot0_0.onBackPressed = function(slot0)
	slot0:onCancelHard()
	slot0_0.super.onBackPressed(slot0)
end

slot0_0.setHardShipVOs = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.initAddButton = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot10, slot5_1, slot6_1, slot7_1, slot8_1
	slot5_1 = slot0_1.contextData.fleets[slot3_1]:getShipIds()
	slot6_1 = {}
	slot7_1 = {}

	for slot11, slot12 in ipairs(slot5_1) do
		slot6_1[slot0_1.shipVOs[slot12]] = true

		if slot2_1 == slot0_1.shipVOs[slot12]:getTeamType() then
			table.insert(slot7_1, slot12)
		end
	end

	slot8_1 = _.map(slot5_1, function (slot0)
		return slot0_1.shipVOs[slot0]
	end)

	table.sort(slot8_1, function (slot0, slot1)
		return slot0_0.fleetNames[slot0:getTeamType()] < slot0_0.fleetNames[slot1:getTeamType()] or slot0_0.fleetNames[slot0:getTeamType()] == slot0_0.fleetNames[slot1:getTeamType()] and table.indexof(slot5_1, slot0.id) < table.indexof(slot5_1, slot1.id)
	end)

	slot10 = slot1:GetComponent("HorizontalLayoutGroup")
	slot1:GetComponent("ContentSizeFitter").enabled = true
	slot10.enabled = true
	slot0_1.isDraging = false

	UIItemList.StaticAlign(slot1, slot1:GetChild(0), 3, function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot3_2
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot1 = slot1 + 1

		if slot7_1[slot1] then
			slot3_2 = slot0_1.shipVOs[slot7_1[slot1]]

			if not slot3_2 then
				slot3_2 = nil
			end
		end

		setActive(slot2:Find("Ship"), slot3_2)
		setActive(slot2:Find("Empty"), not slot3_2)

		slot4 = slot3_2 and slot2:Find("Ship")
		slot4 = slot4 or slot2:Find("Empty")

		if slot3_2 then
			updateShip(slot4, slot3_2)
			setActive(slot4:Find("EnergyWarn"), slot0_1.contextData.mode == BossRushSeriesData.MODE.SINGLE and slot3_2:getEnergy() <= pg.gameset.series_enemy_mood_limit.key_value)
			setActive(slot4:Find("event_block"), slot3_2:getFlag("inEvent"))
		end

		setActive(slot4:Find("ship_type"), false)

		slot5 = GetOrAddComponent(slot4, typeof(UILongPressTrigger))

		slot5.onLongPressed:RemoveAllListeners()

		if slot3_2 then
			slot6 = slot5.onLongPressed

			slot6:AddListener(function ()
				slot0_1:emit(BossRushFleetSelectMediator.ON_FLEET_SHIPINFO, {
					shipId = slot3_2.id,
					shipVOs = slot8_1
				})
			end)
		end

		slot6 = GetOrAddComponent(slot4, "EventTriggerListener")

		slot6:RemovePointClickFunc()
		slot6:AddPointClickFunc(function (slot0, slot1)
			if slot0_1.isDraging then
				return
			end

			slot0_1:emit(BossRushFleetSelectMediator.ON_OPEN_DECK, {
				fleet = slot6_1,
				chapter = slot0_1.chapter,
				shipVO = slot3_2,
				fleetIndex = slot3_1,
				teamType = slot2_1
			})
		end)
		slot6:RemoveBeginDragFunc()
		slot6:RemoveDragFunc()
		slot6:RemoveDragEndFunc()
	end)
end

slot0_0.updateToggles = function(slot0_1)
	local slot2, slot1_1, slot3_1
	slot1_1 = #slot0_1.contextData.fleets
	slot2 = slot0_1._tf:Find("Panel/Fleet/Indexes")
	slot3_1 = slot2.childCount
	slot0_1.fleetIndexToggles = {}

	eachChild(slot2, function (slot0, slot1)
		slot1 = slot1 + 1

		setActive(slot0, slot1 == slot3_1 or slot1 < slot1_1)

		if slot1 == slot3_1 then
			slot0_1.fleetIndexToggles[slot1_1] = slot0
		elseif slot1 < slot1_1 then
			slot0_1.fleetIndexToggles[slot1] = slot0
		end
	end)
	slot0_1:UpdateAutoBtn()
end

slot0_0.updateEliteFleets = function(slot0_1)
	local slot1, slot3, slot4, slot5, slot6, slot7, slot10, slot12, slot14, slot2_1, slot8_1, slot9_1, slot13_1
	slot1 = slot0_1.contextData.seriesData
	slot2_1 = slot0_1.contextData.fleetIndex
	slot3 = slot0_1.contextData.fleets[slot2_1]
	slot4 = slot2_1 == #slot0_1.contextData.fleets

	setActive(slot0_1._tf:Find("Panel/Fleet/Normal"), not slot4)
	setActive(slot0_1._tf:Find("Panel/Fleet/Submarine"), slot4)

	slot5 = slot0_1.btnClear
	slot6 = slot0_1.btnRecommend
	slot7 = slot0_1.commanderList

	if not slot4 then
		slot8_1 = slot0_1.tfFleets[FleetType.Normal]

		setText(slot8_1:Find("bg/name"), Fleet.DEFAULT_NAME[slot2_1])
		slot0_1:initAddButton(slot8_1:Find(TeamType.Main), TeamType.Main, slot2_1)
		slot0_1:initAddButton(slot8_1:Find(TeamType.Vanguard), TeamType.Vanguard, slot2_1)
	else
		slot8_1 = slot0_1.tfFleets[FleetType.Submarine]

		setText(slot8_1:Find("bg/name"), Fleet.DEFAULT_NAME[Fleet.SUBMARINE_FLEET_ID])
		slot0_1:initAddButton(slot8_1:Find(TeamType.Main), TeamType.Submarine, #slot0_1.contextData.fleets)
	end

	slot0_1:initCommander(slot3, slot7)
	setText(slot0_1.sonarRangeTexts[1], math.floor(slot3:GetFleetSonarRange()))

	slot8_1 = #slot3:GetRawShipIds()
	slot9_1 = slot8_1 == (slot4 and 3 or 6)

	onButton(slot0_1, slot5, function ()
		local slot0
		if slot8_1 == 0 then
			return
		end

		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			content = i18n("battle_preCombatLayer_clear_confirm"),
			onYes = function ()
				slot0_1:emit(BossRushFleetSelectMediator.ON_ELITE_CLEAR, {
					index = slot2_1
				})
			end
		})
	end)
	onButton(slot0_1, slot6, function ()
		if slot9_1 then
			return
		end

		seriesAsync({
			function (slot0)
				local slot1
				if slot8_1 == 0 then
					return slot0()
				end

				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("battle_preCombatLayer_auto_confirm"),
					onYes = slot0
				})
			end,
			function (slot0)
				slot0_1:emit(BossRushFleetSelectMediator.ON_ELITE_RECOMMEND, {
					index = slot2_1
				})
			end
		})
	end)

	slot10 = slot1:GetOilLimit()

	setActive(slot0_1.rtCostLimit, _.any(slot10, function (slot0)
		return slot0 > 0
	end))

	if #slot10 > 0 then
		setText(slot0_1.rtCostLimit:Find("Text"), string.format("%s(%d)", i18n(slot4 and "formationScene_use_oil_limit_submarine" or "formationScene_use_oil_limit_surface"), slot4 and slot10[2] or slot10[1]))
	end

	slot12 = (function (slot0)
		if type(slot0) ~= "table" then
			return {}
		end

		return slot0
	end)(slot1:GetAdditionalAwards())

	setActive(slot0_1.extraAwardTF, slot0_1.contextData.mode == BossRushSeriesData.MODE.MULTIPLE and #slot12 > 0)

	slot13_1 = slot1:GetExpeditionIds()
	slot14 = slot0_1._tf:Find("Panel/Info/Boss")

	UIItemList.StaticAlign(slot14, slot14:GetChild(0), #slot13_1, function (slot0, slot1, slot2)
		local slot3
		if slot0 ~= UIItemList.EventUpdate then
			return
		end

		slot3 = slot1 + 1 == slot2_1 or slot2_1 > #slot13_1 or slot0_1.contextData.mode == BossRushSeriesData.MODE.SINGLE

		setActive(slot2:Find("Select"), slot3)
		setActive(slot2:Find("Image"), slot3)
	end)
end

slot0_0.initCommander = function(slot0_1, slot1_1, slot2)
	local slot3, slot8, slot9, slot10, slot11, slot12
	slot3 = slot1_1:GetRawCommanderIds()

	for slot7 = 1, 2 do
		slot8 = slot3[slot7]
		slot9 = nil

		if slot8 then
			slot9 = getProxy(CommanderProxy):getCommanderById(slot8)
		end

		slot10 = slot2:Find(slot7)
		slot11 = slot10:Find("add")
		slot12 = slot10:Find("info")

		setActive(slot11, not slot9)
		setActive(slot12, slot9)

		if slot9 then
			setImageSprite(slot12:Find("frame"), GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot9:getRarity())))
			GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot9:getPainting(), "", slot12:Find("mask/icon"))
		end

		onButton(slot0_1, slot11, function ()
			slot0_1:emit(BossRushFleetSelectMediator.OPEN_COMMANDER_PANEL, slot1_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot12, function ()
			slot0_1:emit(BossRushFleetSelectMediator.OPEN_COMMANDER_PANEL, slot1_1)
		end, SFX_PANEL)
	end
end

slot0_0.UpdateAutoBtn = function(slot0_1)
	local slot1, slot2, slot3_1, slot4_1, slot6_1, slot8_1, slot7_1
	if not slot0_1.btnAuto then
		return
	end

	slot1 = slot0_1.contextData.seriesData.id
	slot2 = pg.activity_series_enemy_auto[slot1]
	slot3_1 = ChapterAutoProxy.IsSystemOpen()

	setActive(slot0_1.btnAuto, slot2)
	slot0_1:FixAutoInfoLayout(slot2)

	if not slot2 then
		return
	end

	slot4_1 = getProxy(ChapterAutoProxy):GetRecord(ChapterAutoProxy.TYPE.RUSH, slot1)
	slot6_1 = getProxy(ActivityProxy):getActivityById(slot0_1.contextData.seriesData.actId):IsPassWithMulti(slot1)
	slot8_1 = BossRushSeriesData.MODE.MULTIPLE
	slot7_1 = slot0_1.contextData.mode == slot8_1
	slot8_1 = slot3_1 and slot4_1 > 0 and (not slot7_1 or slot6_1)

	setGray(slot0_1.btnAuto, not slot8_1, true)
	onButton(slot0_1, slot0_1.btnAuto, function ()
		local slot0
		if slot8_1 then
			slot0 = getProxy(ChapterAutoProxy):GetCommissionDoingType()

			if not slot0 then
				slot0_1:ShowChapterAutoPanel()
			else
				slot0_1:CheckChapterAutoOccupied(slot0)
			end
		elseif not slot3_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_battle_unlock_tip"))
		elseif slot4_1 <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_chapter_unlock_tip_series"))
		elseif slot7_1 and not slot6_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("auto_chapter_unlock_tip_series_multi"))
		end
	end, SFX_PANEL)
end

slot0_0.GetAutoInfoLayout = function(slot0)
	return nil
end

slot0_0.FixAutoInfoLayout = function(slot0, slot1)
	local slot2, slot8
	slot2 = slot0:GetAutoInfoLayout()

	if not slot2 then
		return
	end

	for slot6, slot7 in pairs(slot2) do
		slot8 = slot0.infoPanel:Find(slot6)

		if slot8 then
			setAnchoredPosition(slot8, slot1 and slot7[2] or slot7[1])
		end
	end
end

slot0_0.ShowChapterAutoPanel = function(slot0)
	slot0.autoPanel:ExecuteAction("Enter", slot0.contextData.seriesData.id)
end

slot0_0.RefreshChapterAutoPanel = function(slot0)
	if slot0.autoPanel:isShowing() then
		slot0.autoPanel:ExecuteAction("RefreshView")
	end
end

slot0_0.HideChapterAutoPanel = function(slot0)
	slot0.autoPanel:ExecuteAction("Hide")
end

slot0_0.CheckChapterAutoOccupied = function(slot0, slot1)
	slot2 = getProxy(ChapterAutoProxy)
	slot2 = slot2:GetCommissionList()[1]
	slot2 = slot2:GetOccupiedName()

	switch(slot1, {
		[ChapterAutoProxy.TYPE.WORLD] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.WORLD)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.SLG] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.LEVEL)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end,
		[ChapterAutoProxy.TYPE.BOSS] = function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("auto_battle_in_world"),
				onYes = function ()
					pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACT_BOSS_BATTLE)
				end,
				yesText = i18n("auto_drop_is_activation_go"),
				noText = i18n("auto_drop_is_activation_cancle")
			})
		end
	})
end

return slot0_0
