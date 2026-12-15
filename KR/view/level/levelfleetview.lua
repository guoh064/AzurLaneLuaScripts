local slot0_0, slot1_0, slot2_0, slot3_0
slot0_0 = class("LevelFleetView", import("..base.BaseSubView"))
slot1_0 = {
	vanguard = 1,
	submarine = 3,
	main = 2
}
slot0_0.TabIndex = {
	Adjustment = 4,
	Commander = 2,
	Formation = 1,
	Duty = 3
}
slot2_0 = {
	EDIT = 2,
	SELECT = 1
}
slot3_0 = {
	NORMAL = 1,
	ADDITION_SUPPORT = 2
}

slot0_0.getUIName = function(slot0)
	return "LevelFleetSelectView"
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"weaponframes",
		"energy",
		"shiptype",
		"ui/iconcolorful"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.downloadLevelFleetViewResList = function(slot0_1, slot1_1)
	SplitPackConst.DownloadByLuaArr(ResList.LevelFleetViewResConst.GetResource(slot0_1), function ()
		if slot0_1._state == slot0_0.STATES.DESTROY then
			return
		end

		slot1_1()
	end)
end

slot0_0.OnInit = function(slot0_1)
	slot0_1:InitUI()
	slot0_1:bind(LevelUIConst.CONTINUOUS_OPERATION, function (slot0, slot1)
		getProxy(ChapterProxy):InitContinuousTime(SYSTEM_SCENARIO, slot1.battleTimes)
		LoadContextCommand.RemoveLayerByMediator(LevelContinuousOperationWindowMediator)
		PlayerPrefs.SetInt("chapter_autofight_flag_" .. slot0_1.chapter.id, 1)
		triggerButton(slot0_1.btnGo)
	end)
	slot0_1:bind(LevelMediator2.ON_SPITEM_CHANGED, function (slot0, slot1)
		setActive(slot0_1.spCheckMark, not slot1)
		triggerButton(slot0_1.btnSp)
	end)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

slot0_0.Show = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = noEmptyStr(slot0.chapter:getConfig("special_operation_list"))
	slot2 = slot0.chapter:GetDailyBonusQuota()

	slot0:initSPOPView()

	if slot1 and #slot1 > 0 and not slot2 then
		setActive(slot0.btnSp, true)
	else
		setActive(slot0.btnSp, false)
	end

	setActive(slot0._tf, true)

	slot3 = {
		slot0.formationToggle,
		slot0.commanderToggle,
		slot0.dutyToggle,
		slot0.adjustmentToggle
	}

	if not isActive(slot3[slot0.contextData.tabIndex or slot0_0.TabIndex.Formation]) then
		slot4 = slot3[slot0_0.TabIndex.Formation]
	end

	for slot8, slot9 in ipairs(slot3) do
		if isActive(slot9) then
			triggerToggle(slot9, slot9 == slot4)
		end
	end

	slot0:BlurPanel(slot0._tf)
	slot0:TryPlaySupportGuide()
	slot0:CheckGuideElement()
end

slot0_0.CheckGuideElement = function(slot0_1)
	if not IsUnityEditor then
		return
	end

	_.each({
		"panel/Fixed/start_button",
		"panel/ShipList/support/1/main"
	}, function (slot0)
		assert(slot0_1._tf:Find(slot0), "Missing Guide Need GameObject Path: " .. slot0)
	end)
end

slot0_0.TryPlaySupportGuide = function(slot0)
	if slot0:getLimitNums(FleetType.Support) == 0 then
		return
	end

	if not pg.NewStoryMgr.GetInstance():IsPlayed("NG0041") then
		pg.SystemGuideMgr.GetInstance():PlayByGuideId("NG0041")
	end
end

slot0_0.Hide = function(slot0)
	setActive(slot0.dropDown, false)
	setActive(slot0.btnSp, false)
	setActive(slot0._tf, false)

	slot0.spItemID = nil

	slot0:UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.setOpenCommanderTag = function(slot0, slot1)
	slot0.openedCommanerSystem = slot1
end

slot0_0.SetDutyTabEnabled = function(slot0, slot1)
	slot0.dutyTabEnabled = slot1
end

slot0_0.onConfirm = function(slot0_1)
	local slot3, slot12, slot1_1, slot2_1, slot4_1, slot5_1, slot6_1
	slot1_1 = slot0_1.chapter
	slot2_1 = slot0_1:getSelectIds()
	slot3 = slot1_1:getNpcShipByType(2)

	if #slot3 > 0 then
		slot4_1 = {
			[TeamType.Vanguard] = #slot0_1:getFleetById(slot2_1[1]):getTeamByName(TeamType.Vanguard),
			[TeamType.Main] = #slot0_1:getFleetById(slot2_1[1]):getTeamByName(TeamType.Main)
		}
		slot5_1 = {
			[TeamType.Vanguard] = 0,
			[TeamType.Main] = 0
		}
		slot6_1 = nil

		for slot10, slot11 in ipairs(slot3) do
			slot6_1 = slot11
			slot12 = slot11:getTeamType()
			slot5_1[slot12] = slot5_1[slot12] + 1

			if slot4_1[slot12] + slot5_1[slot12] > 3 then
				break
			end
		end

		for slot10, slot11 in pairs(slot4_1) do
			if slot11 + slot5_1[slot10] > 3 then
				slot0_1:emit(LevelUIConst.HANDLE_SHOW_MSG_BOX, {
					modal = true,
					hideNo = true,
					content = i18n("chapter_tip_with_npc", slot6_1.name)
				})

				return
			end
		end
	end

	slot4_1 = "chapter_autofight_flag_" .. slot1_1.id
	slot5_1, slot6_1 = nil

	seriesAsync({
		function (slot0)
			local slot1, slot3
			slot1 = PlayerPrefs.GetInt("autoFight_firstUse_sp", 0) == 1

			if PlayerPrefs.GetInt(slot4_1, 1) ~= 1 or slot1 or not slot0_1:getSPItem() then
				return slot0()
			end

			PlayerPrefs.SetInt("autoFight_firstUse_sp", 1)
			PlayerPrefs.Save()

			slot3 = function()
				slot0_1:clearSPBuff()
			end

			slot0_1:emit(LevelUIConst.HANDLE_SHOW_MSG_BOX, {
				hideNo = true,
				content = i18n("autofight_special_operation_tip"),
				onYes = slot3,
				onNo = slot3
			})
		end,
		function (slot0)
			slot6_1 = slot1_1:GetActiveSPItemID()
			slot5_1 = slot1_1:isLoop() and slot0_1:GetOrderedDuties() or nil

			slot0_1:onCancel()
			slot0()
		end,
		function (slot0)
			local slot2, slot3, slot5
			getProxy(ChapterProxy):SetLastFleetIndex(slot2_1)

			slot2 = LevelMediator2.ON_TRACKING
			slot3 = packEx(slot1_1.id, slot1_1.loopFlag, slot6_1, slot5_1, PlayerPrefs.GetInt(slot4_1, 1) == 1)

			if pg.m02:retrieveMediator(LevelMediator2.__cname) then
				pg.m02:sendNotification(slot2, slot3)

				return
			end

			slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

			if slot5 then
				slot5:extendData({
					ToTrackingData = {
						slot2,
						slot3
					}
				})
			end
		end
	})
end

slot0_0.onCancel = function(slot0)
	slot0:clear()
	slot0:emit(LevelUIConst.HIDE_FLEET_SELECT)
end

slot0_0.InitUI = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot9, slot13, slot8_1, slot12_1
	slot0_1.tfShipTpl = slot0_1._tf:Find("panel/Fixed/shiptpl")
	slot0_1.tfEmptyTpl = slot0_1._tf:Find("panel/Fixed/emptytpl")
	slot0_1.tfFleets = {
		[FleetType.Normal] = {
			slot0_1._tf:Find("panel/ShipList/fleet/1"),
			slot0_1._tf:Find("panel/ShipList/fleet/2")
		},
		[FleetType.Submarine] = {
			slot0_1._tf:Find("panel/ShipList/sub/1")
		},
		[FleetType.Support] = {
			slot0_1._tf:Find("panel/ShipList/support/1")
		}
	}
	slot1 = slot0_1._tf:Find("panel/Fixed/RightTabs")
	slot2 = PLATFORM_CODE == PLATFORM_US and slot0_1._tf:Find("panel/Fixed/RightTabs/hTplBtn") or slot0_1._tf:Find("panel/Fixed/RightTabs/vTplBtn")
	slot3 = {
		"formation_btn",
		"commander_btn",
		"duty_btn",
		"adjustment_btn"
	}

	for slot7 = 1, #slot3 do
		slot8_1 = Instantiate(slot2)
		slot8_1.name = slot3[slot7]

		SetParent(tf(slot8_1), slot1)
		setActive(slot8_1, false)
	end

	slot0_1.tfLimit = slot0_1._tf:Find("panel/Fixed/limit_list/limit")
	slot0_1.tfLimitTips = slot0_1._tf:Find("panel/Fixed/limit_list/limit_tip")
	slot0_1.tfLimitElite = slot0_1._tf:Find("panel/Fixed/limit_list/limit_elite")
	slot0_1.tfLimitSubTip = slot0_1._tf:Find("panel/Fixed/limit_list/limit_sub_tip")
	slot0_1.tfLimitContainer = slot0_1._tf:Find("panel/Fixed/limit_list/limit_elite/limit_list")
	slot0_1.rtCostLimit = slot0_1._tf:Find("panel/Fixed/limit_list/cost_limit")
	slot0_1.btnBack = slot0_1._tf:Find("panel/Fixed/btnBack")
	slot0_1.btnGo = slot0_1._tf:Find("panel/Fixed/start_button")
	slot0_1.btnMultiple = slot0_1._tf:Find("panel/Fixed/multiple")
	slot0_1.formationToggle = slot0_1._tf:Find("panel/Fixed/RightTabs/formation_btn")
	slot0_1.commanderToggle = slot0_1._tf:Find("panel/Fixed/RightTabs/commander_btn")
	slot0_1.dutyToggle = slot0_1._tf:Find("panel/Fixed/RightTabs/duty_btn")
	slot0_1.adjustmentToggle = slot0_1._tf:Find("panel/Fixed/RightTabs/adjustment_btn")
	slot0_1.toggleMask = slot0_1._tf:Find("mask")
	slot0_1.toggleList = slot0_1._tf:Find("mask/list")
	slot0_1.toggles = {}

	setText(findTF(slot0_1.tfLimit, "text"), i18n("level_fleet_ship_desc"))

	slot7 = "level_fleet_sub_desc"

	setText(findTF(slot0_1.tfLimit, "text_sub"), i18n(slot7))

	for slot7 = 0, slot0_1.toggleList.childCount - 1 do
		table.insert(slot0_1.toggles, slot0_1.toggleList:Find("item" .. slot7 + 1))
	end

	slot0_1.btnSp = slot0_1._tf:Find("panel/Fixed/sp")
	slot0_1.spMask = slot0_1._tf:Find("mask_sp")
	slot0_1.dutyItems = {}

	for slot7 = 1, 2 do
		slot12_1 = slot7
		slot8_1 = slot0_1._tf:Find(string.format("panel/ShipList/fleet/%d/DutySelect", slot12_1))
		slot0_1.dutyItems[slot7] = {}

		for slot12_1 = 1, 4 do
			slot13 = slot8_1:Find("Item" .. slot12_1)
			slot0_1.dutyItems[slot7][slot12_1] = slot13

			setText(slot13:Find("Text"), i18n("autofight_function" .. slot12_1))
		end
	end

	slot4 = slot0_1._tf:Find("panel/ShipList/sub/1/DutySelect")
	slot0_1.dutyItems[3] = {}

	for slot8_1 = 1, 2 do
		slot9 = slot4:Find("Item" .. slot8_1)
		slot0_1.dutyItems[3][slot8_1] = slot9
		slot12_1 = i18n

		setText(slot9:Find("Text"), slot12_1("autofight_function" .. 6 - slot8_1))
	end

	setActive(slot0_1.tfShipTpl, false)
	setActive(slot0_1.tfEmptyTpl, false)
	setActive(slot0_1.toggleMask, false)
	setActive(slot0_1.btnSp, false)
	setActive(slot0_1.spMask, false)

	slot6 = slot0_1._tf

	setText(slot6:Find("panel/Fixed/RightTabs/formation_btn/text"), i18n("autofight_formation"))

	slot6 = slot0_1._tf

	setText(slot6:Find("panel/Fixed/RightTabs/commander_btn/text"), i18n("autofight_cat"))

	slot6 = slot0_1._tf

	setText(slot6:Find("panel/Fixed/RightTabs/duty_btn/text"), i18n("autofight_function"))

	slot6 = slot0_1.adjustmentToggle

	setText(slot6:Find("text"), i18n("word_adjustFleet"))

	slot5 = slot0_1._tf
	slot0_1.dropDown = slot5:Find("panel/FixedTop/Dropdown")

	setActive(slot0_1.dropDown, false)

	slot5 = slot0_1._tf
	slot0_1.dropDownSide = slot5:Find("panel/Fixed/title/DropSide")
	slot7 = slot0_1.dropDownSide

	onButton(slot0_1, slot7:Find("Click"), function ()
		setActive(slot0_1.dropDown, not isActive(slot0_1.dropDown))
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.dropDown, function ()
		setActive(slot0_1.dropDown, not isActive(slot0_1.dropDown))
	end, SFX_UI_CLICK)

	slot7 = slot0_1.dropDownSide

	onButton(slot0_1, slot7:Find("Layout/Item3"), function ()
		slot0_1:emit(LevelUIConst.HANDLE_SHOW_MSG_BOX, {
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.fleet_antisub_range_tip.tip
		})
	end, SFX_PANEL)
	assert(OPEN_AIR_DOMINANCE, "Not Prepare for BANNED OPEN_AIR_DOMINANCE")

	slot5 = slot0_1.dropDownSide
	slot0_1.btnASHelp = slot5:Find("help")
	slot6 = slot0_1.dropDownSide

	setText(slot6:Find("Layout/Item1/Text"), i18n("word_investigate"))

	slot6 = slot0_1.dropDownSide

	setText(slot6:Find("Layout/Item2/Text"), i18n("word_attr_ac"))

	slot6 = slot0_1.dropDownSide

	setText(slot6:Find("Layout/Item3/Text"), i18n("fleet_antisub_range"))

	slot6 = slot0_1.dropDown

	setText(slot6:Find("Investigation/Text"), i18n("level_scene_title_word_1"))

	slot6 = slot0_1.dropDown

	setText(slot6:Find("Airsupport/Text"), i18n("level_scene_title_word_3"))

	slot5 = slot0_1._tf
	slot0_1.supportFleetHelp = slot5:Find("panel/Fixed/title/Image/Help")

	slot8_1 = function()
		slot0_1:emit(LevelUIConst.HANDLE_SHOW_MSG_BOX, {
			type = MSGBOX_TYPE_HELP,
			helps = i18n(slot0_1.chapter:IsSupportSubmarineStage() and "help_supportfleet_16_submarine" or slot0_1.chapter:IsFogStage() and "help_supportfleet_16" or "help_supportfleet")
		})
	end

	onButton(slot0_1, slot0_1.supportFleetHelp, slot8_1, SFX_PANEL)

	for slot8_1 = 1, 2 do
		for slot12_1 = 1, 4 do
			onButton(slot0_1, slot0_1.dutyItems[slot8_1][slot12_1], function ()
				slot0_1:SetDuty(slot8_1, slot12_1)
			end)
		end
	end

	for slot8_1 = 1, 2 do
		onButton(slot0_1, slot0_1.dutyItems[3][slot8_1], function ()
			slot0_1:SetAutoSub(slot8_1 == 1)
		end)
	end
end

slot0_0.onCancelSupport = function(slot0, slot1)
	if slot1 then
		slot0:emit(LevelMediator2.ON_UPDATE_CUSTOM_FLEET, slot0.chapter)
	end
end

slot0_0.set = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot10, slot11, slot12
	slot0_1.chapter = slot1
	slot0_1.mode = slot2_0.SELECT
	slot0_1.selects = slot3
	slot0_1.chapterASValue = slot0_1.chapter:getConfig("air_dominance")
	slot0_1.suggestionValue = slot0_1.chapter:getConfig("best_air_dominance")

	slot0_1:SetDutyTabEnabled(slot1:isLoop())

	slot0_1.supportFleet = slot0_1.chapter:getSupportFleet()
	slot4 = slot0_1:getLimitNums(FleetType.Support) > 0

	setActive(slot0_1.supportFleetHelp, slot4)

	slot0_1.displayMode = slot4 and slot3_0.ADDITION_SUPPORT or slot3_0.NORMAL

	slot0_1:SwitchDisplayMode()

	slot5 = underscore(slot2):chain():values():filter(function (slot0)
		return slot0:isRegularFleet()
	end)
	slot0_1.fleets = slot5:sort(CompareFuncs({
		function (slot0)
			return slot0.id
		end
	})):value()
	slot0_1.selectIds = {
		[FleetType.Normal] = {},
		[FleetType.Submarine] = {}
	}
	slot5 = ipairs
	slot6 = slot3 or {}

	for slot8, slot9 in slot5(slot6) do
		slot10 = slot0_1:getFleetById(slot9)

		if slot10 then
			slot11 = slot10:getFleetType()
			slot12 = slot0_1.selectIds[slot11]

			if #slot12 < slot0_1:getLimitNums(slot11) then
				table.insert(slot12, slot9)
			end
		end
	end

	slot0_1.duties = {}
	slot5 = PlayerPrefs.GetInt("lastFleetDuty_" .. (slot0_1.chapter.id or 0), 0)

	if slot5 > 0 then
		slot6 = bit.band(slot5, 255)
		slot7 = bit.band(bit.rshift(slot5, 8), 255)

		if slot6 > 0 and slot7 > 0 then
			slot0_1.duties[slot6] = slot7
		end
	end

	setActive(slot0_1.tfLimitElite, false)
	setActive(slot0_1.tfLimitSubTip, false)
	setActive(slot0_1.tfLimitTips, false)
	setActive(slot0_1.tfLimit, true)

	slot6 = slot0_1.chapter:isLoop() and slot0_1.chapter:getConfig("use_oil_limit") or {}

	setActive(slot0_1.rtCostLimit, #slot6 > 0)
	setText(slot0_1.rtCostLimit:Find("text"), i18n("formationScene_use_oil_limit_tip"))

	if #slot6 > 0 then
		setActive(slot0_1.rtCostLimit:Find("cost_noraml"), slot6[1] > 0)
		setText(slot0_1.rtCostLimit:Find("cost_noraml/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_enemy"), slot6[1]))
		setActive(slot0_1.rtCostLimit:Find("cost_boss"), slot6[2] > 0)
		setText(slot0_1.rtCostLimit:Find("cost_boss/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_flagship"), slot6[2]))
		setActive(slot0_1.rtCostLimit:Find("cost_sub"), slot6[3] > 0)
		setText(slot0_1.rtCostLimit:Find("cost_sub/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_submarine"), slot6[3]))
	end

	onButton(slot0_1, slot0_1.btnGo, function ()
		local slot1, slot5, slot7, slot0_2
		slot0_2 = function()
			slot0_1:onConfirm()
		end

		slot1 = slot0_1:getSPItem()

		if slot1 and slot1 ~= 0 then
			if PlayerPrefs.GetInt("SPOPItemReminder") ~= 1 then
				slot5 = i18n("levelScene_select_SP_OP_reminder", Item.getConfigData(slot1).name, pg.benefit_buff_template[Chapter.GetSPBuffByItem(slot1)].desc)
				slot7 = pg.MsgboxMgr.GetInstance()

				slot7:ShowMsgBox({
					type = MSGBOX_TYPE_SINGLE_ITEM,
					drop = {
						count = 1,
						type = DROP_TYPE_ITEM,
						id = slot1
					},
					intro = slot5,
					onYes = function ()
						PlayerPrefs.SetInt("SPOPItemReminder", 1)
						PlayerPrefs.Save()
						slot0_2()
					end
				})
			else
				slot0_2()
			end
		else
			slot0_2()
		end
	end, SFX_UI_WEIGHANCHOR_GO)
	setActive(slot0_1.btnMultiple, AutoBotCommand.autoBotSatisfied() and slot0_1.chapter:isLoop())
	onButton(slot0_1, slot0_1.btnMultiple, function ()
		slot0_1:emit(LevelUIConst.OPEN_NORMAL_CONTINUOUS_WINDOW, slot0_1.chapter, slot0_1:getSelectIds(), slot0_1:getSPItem(), slot0_1:GetOrderedDuties())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnASHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_ac")
		})
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:onCancel()
		slot0_1:onCancelSupport(true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:onCancel()
		slot0_1:onCancelSupport(true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.toggleMask, function ()
		slot0_1:hideToggleMask()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.formationToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.tabIndex = slot0_0.TabIndex.Formation

			slot0_1:updateFleets()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.commanderToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.tabIndex = slot0_0.TabIndex.Commander

			slot0_1:updateFleets()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.dutyToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.tabIndex = slot0_0.TabIndex.Duty

			slot0_1:updateFleets()
		end
	end, SFX_PANEL)
	setActive(slot0_1.formationToggle, true)
	setActive(slot0_1.commanderToggle, slot0_1.openedCommanerSystem)
	setActive(slot0_1.dutyToggle, slot0_1.dutyTabEnabled)
	setActive(slot0_1.adjustmentToggle, false)
	slot0_1:downloadLevelFleetViewResList(function ()
		slot0_1:clearFleets()
		slot0_1:updateFleets()
		slot0_1:updateLimit()
		slot0_1:updateASValue()
		slot0_1:UpdateSonarRange()
		slot0_1:UpdateInvestigation()
	end)
end

slot0_0.getFleetById = function(slot0, slot1_1)
	return _.detect(slot0.fleets, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.getLimitNums = function(slot0, slot1)
	slot2 = 0

	if slot1 == FleetType.Normal then
		slot2 = slot0.chapter:getConfig("group_num")
	elseif slot1 == FleetType.Submarine then
		slot2 = slot0.chapter:getConfig("submarine_num")
	elseif slot1 == FleetType.Support then
		slot2 = slot0.chapter:getConfig("support_group_num")
	end

	return slot2
end

slot0_0.getSelectIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs({
		FleetType.Normal,
		FleetType.Submarine
	}) do
		for slot11, slot12 in ipairs(slot0.selectIds[slot6]) do
			if slot12 > 0 then
				table.insert(slot1, slot12)
			end
		end
	end

	return slot1
end

slot0_0.updateFleets = function(slot0)
	for slot4, slot5 in pairs(slot0.tfFleets) do
		for slot9 = 1, #slot5 do
			if slot4 == FleetType.Support then
				slot0:UpdateEliteFleet(slot4, slot9)
			else
				slot0:updateFleet(slot4, slot9)
			end
		end
	end

	slot0:RefreshDutyBar()
end

slot0_0.updateLimit = function(slot0)
	slot5 = slot0.tfLimit

	setText(slot5:Find("number"), string.format("%d/%d", #_.filter(slot0.selectIds[FleetType.Normal], function (slot0)
		return slot0 > 0
	end), slot0:getLimitNums(FleetType.Normal)))

	slot6 = slot0.tfLimit

	setText(slot6:Find("number_sub"), string.format("%d/%d", #_.filter(slot0.selectIds[FleetType.Submarine], function (slot0)
		return slot0 > 0
	end), slot0:getLimitNums(FleetType.Submarine)))
end

slot0_0.selectFleet = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot8
	slot4 = slot0.selectIds[slot1]

	if slot3 > 0 and table.contains(slot4, slot3) then
		return
	end

	if slot1 == FleetType.Normal and slot0:getLimitNums(slot1) > 0 and slot3 == 0 and #_.filter(slot4, function (slot0)
		return slot0 > 0
	end) == 1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("level_fleet_lease_one_ship"))

		return
	end

	slot5 = slot0:getFleetById(slot3)

	if slot5 then
		if not slot5:isUnlock() then
			return
		end

		if slot5:isLegalToFight() ~= true then
			pg.TipsMgr.GetInstance():ShowTips(i18n("level_fleet_not_enough"))

			return
		end
	end

	slot6 = {
		not slot0:IsListOfFleetEmpty(1) or nil,
		not slot0:IsListOfFleetEmpty(2) or nil
	}
	slot7 = slot4[slot2]
	slot4[slot2] = slot3

	slot0:updateFleet(slot1, slot2)
	slot0:updateLimit()
	slot0:updateASValue()
	slot0:UpdateSonarRange()
	slot0:RefreshDutyBar()

	slot8 = {
		not slot0:IsListOfFleetEmpty(1) or nil,
		not slot0:IsListOfFleetEmpty(2) or nil
	}

	if slot0.dutyTabEnabled and table.getCount(slot6) == 2 and table.getCount(slot8) == 1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_change_tip"))
	end

	slot0:UpdateInvestigation()
end

slot0_0.updateFleet = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot4, slot5, slot6, slot9, slot11, slot12, slot16, slot17, slot18, slot19, slot20, slot21, slot24, slot13_1, slot15_1
	slot3 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Formation
	slot4 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Commander
	slot5 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Duty
	slot6 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Adjustment
	slot9 = slot0_1:getFleetById(slot0_1.selectIds[slot1_1][slot2_1])
	slot11 = slot0_1.tfFleets[slot1_1][slot2_1]
	slot12 = findTF(slot11, "bg/name")
	slot13_1 = slot11:Find("btn_select")
	slot15_1 = slot11:Find("btn_clear")
	slot16 = slot11:Find("blank")
	slot17 = slot11:Find("selected")
	slot18 = slot11:Find("commander")
	slot19 = slot11:Find("adjustment_flag")

	setActive(slot11:Find("btn_recom"), false)
	setActive(slot17, false)
	setText(slot12, "")

	slot20 = slot11:Find(TeamType.Main)
	slot21 = slot11:Find(TeamType.Vanguard)

	if not (slot2_1 <= slot0_1:getLimitNums(slot1_1)) then
		setActive(slot15_1, false)
		setActive(slot13_1, false)
		setActive(slot18, false)
		setActive(slot19, false)
		setActive(slot16, true)
		setActive(slot20, false)

		if slot1_1 == FleetType.Normal then
			setActive(slot21, false)
		end

		return
	end

	setActive(slot15_1, slot3)

	slot24 = slot3

	setActive(slot13_1, slot24)
	setActive(slot18, slot4 and slot9)

	slot24 = slot6

	setActive(slot19, slot24)
	setActive(slot16, slot5 or slot6 or slot4 and not slot9)
	setText(slot12, slot9 and slot9:GetName() or "")
	setActive(slot20, slot9)

	if slot1_1 == FleetType.Normal then
		setActive(slot21, slot9)
	end

	if slot9 then
		if slot1_1 == FleetType.Submarine then
			slot0_1:updateShips(slot20, slot9.subShips)
		else
			slot0_1:updateShips(slot20, slot9.mainShips)
			slot0_1:updateShips(slot21, slot9.vanguardShips)
		end

		slot0_1:updateCommanders(slot18, slot9)
	end

	onButton(slot0_1, slot13_1, function ()
		local slot0
		slot0_1.toggleList.position = (slot13_1.position + slot15_1.position) / 2
		slot0_1.toggleList.anchoredPosition = slot0_1.toggleList.anchoredPosition + Vector2(-slot0_1.toggleList.rect.width / 2, -slot13_1.rect.height / 2)
		slot0 = slot0_1

		slot0:showToggleMask(slot1_1, function (slot0)
			slot0_1:hideToggleMask()
			slot0_1:selectFleet(slot1_1, slot2_1, slot0)
		end)
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot15_1, function ()
		slot0_1:selectFleet(slot1_1, slot2_1, 0)
	end, SFX_UI_CLICK)
end

slot0_0.updateCommanders = function(slot0_1, slot1, slot2_1)
	local slot7, slot8, slot9, slot10
	for slot6 = 1, 2 do
		slot7 = slot2_1:getCommanderByPos(slot6)
		slot8 = slot1:Find("pos" .. slot6)
		slot9 = slot8:Find("add")
		slot10 = slot8:Find("info")

		setActive(slot9, not slot7)
		setActive(slot10, slot7)

		if slot7 then
			setImageSprite(slot10:Find("frame"), GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot7:getRarity())))
			GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot7:getPainting(), "", slot10:Find("mask/icon"))
		end

		onButton(slot0_1, slot9, function ()
			slot0_1:emit(LevelUIConst.OPEN_COMMANDER_PANEL, slot2_1, slot0_1.chapter)
		end, SFX_PANEL)
		onButton(slot0_1, slot10, function ()
			slot0_1:emit(LevelUIConst.OPEN_COMMANDER_PANEL, slot2_1, slot0_1.chapter)
		end, SFX_PANEL)
	end
end

slot0_0.updateShips = function(slot0_1, slot1, slot2_1)
	local slot3, slot10
	slot3 = UIItemList.New(slot1, slot0_1.tfShipTpl)

	slot3:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			slot4 = getProxy(BayProxy):getShipById(slot2_1[slot1 + 1])

			updateShip(slot2, slot4)
			setActive(findTF(slot2, "ship_type"), false)

			slot5 = slot2:Find("icon_bg/energy")
			slot6 = slot4:getEnergeConfig()

			if slot6 and slot6.id <= 2 then
				setActive(slot5, true)
				GetImageSpriteFromAtlasAsync("energy", slot6.icon, slot5)
			else
				setActive(slot5, false)
			end
		end
	end)
	slot3:align(#slot2_1)

	for slot7, slot8_1 in ipairs(slot2_1) do
		slot10 = GetOrAddComponent(slot1:GetChild(slot7 - 1), "UILongPressTrigger").onLongPressed

		pg.DelegateInfo.Add(slot0_1, slot10)
		slot10:RemoveAllListeners()
		slot10:AddListener(function ()
			slot0_1:emit(LevelMediator2.ON_SHIP_DETAIL, {
				id = slot8_1,
				chapter = slot0_1.chapter
			})
		end)
	end
end

slot0_0.showToggleMask = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot10, slot11, slot12, slot14
	setActive(slot0_1.toggleMask, true)

	slot3 = _.filter(slot0_1.fleets, function (slot0)
		return slot0:getFleetType() == slot1_1
	end)

	for slot7, slot8 in ipairs(slot0_1.toggles) do
		local slot9_1
		slot9_1 = slot3[slot7]

		setActive(slot8, slot9_1)

		if slot9_1 then
			local slot13_1
			slot10 = slot8:GetComponent(typeof(Toggle))
			slot11 = slot8:Find("lock")
			slot12, slot13_1 = slot9_1:isUnlock()

			setToggleEnabled(slot8, slot12)
			setActive(slot11, not slot12)

			slot14 = table.contains(slot0_1.selectIds[slot1_1], slot9_1.id)

			setActive(slot8:Find("on"), slot14)
			setActive(slot8:Find("off"), not slot14)

			if slot12 then
				slot10.isOn = false

				onToggle(slot0_1, slot8, function (slot0)
					if slot0 then
						setActive(slot0_1.toggleMask, false)
						slot2_1(slot9_1.id)
					end
				end, SFX_UI_TAG)
			else
				onButton(slot0_1, slot11, function ()
					pg.TipsMgr.GetInstance():ShowTips(slot13_1)
				end, SFX_UI_CLICK)
			end
		end
	end
end

slot0_0.hideToggleMask = function(slot0)
	setActive(slot0.toggleMask, false)
end

slot0_0.clearFleets = function(slot0_1)
	for slot4, slot5 in pairs(slot0_1.tfFleets) do
		_.each(slot5, function (slot0)
			slot0_1:clearFleet(slot0)
		end)
	end
end

slot0_0.UpdateInvestigation = function(slot0)
	local slot1, slot7
	if not slot0.chapter:existAmbush() then
		slot0:UpdateLoopInvestigation()

		return
	end

	slot1 = 0

	for slot5 = 1, 2 do
		slot7 = slot0:getFleetById(slot0.selectIds[FleetType.Normal][slot5] or 0)
		slot1 = math.max(slot1, slot7 and math.floor(slot7:getInvestSums(true)) or 0)
	end

	slot0:UpdateInvestigationComparision(slot1, slot0.chapter:getConfig("avoid_require"))
end

slot0_0.UpdateEliteInvestigation = function(slot0)
	local slot1, slot8
	if not slot0.chapter:existAmbush() then
		slot0:UpdateLoopInvestigation()

		return
	end

	slot1 = 0

	for slot5 = 1, 2 do
		slot6 = 0

		if slot5 <= slot0.chapter:GetNomralFleetMaxCount() then
			slot7 = slot0.eliteFleetList[slot5]
			slot8 = {}

			for slot12, slot13 in pairs(slot0.eliteCommanderList[slot5]) do
				table.insert(slot8, {
					pos = slot12,
					id = slot13
				})
			end

			slot6 = math.floor(TypedFleet.New({
				ship_list = slot7,
				commanders = slot8,
				fleetType = FleetType.Normal
			}):getInvestSums())
		end

		slot1 = math.max(slot1, slot6)
	end

	slot0:UpdateInvestigationComparision(slot1, slot0.chapter:getConfig("avoid_require"))
end

slot0_0.UpdateLoopInvestigation = function(slot0)
	slot1 = slot0.dropDown:Find("Investigation")

	setText(slot1:Find("Value1"), "-")
	setText(slot1:Find("Value2"), "-")
	triggerToggle(slot0.dropDownSide:Find("Layout/Item1/Dot"), true)
end

slot0_0.UpdateInvestigationComparision = function(slot0, slot1, slot2)
	local slot3, slot4
	slot1 = math.floor(slot1)
	slot3 = slot0.dropDown:Find("Investigation")
	slot4 = slot2 <= slot1

	setText(slot3:Find("Value1"), setColorStr(slot1, slot4 and "#51FF55" or COLOR_WHITE))
	setText(slot3:Find("Value2"), slot2)
	triggerToggle(slot0.dropDownSide:Find("Layout/Item1/Dot"), slot4)
end

slot0_0.updateASValue = function(slot0)
	local slot1, slot7
	if slot0.chapterASValue <= 0 then
		slot0:UpdateBannedAS()

		return
	end

	slot1 = 0

	for slot5 = 1, 2 do
		slot7 = slot0:getFleetById(slot0.selectIds[FleetType.Normal][slot5] or 0)
		slot1 = slot1 + (slot7 and slot7:getFleetAirDominanceValue() or 0)
	end

	for slot5 = 1, 1 do
		slot7 = slot0:getFleetById(slot0.selectIds[FleetType.Submarine][slot5] or 0)
		slot1 = slot1 + (slot7 and slot7:getFleetAirDominanceValue() or 0)
	end

	slot0:UpdateASComparision(slot1, slot0.suggestionValue)
end

slot0_0.updateEliteASValue = function(slot0)
	local slot2, slot8
	if slot0.chapterASValue <= 0 then
		slot0:UpdateBannedAS()

		return
	end

	slot1 = getProxy(BayProxy)
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.eliteFleetList) do
		slot8 = {}

		for slot12, slot13 in pairs(slot0.eliteCommanderList[slot6]) do
			slot8[slot12] = getProxy(CommanderProxy):RawGetCommanderById(slot13)
		end

		for slot12, slot13 in ipairs(slot7) do
			slot2 = slot2 + calcAirDominanceValue(slot1:RawGetShipById(slot13), slot8)
		end
	end

	slot0:UpdateASComparision(slot2, slot0.suggestionValue)
end

slot0_0.UpdateBannedAS = function(slot0)
	slot1 = slot0.dropDown:Find("Airsupport")

	setText(slot1:Find("Value1"), "-")
	setText(slot1:Find("Value2"), "-")
	triggerToggle(slot0.dropDownSide:Find("Layout/Item2/Dot"), true)
end

slot0_0.UpdateASComparision = function(slot0, slot1, slot2)
	local slot3, slot4
	slot1 = math.floor(slot1)
	slot3 = slot0.dropDown:Find("Airsupport")

	setText(slot3:Find("Text"), i18n("level_scene_title_word_3"))

	slot4 = slot2 < slot1

	setText(slot3:Find("Value1"), setColorStr(slot1, slot4 and "#51FF55" or COLOR_WHITE))
	setText(slot3:Find("Value2"), slot2)
	triggerToggle(slot0.dropDownSide:Find("Layout/Item2/Dot"), slot4)
end

slot0_0.UpdateSonarRange = function(slot0)
	local slot6
	for slot4 = 1, 2 do
		slot6 = slot0:getFleetById(slot0.selectIds[FleetType.Normal][slot4] or 0)

		slot0:UpdateSonarRangeValues(slot4, slot6 and math.floor(slot6:GetFleetSonarRange()) or 0)
	end
end

slot0_0.UpdateEliteSonarRange = function(slot0)
	local slot6, slot7
	for slot4 = 1, 2 do
		if not slot0.eliteFleetList[slot4] then
			slot0:UpdateSonarRangeValues(slot4, 0)
		else
			slot5 = slot0.eliteFleetList[slot4]
			slot6 = {}

			for slot10, slot11 in pairs(slot0.eliteCommanderList[slot4]) do
				table.insert(slot6, {
					pos = slot10,
					id = slot11
				})
			end

			slot7 = TypedFleet.New({
				ship_list = slot5,
				commanders = slot6,
				fleetType = FleetType.Normal
			})

			slot0:UpdateSonarRangeValues(slot4, slot7 and math.floor(slot7:GetFleetSonarRange()) or 0)
		end
	end
end

slot0_0.UpdateSonarRangeValues = function(slot0, slot1, slot2)
	setText(slot0.dropDownSide:Find("Layout/Item3/Values"):GetChild(slot1 - 1), slot2)
end

slot0_0.clearFleet = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot1:Find(TeamType.Main)
	slot3 = slot1:Find(TeamType.Vanguard)

	if slot2 then
		removeAllChildren(slot2)
	end

	if slot3 then
		removeAllChildren(slot3)
	end
end

slot0_0.clear = function(slot0)
	slot0.contextData.tabIndex = nil
	slot0.duties = nil
end

slot0_0.onCancelHard = function(slot0, slot1)
	if slot1 then
		slot0:emit(LevelMediator2.ON_UPDATE_CUSTOM_FLEET, slot0.chapter)
	end

	slot0:emit(LevelUIConst.HIDE_FLEET_EDIT)
end

slot0_0.setHardShipVOs = function(slot0, slot1)
	slot0.shipVOs = slot1
end

slot0_0.setOnHard = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5
	slot0_1.chapter = slot1
	slot0_1.mode = slot2_0.EDIT
	slot0_1.eliteFleetList = slot0_1.chapter:getEliteFleetList()
	slot0_1.eliteCommanderList = slot0_1.chapter:getEliteFleetCommanders()
	slot0_1.propetyLimitation = slot0_1.chapter:getConfig("property_limitation")
	slot0_1.chapterASValue = slot0_1.chapter:getConfig("air_dominance")
	slot0_1.suggestionValue = slot0_1.chapter:getConfig("best_air_dominance")
	slot0_1.typeLimitations = slot0_1.chapter:getConfig("limitation")

	slot0_1:SetDutyTabEnabled(slot1:isLoop())

	slot2 = slot0_1:getLimitNums(FleetType.Support) > 0

	setActive(slot0_1.supportFleetHelp, slot2)

	slot0_1.displayMode = slot2 and slot3_0.ADDITION_SUPPORT or slot3_0.NORMAL

	slot0_1:SwitchDisplayMode()

	slot0_1.duties = {}
	slot3 = PlayerPrefs.GetInt("lastFleetDuty_" .. (slot0_1.chapter.id or 0), 0)

	if slot3 > 0 then
		slot4 = bit.band(slot3, 255)
		slot5 = bit.band(bit.rshift(slot3, 8), 255)

		if slot4 > 0 and slot5 > 0 then
			slot0_1.duties[slot4] = slot5
		end
	end

	onButton(slot0_1, slot0_1.btnGo, function ()
		local slot0_2, slot1_2, slot2_2, slot3_2
		slot0_2 = "chapter_autofight_flag_" .. slot0_1.chapter.id
		slot1_2 = slot0_1.chapter
		slot2_2, slot3_2 = nil

		seriesAsync({
			function (slot0)
				local slot1, slot3
				slot1 = PlayerPrefs.GetInt("autoFight_firstUse_sp", 0) == 1

				if PlayerPrefs.GetInt(slot0_2, 1) ~= 1 or not slot0_1:getSPItem() or slot1 then
					return slot0()
				end

				PlayerPrefs.SetInt("autoFight_firstUse_sp", 1)
				PlayerPrefs.Save()

				slot3 = function()
					slot0_1:clearSPBuff()
				end

				slot0_1:emit(LevelUIConst.HANDLE_SHOW_MSG_BOX, {
					hideNo = true,
					content = i18n("autofight_special_operation_tip"),
					onYes = slot3,
					onNo = slot3
				})
			end,
			function (slot0)
				slot2_2 = slot0_1.chapter:GetActiveSPItemID()
				slot3_2 = slot0_1.chapter:isLoop() and slot0_1:GetOrderedDuties() or nil

				slot0_1:clear()
				slot0_1:onCancelHard()
				slot0()
			end,
			function (slot0)
				local slot2, slot3, slot5
				slot2 = LevelMediator2.ON_ELITE_TRACKING
				slot3 = packEx(slot1_2.id, slot1_2.loopFlag, slot2_2, slot3_2, PlayerPrefs.GetInt(slot0_2, 1) == 1)

				if pg.m02:retrieveMediator(LevelMediator2.__cname) then
					pg.m02:sendNotification(slot2, slot3)

					return
				end

				slot5 = getProxy(ContextProxy):getContextByMediator(LevelMediator2)

				if slot5 then
					slot5:extendData({
						ToTrackingData = {
							slot2,
							slot3
						}
					})
				end
			end
		})
	end, SFX_UI_WEIGHANCHOR_GO)
	setActive(slot0_1.btnMultiple, AutoBotCommand.autoBotSatisfied() and slot0_1.chapter:isLoop())
	onButton(slot0_1, slot0_1.btnMultiple, function ()
		slot0_1:emit(LevelUIConst.OPEN_ELITE_CONTINUOUS_WINDOW, slot0_1.chapter, slot0_1:getSPItem(), slot0_1:GetOrderedDuties())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnASHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_ac")
		})
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:clear()
		slot0_1:onCancelHard(true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:clear()
		slot0_1:onCancelHard(true)
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.commanderToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.tabIndex = slot0_0.TabIndex.Commander

			slot0_1:flush()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.formationToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.tabIndex = slot0_0.TabIndex.Formation

			slot0_1:flush()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.dutyToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.tabIndex = slot0_0.TabIndex.Duty

			slot0_1:flush()
		end
	end, SFX_UI_TAG)
	onToggle(slot0_1, slot0_1.adjustmentToggle, function (slot0)
		if slot0 then
			slot0_1.contextData.tabIndex = slot0_0.TabIndex.Adjustment

			slot0_1:flush()
		end
	end, SFX_PANEL)
	setActive(slot0_1.formationToggle, true)
	setActive(slot0_1.commanderToggle, slot0_1.openedCommanerSystem)
	setActive(slot0_1.dutyToggle, slot0_1.dutyTabEnabled)
	setActive(slot0_1.adjustmentToggle, true)
	slot0_1:downloadLevelFleetViewResList(function ()
		slot0_1:flush()
	end)
end

slot0_0.flush = function(slot0)
	local slot1
	slot0:updateEliteLimit()
	slot0:updateEliteASValue()

	slot0.lastFleetValidStatus = slot0.lastFleetValidStatus or {}
	slot1 = {
		not slot0:IsListOfFleetEmpty(1) or nil,
		not slot0:IsListOfFleetEmpty(2) or nil
	}

	if slot0.dutyTabEnabled and table.getCount(slot0.lastFleetValidStatus) == 2 and table.getCount(slot1) == 1 then
		pg.TipsMgr.GetInstance():ShowTips(i18n("autofight_change_tip"))
	end

	slot0.lastFleetValidStatus = slot1

	slot0:updateEliteFleets()
	slot0:UpdateEliteSonarRange()
	slot0:UpdateEliteInvestigation()
end

slot0_0.updateEliteLimit = function(slot0_1)
	local slot1, slot3
	setActive(slot0_1.toggleMask, false)
	setActive(slot0_1.tfLimit, false)
	setActive(slot0_1.tfLimitTips, #slot0_1.propetyLimitation == 0)
	setActive(slot0_1.tfLimitElite, #slot0_1.propetyLimitation > 0)
	setActive(slot0_1.tfLimitSubTip, #slot0_1.propetyLimitation > 0)

	if #slot0_1.propetyLimitation > 0 then
		local slot1_1, slot2_1
		slot1_1, slot2_1 = slot0_1.chapter:IsPropertyLimitationSatisfy()
		slot3 = UIItemList.New(slot0_1.tfLimitContainer, slot0_1.tfLimitContainer:GetChild(0))

		slot3:make(function (slot0, slot1, slot2)
			local slot4, slot5, slot6, slot7
			slot1 = slot1 + 1

			if slot0 == UIItemList.EventUpdate then
				slot4, slot5, slot6, slot7 = unpack(slot0_1.propetyLimitation[slot1])

				if slot1_1[slot1] == 1 then
					slot2:Find("Text"):GetComponent(typeof(Text)).color = Color.New(1, 0.9607843137254902, 0.5019607843137255)
				else
					slot2:Find("Text"):GetComponent(typeof(Text)).color = Color.New(0.9568627450980393, 0.30196078431372547, 0.30196078431372547)
				end

				setActive(slot2, true)
				setText(slot2:Find("Text"), AttributeType.EliteCondition2Name(slot4, slot7) .. AttributeType.eliteConditionCompareTip(slot5) .. slot6 .. "（" .. slot2_1[slot4] .. "）")
			end
		end)
		slot3:align(#slot0_1.propetyLimitation)
		setActive(slot0_1.tfLimitSubTip, slot0_1.chapter:getConfig("submarine_num") > 0)
	end

	slot1 = slot0_1.chapter:isLoop() and slot0_1.chapter:getConfig("use_oil_limit") or {}

	setActive(slot0_1.rtCostLimit, #slot1 > 0)
	setText(slot0_1.rtCostLimit:Find("text"), i18n("formationScene_use_oil_limit_tip"))

	if #slot1 > 0 then
		setActive(slot0_1.rtCostLimit:Find("cost_noraml"), slot1[1] > 0)
		setText(slot0_1.rtCostLimit:Find("cost_noraml/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_enemy"), slot1[1]))
		setActive(slot0_1.rtCostLimit:Find("cost_boss"), slot1[2] > 0)
		setText(slot0_1.rtCostLimit:Find("cost_boss/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_flagship"), slot1[2]))
		setActive(slot0_1.rtCostLimit:Find("cost_sub"), slot1[3] > 0)
		setText(slot0_1.rtCostLimit:Find("cost_sub/Text"), string.format("%s(%d)", i18n("formationScene_use_oil_limit_submarine"), slot1[3]))
	end
end

slot0_0.initAddButton = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot8, slot9, slot10, slot17, slot20, slot23, slot24, slot5_1, slot6_1, slot7_1, slot11_1, slot12_1
	slot5_1 = slot0_1.eliteFleetList[slot4_1]
	slot6_1 = {}
	slot7_1 = {}

	for slot11_1, slot12_1 in ipairs(slot5_1) do
		slot6_1[slot0_1.shipVOs[slot12_1]] = true

		if not slot2_1 or slot2_1 == slot0_1.shipVOs[slot12_1]:getTeamType() then
			table.insert(slot7_1, slot12_1)
		end
	end

	removeAllChildren(slot1_1)

	slot8 = 0
	slot9 = false
	slot10 = 0
	slot3 = slot0_0.sortTeamLimitation(slot3)
	slot11_1 = slot1_1:GetComponent("ContentSizeFitter")
	slot12_1 = slot1_1:GetComponent("HorizontalLayoutGroup")
	slot11_1.enabled = true
	slot12_1.enabled = true
	slot0_1.isDraging = false

	for slot16 = 1, 3 do
		local slot18_1, slot19_1, slot21_1, slot22_1
		slot17, slot18_1, slot19_1 = nil
		slot20 = slot7_1[slot16] and slot0_1.shipVOs[slot7_1[slot16]]
		slot20 = slot20 or nil

		if slot20 then
			for slot24, slot25_1 in ipairs(slot3) do
				if ShipType.ContainInLimitBundle(slot25_1, slot20:getShipType()) then
					slot18_1 = slot20
					slot19_1 = slot25_1

					table.remove(slot3, slot24)

					slot9 = slot9 or slot25_1 ~= 0

					break
				end
			end
		else
			slot19_1 = slot3[1]

			table.remove(slot3, 1)
		end

		if slot19_1 == 0 then
			slot10 = slot10 + 1
		end

		if slot18_1 then
			slot21_1 = cloneTplTo(slot0_1.tfShipTpl, slot1_1)

			if not slot21_1 then
				slot21_1 = cloneTplTo(slot0_1.tfEmptyTpl, slot1_1)
			end
		end

		setActive(slot21_1, true)

		if slot18_1 then
			updateShip(slot21_1, slot18_1)
			setActive(slot21_1:Find("event_block"), slot18_1:getFlag("inEvent"))

			slot6_1[slot18_1] = true
		else
			slot8 = slot8 + 1
		end

		slot24 = slot21_1

		setActive(slot21_1.Find(slot24, "ship_type"), slot19_1 and slot19_1 ~= 0)

		if slot19_1 and slot19_1 ~= 0 then
			if type(slot19_1) == "number" then
				setImageSprite(slot21_1:Find("ship_type"), GetSpriteFromAtlas("shiptype", ShipType.Type2CNLabel(slot19_1)), true)
			elseif type(slot19_1) == "string" then
				setImageSprite(slot21_1:Find("ship_type"), GetSpriteFromAtlas("shiptype", ShipType.BundleType2CNLabel(slot19_1)), true)
			end
		end

		slot22_1 = _.map(slot5_1, function (slot0)
			return slot0_1.shipVOs[slot0]
		end)

		table.sort(slot22_1, function (slot0, slot1)
			return slot1_0[slot0:getTeamType()] < slot1_0[slot1:getTeamType()] or slot1_0[slot0:getTeamType()] == slot1_0[slot1:getTeamType()] and table.indexof(slot5_1, slot0.id) < table.indexof(slot5_1, slot1.id)
		end)

		slot23 = GetOrAddComponent(slot21_1, typeof(UILongPressTrigger))

		slot23.onLongPressed:RemoveAllListeners()

		if slot18_1 and slot0_1.contextData.tabIndex ~= slot0_0.TabIndex.Adjustment then
			slot24 = slot23.onLongPressed

			slot24:AddListener(function ()
				slot0_1:onCancelHard(true)
				slot0_1:emit(LevelMediator2.ON_FLEET_SHIPINFO, {
					shipId = slot18_1.id,
					shipVOs = slot22_1,
					chapter = slot0_1.chapter
				})
			end)
		end

		slot24 = GetOrAddComponent(slot21_1, "EventTriggerListener")

		slot24:RemovePointClickFunc()
		slot24:AddPointClickFunc(function (slot0, slot1)
			if slot0 ~= slot21_1.gameObject then
				return
			end

			if slot0_1.isDraging then
				return
			end

			slot0_1:onCancelHard()
			slot0_1:emit(LevelMediator2.ON_ELITE_OEPN_DECK, {
				shipType = slot19_1,
				fleet = slot6_1,
				chapter = slot0_1.chapter,
				shipVO = slot18_1,
				fleetIndex = slot4_1,
				teamType = slot2_1
			})
		end)
		slot24:RemoveBeginDragFunc()
		slot24:RemoveDragFunc()
		slot24:RemoveDragEndFunc()

		if slot18_1 and slot0_1.contextData.tabIndex == slot0_0.TabIndex.Adjustment then
			local slot25_1, slot26_1, slot27_1
			slot25_1 = slot21_1.rect.width * 0.5
			slot26_1 = {}
			slot27_1 = {}

			slot24:AddBeginDragFunc(function (slot0, slot1)
				local slot6
				if slot0 ~= slot21_1.gameObject then
					return
				end

				if slot0_1.isDraging then
					return
				end

				slot0_1.isDraging = true
				slot11_1.enabled = false
				slot12_1.enabled = false

				for slot5 = 1, 3 do
					slot6 = slot1_1:GetChild(slot5 - 1)

					if slot21_1 == slot6 then
						slot0_1.dragIndex = slot5
					end

					slot26_1[slot5] = slot6.anchoredPosition
					slot27_1[slot5] = slot6
				end
			end)
			slot24:AddDragFunc(function (slot0, slot1)
				local slot2, slot3, slot4, slot5, slot6, slot9
				if slot0 ~= slot21_1.gameObject then
					return
				end

				if not slot0_1.isDraging then
					return
				end

				slot2 = slot21_1.localPosition
				slot2.x = slot0_1:change2ScrPos(slot21_1.parent, slot1.position).x
				slot2.x = math.clamp(slot2.x, slot26_1[1].x, slot26_1[3].x)
				slot21_1.localPosition = slot2
				slot3 = 1

				for slot7 = 1, 3 do
					if slot21_1 ~= slot27_1[slot7] and slot21_1.localPosition.x > slot27_1[slot7].localPosition.x + (slot3 < slot0_1.dragIndex and 1.1 or -1.1) * slot25_1 then
						slot3 = slot3 + 1
					end
				end

				if slot0_1.dragIndex ~= slot3 then
					slot4 = slot3 < slot0_1.dragIndex and -1 or 1

					while slot0_1.dragIndex ~= slot3 do
						slot5 = slot0_1.dragIndex
						slot6 = slot0_1.dragIndex + slot4
						slot9 = slot7_1[slot6]
						slot7_1[slot6] = slot7_1[slot5]
						slot7_1[slot5] = slot9
						slot9 = slot27_1[slot6]
						slot27_1[slot6] = slot27_1[slot5]
						slot27_1[slot5] = slot9
						slot0_1.dragIndex = slot0_1.dragIndex + slot4
					end

					for slot8 = 1, 3 do
						if slot21_1 ~= slot27_1[slot8] then
							slot27_1[slot8].anchoredPosition = slot26_1[slot8]
						end
					end
				end
			end)
			slot24:AddDragEndFunc(function (slot0, slot1)
				local slot12
				if slot0 ~= slot21_1.gameObject then
					return
				end

				if not slot0_1.isDraging then
					return
				end

				slot0_1.isDraging = false

				for slot5 = 1, 3 do
					if not slot7_1[slot5] then
						for slot9 = slot5 + 1, 3 do
							if slot7_1[slot9] then
								slot12 = slot7_1[slot9]
								slot7_1[slot9] = slot7_1[slot5]
								slot7_1[slot5] = slot12
								slot12 = slot27_1[slot9]
								slot27_1[slot9] = slot27_1[slot5]
								slot27_1[slot5] = slot12
							end
						end
					end

					if slot7_1[slot5] then
						table.removebyvalue(slot5_1, slot7_1[slot5])
						table.insert(slot5_1, slot7_1[slot5])
					else
						break
					end
				end

				for slot5 = 1, 3 do
					slot27_1[slot5]:SetSiblingIndex(slot5 - 1)
				end

				slot11_1.enabled = true
				slot12_1.enabled = true
				slot0_1.dragIndex = nil

				slot0_1.chapter:setEliteFleetByIndex(slot4_1, {
					{
						TeamType.FormShips,
						underscore.to_array(slot5_1)
					}
				})
				slot0_1:emit(LevelMediator2.ON_ELITE_ADJUSTMENT, slot0_1.chapter)
			end)
		end
	end

	if (slot9 == true or slot10 == 3) and slot8 ~= 3 then
		return true
	else
		return false
	end
end

slot0_0.change2ScrPos = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot1, slot2, pg.UIMgr.GetInstance().overlayCameraComp)
end

slot0_0.updateEliteFleets = function(slot0)
	for slot4, slot5 in pairs(slot0.tfFleets) do
		for slot9 = 1, #slot5 do
			slot0:UpdateEliteFleet(slot4, slot9)
		end
	end

	slot0:RefreshDutyBar()
end

slot0_0.UpdateEliteFleet = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot8, slot9, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot22, slot23, slot26, slot19_1, slot20_1, slot21_1
	slot3 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Formation
	slot4 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Commander
	slot5 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Duty
	slot6 = slot0_1.contextData.tabIndex == slot0_0.TabIndex.Adjustment
	slot8 = slot0_1.tfFleets[slot1][slot2]
	slot9 = findTF(slot8, "bg/name")
	slot11 = slot8:Find("btn_recom")
	slot12 = slot8:Find("btn_clear")
	slot13 = slot8:Find("blank")
	slot14 = slot8:Find("selected")
	slot15 = slot8:Find("commander")
	slot16 = slot8:Find("adjustment_flag")

	setActive(slot8:Find("btn_select"), false)

	slot17 = slot8:Find(TeamType.Main)
	slot18 = slot8:Find(TeamType.Vanguard)

	if not (slot2 <= slot0_1:getLimitNums(slot1)) then
		setActive(slot12, false)
		setActive(slot11, false)
		setActive(slot15, false)
		setActive(slot16, false)
		setActive(slot13, true)
		setActive(slot14, false)
		setText(slot9, "")
		setActive(slot17, false)

		if slot1 == FleetType.Normal then
			setActive(slot18, false)
		end

		return
	end

	slot19_1 = slot1 == FleetType.Support

	setActive(slot12, slot3)

	slot22 = slot3

	setActive(slot11, slot22)
	setActive(slot15, slot4 and not slot19_1)

	slot22 = slot6

	setActive(slot16, slot22)
	setActive(slot13, slot5 or slot6 or slot4 and slot19_1)

	slot20_1 = slot2

	if slot1 == FleetType.Normal then
		setText(slot9, Fleet.DEFAULT_NAME[slot2])
		setActive(slot17, true)
		setActive(slot18, true)
	elseif slot1 == FleetType.Submarine then
		slot20_1 = 3

		setText(slot9, Fleet.DEFAULT_NAME[Fleet.SUBMARINE_FLEET_ID + slot2 - 1])
		setActive(slot17, true)
	elseif slot1 == FleetType.Support then
		slot20_1 = 4

		setText(slot9, i18n("ship_formationUI_fleetName13"))
		setActive(slot17, true)
	end

	slot21_1 = 6

	if slot1 == FleetType.Normal then
		slot22 = slot0_1.typeLimitations[slot2]
		slot26 = slot0_1:initAddButton(slot8:Find(TeamType.Vanguard), TeamType.Vanguard, slot22[2], slot20_1)

		setActive(slot14, slot0_1:initAddButton(slot8:Find(TeamType.Main), TeamType.Main, slot22[1], slot20_1) and slot26)
	elseif slot1 == FleetType.Submarine then
		slot21_1 = 3

		setActive(slot14, slot0_1:initAddButton(slot8:Find(TeamType.Main), TeamType.Submarine, {
			0,
			0,
			0
		}, slot20_1))
	elseif slot1 == FleetType.Support then
		slot21_1 = 3
		slot22 = slot0_1.chapter:getConfigMiscArg("submarine_support") and {
			"qian",
			"qian",
			"qian"
		}
		slot23 = slot0_1:initSupportAddButton(slot8:Find(TeamType.Main), nil, slot22 or {
			"hang",
			"hang",
			"hang"
		}, slot20_1)

		setActive(slot14, slot0_1.mode == slot2_0.EDIT and slot23)
	end

	if not slot19_1 then
		slot0_1:initCommander(slot20_1, slot15, slot0_1.chapter)
	end

	onButton(slot0_1, slot12, function ()
		local slot1
		if #(not slot19_1 and slot0_1.eliteFleetList[slot20_1] or slot0_1.supportFleet) == 0 then
			return
		end

		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			content = i18n("battle_preCombatLayer_clear_confirm"),
			onYes = function ()
				slot0_1:emit(LevelMediator2.ON_ELITE_CLEAR, {
					index = slot20_1,
					chapterVO = slot0_1.chapter
				})
			end
		})
	end)
	onButton(slot0_1, slot11, function ()
		local slot1_2
		slot1_2 = #(not slot19_1 and slot0_1.eliteFleetList[slot20_1] or slot0_1.supportFleet)

		if slot1_2 == slot21_1 then
			return
		end

		seriesAsync({
			function (slot0)
				local slot1
				if slot1_2 == 0 then
					return slot0()
				end

				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("battle_preCombatLayer_auto_confirm"),
					onYes = slot0
				})
			end,
			function ()
				slot0_1:emit(LevelMediator2.ON_ELITE_RECOMMEND, {
					index = slot20_1,
					chapterVO = slot0_1.chapter
				})
			end
		})
	end)
end

slot0_0.initCommander = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot10, slot11, slot12, slot13, slot14
	slot5 = slot3_1:getEliteFleetCommanders()[slot1_1]

	for slot9 = 1, 2 do
		local slot15_1
		slot10 = slot5[slot9]
		slot11 = slot10 and getProxy(CommanderProxy):getCommanderById(slot10)
		slot12 = slot2:Find("pos" .. slot9)
		slot13 = slot12:Find("add")
		slot14 = slot12:Find("info")

		setActive(slot13, not slot11)
		setActive(slot14, slot11)

		if slot11 then
			setImageSprite(slot14:Find("frame"), GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot11:getRarity())))
			GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot11:getPainting(), "", slot14:Find("mask/icon"))
		end

		slot15_1 = slot3_1:wrapEliteFleet(slot1_1)

		onButton(slot0_1, slot13, function ()
			slot0_1:emit(LevelUIConst.OPEN_COMMANDER_PANEL, slot15_1, slot3_1, slot1_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot14, function ()
			slot0_1:emit(LevelUIConst.OPEN_COMMANDER_PANEL, slot15_1, slot3_1, slot1_1)
		end, SFX_PANEL)
	end
end

slot0_0.initSupportAddButton = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot6, slot7, slot8, slot9, slot16, slot19, slot20, slot5_1
	slot5_1 = {}
	slot6 = {}

	for slot10, slot11 in ipairs(slot0_1.supportFleet) do
		slot5_1[slot0_1.shipVOs[slot11]] = true

		if not slot2 or slot2 == slot0_1.shipVOs[slot11]:getTeamType() then
			table.insert(slot6, slot11)
		end
	end

	removeAllChildren(slot1)

	slot7 = 0
	slot8 = false
	slot9 = 0
	slot3 = slot0_0.sortTeamLimitation(slot3)

	for slot13 = 1, 3 do
		local slot14_1, slot15_1, slot17_1, slot18_1
		slot14_1, slot15_1 = nil
		slot16 = slot6[slot13] and slot0_1.shipVOs[slot6[slot13]]
		slot16 = slot16 or nil

		if slot16 then
			for slot20, slot21 in ipairs(slot3) do
				if ShipType.ContainInLimitBundle(slot21, slot16:getShipType()) then
					slot14_1 = slot16
					slot15_1 = slot21

					table.remove(slot3, slot20)

					slot8 = slot8 or slot21 ~= 0

					break
				end
			end
		else
			slot15_1 = slot3[1]

			table.remove(slot3, 1)
		end

		if slot15_1 == 0 then
			slot9 = slot9 + 1
		end

		if slot14_1 then
			slot17_1 = cloneTplTo(slot0_1.tfShipTpl, slot1)

			if not slot17_1 then
				slot17_1 = cloneTplTo(slot0_1.tfEmptyTpl, slot1)
			end
		end

		setActive(slot17_1, true)

		if slot14_1 then
			updateShip(slot17_1, slot14_1)
			setActive(slot17_1:Find("event_block"), slot14_1:getFlag("inEvent"))

			slot5_1[slot14_1] = true
		else
			slot7 = slot7 + 1
		end

		slot20 = slot17_1

		setActive(slot17_1.Find(slot20, "ship_type"), slot15_1 and slot15_1 ~= 0)

		if slot15_1 and slot15_1 ~= 0 then
			if type(slot15_1) == "number" then
				setImageSprite(slot17_1:Find("ship_type"), GetSpriteFromAtlas("shiptype", ShipType.Type2CNLabel(slot15_1)), true)
			elseif type(slot15_1) == "string" then
				setImageSprite(slot17_1:Find("ship_type"), GetSpriteFromAtlas("shiptype", ShipType.BundleType2CNLabel(slot15_1)), true)
			end
		end

		slot18_1 = _.map(slot0_1.supportFleet, function (slot0)
			return slot0_1.shipVOs[slot0]
		end)
		slot19 = GetOrAddComponent(slot17_1, typeof(UILongPressTrigger))

		slot19.onLongPressed:RemoveAllListeners()

		if slot14_1 and slot0_1.contextData.tabIndex ~= slot0_0.TabIndex.Adjustment then
			slot20 = slot19.onLongPressed

			slot20:AddListener(function ()
				slot0_1:onCancelSupport(true)
				slot0_1:emit(LevelMediator2.ON_SUPPORT_SHIPINFO, {
					shipId = slot14_1.id,
					shipVOs = slot18_1,
					chapter = slot0_1.chapter
				})
			end)
		end

		slot20 = GetOrAddComponent(slot17_1, "EventTriggerListener")

		slot20:RemovePointClickFunc()
		slot20:AddPointClickFunc(function (slot0, slot1)
			if slot0 ~= slot17_1.gameObject then
				return
			end

			if slot0_1.isDraging then
				return
			end

			slot0_1:onCancelSupport()
			slot0_1:emit(LevelMediator2.ON_SUPPORT_OPEN_DECK, {
				shipType = slot15_1,
				fleet = slot5_1,
				chapter = slot0_1.chapter,
				shipVO = slot14_1
			})
		end)
		slot20:RemoveBeginDragFunc()
		slot20:RemoveDragFunc()
		slot20:RemoveDragEndFunc()
	end

	if (slot8 == true or slot9 == 3) and slot7 ~= 3 then
		return true
	else
		return false
	end
end

slot0_0.updateSpecialOperationTickets = function(slot0, slot1)
	slot0.spOPTicketItems = slot1 or {}
end

slot0_0.getLegalSPBuffList = function(slot0)
	slot1 = slot0.chapter

	return _.map(slot1:GetSpItems(), function (slot0)
		return Chapter.GetSPBuffByItem(slot0:GetConfigID())
	end)
end

slot0_0.initSPOPView = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot8, slot10
	slot0_1.spPanel = slot0_1.btnSp:Find("sp_panel")
	slot0_1.spItem = slot0_1.btnSp:Find("item")
	slot0_1.spDesc = slot0_1.btnSp:Find("desc")
	slot0_1.spCheckBox = slot0_1.btnSp:Find("checkbox")
	slot0_1.spCheckMark = slot0_1.spCheckBox:Find("mark")
	slot0_1.spTpl = slot0_1.spPanel:Find("sp_tpl")
	slot0_1.spContainer = slot0_1.spPanel:Find("sp_container")
	slot0_1.spItemEmptyBlock = slot0_1.btnSp:Find("empty_block")

	setText(slot0_1.spItemEmptyBlock, i18n("levelScene_select_noitem"))
	removeAllChildren(slot0_1.spContainer)

	slot1 = slot0_1:getLegalSPBuffList()
	slot2 = slot0_1.chapter:GetActiveSPItemID()

	slot0_1:setSPBtnFormByBuffCount()

	if #slot1 == 0 then
		slot0_1:clearSPBuff()
	elseif #slot1 == 1 then
		local slot6_1, slot7_1
		slot4 = pg.benefit_buff_template[slot1[1]]
		slot5 = ActivityBuff.GetBenefitCondition(slot4.benefit_condition)

		assert(slot5[1] == "item")

		slot6_1 = slot5[2]

		slot0_1:setTicketInfo(slot0_1.btnSp, slot6_1)
		setText(slot0_1.spDesc, slot4.desc)
		onButton(slot0_1, slot0_1.btnSp:Find("item"), function ()
			slot0_1:emit(BaseUI.ON_ITEM, slot6_1)
		end)
		onButton(slot0_1, slot0_1.btnSp, function ()
			local slot0
			slot0 = Chapter.GetSPOperationItemCacheKey(slot0_1.chapter.id)

			if slot0_1.spCheckMark.gameObject.activeSelf then
				PlayerPrefs.SetInt(slot0, 0)
				slot0_1:clearSPBuff()
			else
				slot0_1.spItemID = slot6_1

				PlayerPrefs.SetInt(slot0, slot0_1.spItemID)
				pg.TipsMgr.GetInstance():ShowTips(i18n("levelScene_select_sp"))
				setActive(slot0_1.spCheckMark, true)
			end
		end)
		setActive(slot0_1.spCheckMark, slot2 == 0)

		slot7_1 = triggerButton

		slot7_1(slot0_1.btnSp)
	elseif #slot1 > 1 then
		slot6 = "levelScene_select_SP_OP"

		setText(slot0_1.spDesc, i18n(slot6))

		for slot6, slot7_1 in ipairs(slot1) do
			slot8 = ActivityBuff.GetBenefitCondition(slot7_1.benefit_condition)

			assert(slot8[1] == "item")

			slot10 = cloneTplTo(slot0_1.spTpl, slot0_1.spContainer)

			setText(slot10:Find("desc"), slot7_1.desc)
			slot0_1:setTicketInfo(slot10, slot8[2])
			setActive(slot10:Find("block"), false)
			onButton(slot0_1, slot10, function ()
				slot0_1:setSPBuffSelected(slot7_1.id)
				setActive(slot0_1.spPanel, false)
			end)
		end

		onButton(slot0_1, slot0_1.btnSp, function ()
			if slot0_1.spPanel.gameObject.activeSelf then
				slot0_1:clearSPBuff()
				PlayerPrefs.SetInt(Chapter.GetSPOperationItemCacheKey(slot0_1.chapter.id), 0)
				setActive(slot0_1.spPanel, false)
			else
				setActive(slot0_1.spPanel, true)
				setActive(slot0_1.btnSp:Find("item"), false)
				setText(slot0_1.spDesc, i18n("levelScene_unselect_SP_OP"))
			end
		end)

		if slot2 ~= 0 then
			slot3 = nil

			for slot7, slot8 in ipairs(slot1) do
				if slot8.id == Chapter.GetSPBuffByItem(slot2) then
					slot3 = true

					break
				end
			end

			if slot3 then
				slot0_1:setSPBuffSelected(Chapter.GetSPBuffByItem(slot2))
			else
				slot0_1:clearSPBuff()
			end
		else
			slot0_1:clearSPBuff()
		end
	end

	setActive(slot0_1.spPanel, false)
end

slot0_0.setSPBuffSelected = function(slot0, slot1)
	local slot2, slot3
	slot2 = pg.benefit_buff_template[slot1]
	slot3 = ActivityBuff.GetBenefitCondition(slot2.benefit_condition)

	assert(slot3[1] == "item")

	slot0.spItemID = slot3[2]

	slot0:setTicketInfo(slot0.btnSp, slot0.spItemID)
	setText(slot0.spDesc, slot2.desc)
	PlayerPrefs.SetInt(Chapter.GetSPOperationItemCacheKey(slot0.chapter.id), slot0.spItemID)
end

slot0_0.clearSPBuff = function(slot0)
	local slot1
	slot1 = slot0:getLegalSPBuffList()
	slot0.spItemID = nil

	slot0:setSPBtnFormByBuffCount()

	if #slot1 == 0 then
		setActive(slot0.btnSp:Find("item"), false)
	elseif #slot1 == 1 then
		setActive(slot0.btnSp:Find("item"), true)
		setActive(slot0.spCheckMark, false)
	elseif #slot1 > 1 then
		setActive(slot0.btnSp:Find("item"), false)
		setText(slot0.spDesc, i18n("levelScene_select_SP_OP"))
	end
end

slot0_0.setSPBtnFormByBuffCount = function(slot0)
	local slot1
	slot1 = slot0:getLegalSPBuffList()

	if #slot1 == 0 then
		setActive(slot0.spItemEmptyBlock, true)
		setActive(slot0.spDesc, false)
		setActive(slot0.spCheckBox, false)
		setActive(slot0.btnSp:Find("add"), false)
	elseif #slot1 == 1 then
		setActive(slot0.spItemEmptyBlock, false)
		setActive(slot0.spDesc, true)
		setActive(slot0.spCheckBox, true)
		setActive(slot0.btnSp:Find("add"), false)
	elseif #slot1 > 1 then
		setActive(slot0.spItemEmptyBlock, false)
		setActive(slot0.spDesc, true)
		setActive(slot0.spCheckBox, false)
		setActive(slot0.btnSp:Find("add"), true)
	end
end

slot0_0.setTicketInfo = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil
	slot2 = tonumber(slot2)

	for slot7, slot8 in ipairs(slot0.spOPTicketItems) do
		if slot2 == slot8.configId then
			slot3 = slot8

			break
		end
	end

	if slot3 then
		setText(slot1:Find("item/count"), slot3.count)
		GetImageSpriteFromAtlasAsync(slot3:getConfig("icon"), "", slot1:Find("item/icon"))
	else
		setText(slot1:Find("item/count"), 0)
		GetImageSpriteFromAtlasAsync(Drop.New({
			type = DROP_TYPE_ITEM,
			id = slot2
		}):getIcon(), "", slot1:Find("item/icon"))
	end

	setActive(slot1:Find("item"), true)
end

slot0_0.getSPItem = function(slot0)
	return slot0.spItemID
end

slot0_0.SetDuty = function(slot0, slot1, slot2)
	if not slot2 or not slot0.duties then
		return
	end

	if slot0.duties[slot1] == slot2 then
		return
	end

	slot0.duties[slot1] = slot2
	slot0.duties[3 - slot1] = nil

	slot0:RefreshDutyBar()
end

slot0_0.UpdateDuties = function(slot0)
	local slot1, slot2, slot3, slot4
	if not slot0.dutyTabEnabled then
		return
	end

	slot1 = 0
	slot2 = 0

	for slot6 = 1, 2 do
		if not slot0:IsListOfFleetEmpty(slot6) then
			slot1 = slot1 + 1
			slot2 = slot6
		end
	end

	if slot1 == 0 then
		table.clear(slot0.duties)
	elseif slot1 == 1 then
		slot0.duties[slot2] = ChapterFleet.DUTY_KILLALL
		slot0.duties[3 - slot2] = nil
	elseif slot1 == 2 then
		if slot0.duties[1] then
			slot3 = slot0.duties[1]
			slot0.duties[2] = slot3 < 3 and 3 - slot3 or 7 - slot3
		elseif slot0.duties[2] then
			slot3 = slot0.duties[2]
			slot0.duties[1] = slot3 < 3 and 3 - slot3 or 7 - slot3
		else
			slot0.duties[1] = ChapterFleet.DUTY_CLEANPATH
			slot0.duties[2] = ChapterFleet.DUTY_KILLBOSS
		end
	end

	if slot2 ~= 0 then
		slot3 = "lastFleetDuty_" .. (slot0.chapter.id or 0)
		slot4 = 0
		slot5 = 8

		for slot9, slot10 in ipairs({
			slot2,
			slot0.duties[slot2]
		}) do
			slot4 = slot4 + bit.lshift(slot10, slot5 * (slot9 - 1))
		end

		PlayerPrefs.SetInt(slot3, slot4)
		PlayerPrefs.Save()
	end
end

slot0_0.RefreshDutyBar = function(slot0)
	slot0:UpdateDuties()
	slot0:UpdateDutyBar()
end

slot0_0.UpdateDutyBar = function(slot0)
	local slot1, slot3
	slot1 = slot0.contextData.tabIndex == slot0_0.TabIndex.Duty

	for slot5 = 1, 2 do
		setActive(slot0._tf:Find(string.format("panel/ShipList/fleet/%d/DutySelect", slot5)), slot1 and slot0.duties[slot5] ~= nil)
	end

	setActive(slot0._tf:Find("panel/ShipList/sub/1/DutySelect"), slot1 and not slot0:IsListOfFleetEmpty(3))

	if not slot1 then
		return
	end

	for slot6, slot7 in pairs(slot0.duties) do
		for slot11 = 1, 4 do
			setActive(slot0.dutyItems[slot6][slot11]:Find("Checkmark"), slot11 == slot7)
		end
	end

	slot3 = ys.Battle.BattleState.IsAutoSubActive()

	for slot7 = 1, 2 do
		setActive(slot0.dutyItems[3][slot7]:Find("Checkmark"), slot7 == 1 == slot3)
	end
end

slot0_0.GetOrderedDuties = function(slot0)
	local slot1
	if not slot0.duties then
		return
	end

	slot0:UpdateDuties()

	slot1 = {}
	slot2 = 1

	for slot6 = 1, 2 do
		if slot0.duties[slot6] then
			slot1[slot2] = slot0.duties[slot6]
			slot2 = slot2 + 1
		end
	end

	return slot1
end

slot0_0.SetAutoSub = function(slot0, slot1)
	slot1 = tobool(slot1)

	if slot1 == ys.Battle.BattleState.IsAutoSubActive() then
		return
	end

	if not AutoBotCommand.autoBotSatisfied() then
		return
	end

	pg.m02:sendNotification(GAME.AUTO_SUB, {
		isActiveSub = not slot1
	})
	slot0:UpdateDutyBar()
end

slot0_0.GetValidFleets = function(slot0, slot1)
	local slot2, slot3, slot4, slot9, slot10
	if slot0.mode == slot2_0.SELECT then
		slot2 = {}
		slot3 = slot1 and {
			slot1
		}
		slot3 = slot3 or {
			FleetType.Normal,
			FleetType.Submarine
		}

		for slot7, slot8 in ipairs(slot3) do
			for slot13, slot14 in ipairs(slot0.selectIds[slot8]) do
				if slot14 > 0 then
					table.insert(slot2, slot0.fleets[slot14])
				end
			end
		end

		return slot2
	elseif slot0.mode == slot2_0.EDIT then
		slot2 = {}
		slot3, slot4 = nil

		if slot1 == FleetType.Normal then
			slot3 = 1
			slot4 = 2
		elseif slot1 == FleetType.Submarine then
			slot3 = 3
			slot4 = 3
		elseif not slot1 then
			slot3 = 1
			slot4 = 3
		end

		for slot8 = slot3, slot4 do
			slot9 = slot0.eliteFleetList[slot8]

			if #slot9 > 0 then
				slot10 = {}

				for slot14, slot15 in pairs(slot0.eliteCommanderList[slot8]) do
					table.insert(slot10, {
						pos = slot14,
						id = slot15
					})
				end

				table.insert(slot2, TypedFleet.New({
					ship_list = slot9,
					commanders = slot10,
					fleetType = FleetType.Normal
				}))
			end
		end

		return slot2
	end
end

slot0_0.IsListOfFleetEmpty = function(slot0, slot1)
	local slot2
	if slot1 > 0 and slot1 < 3 and slot0:getLimitNums(FleetType.Normal) < slot1 then
		return true
	elseif slot1 == 3 and slot0:getLimitNums(FleetType.Submarine) < slot1 - 2 then
		return true
	end

	if slot0.mode == slot2_0.SELECT then
		slot2 = nil

		if slot1 > 0 and slot1 < 3 then
			slot2 = slot0.selectIds[FleetType.Normal][slot1] or 0
		elseif slot1 == 3 then
			slot2 = slot0.selectIds[FleetType.Submarine][slot1 - 2] or 0
		end

		return slot2 == 0
	elseif slot0.mode == slot2_0.EDIT then
		return #slot0.eliteFleetList[slot1] == 0
	end
end

slot0_0.GetListFleets = function(slot0)
	local slot1, slot2, slot3, slot4, slot9, slot10, slot11, slot12, slot13
	slot1 = {}
	slot2 = slot0:getLimitNums(FleetType.Normal)
	slot3 = slot0:getLimitNums(FleetType.Submarine)

	if slot0.mode == slot2_0.SELECT then
		slot4 = slot0.selectIds[FleetType.Normal]

		for slot8 = 1, slot2 do
			slot9 = slot4[slot8]
			slot9 = slot9 or 0
			slot1[slot8] = slot9 > 0 and slot0.fleets[slot9] or nil
		end

		slot4 = slot0.selectIds[FleetType.Submarine]

		for slot8 = 1, slot3 do
			slot9 = slot4[slot8]
			slot9 = slot9 or 0
			slot1[slot8 + slot2] = slot9 > 0 and slot0.fleets[slot9] or nil
		end
	elseif slot0.mode == slot2_0.EDIT then
		slot4 = {}

		for slot8 = 1, slot2 do
			table.insert(slot4, slot8)
		end

		for slot8 = 1, slot3 do
			table.insert(slot4, slot8 + 2)
		end

		for slot8 = 1, #slot4 do
			slot9 = slot4[slot8]
			slot10 = nil
			slot11 = slot0.eliteFleetList[slot9]

			if #slot11 > 0 then
				slot12 = slot9 > 2 and FleetType.Submarine or FleetType.Normal
				slot13 = {}

				for slot17, slot18 in pairs(slot0.eliteCommanderList[slot9]) do
					table.insert(slot13, {
						pos = slot17,
						id = slot18
					})
				end

				slot10 = TypedFleet.New({
					ship_list = slot11,
					commanders = slot13,
					fleetType = slot12
				})
			end

			slot1[slot8] = slot10
		end
	end

	return slot1
end

slot0_0.IsSelectMode = function(slot0)
	return slot0.mode == slot2_0.SELECT
end

slot0_0.SwitchDisplayMode = function(slot0)
	local slot1, slot2, slot3
	slot1 = slot0.displayMode == slot3_0.ADDITION_SUPPORT

	setActive(slot0._tf:Find("panel/ShipList/Line"), not slot1)
	setActive(slot0._tf:Find("panel/ShipList/support"), slot1)

	slot2 = slot0._tf:Find("panel/ShipList"):GetComponent(typeof(VerticalLayoutGroup))
	slot3 = slot2.padding
	slot3.top = slot1 and 9 or 20
	slot3.bottom = slot1 and 14 or 25
	slot2.padding = slot3
	slot2.spacing = slot1 and 13 or 20
end

slot0_0.sortTeamLimitation = function(slot0)
	slot0 = Clone(slot0)

	table.sort(slot0, function (slot0, slot1)
		local slot2, slot3
		slot2 = type(slot0)
		slot3 = type(slot1)

		if slot2 == slot3 then
			return slot3 < slot2
		elseif slot1 == 0 or slot3 == "string" and slot0 ~= 0 then
			return true
		else
			return false
		end
	end)

	return slot0
end

return slot0_0
