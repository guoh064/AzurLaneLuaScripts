local slot0_0, slot1_0, slot2_0
slot0_0 = class("ChapterPreCombatLayer", import("..base.BaseUI"))
slot1_0 = import("..ship.FormationUI")
slot2_0 = {
	[99.0] = true
}
slot0_0.optionsPath = {
	"adapt/top/option"
}

slot0_0.getUIName = function(slot0)
	return "ChapterPreCombatUI"
end

slot0_0.ResUISettings = function(slot0)
	return true
end

slot0_0.getResource = function(slot0)
	return table.insertto(ResList.ChapterPreCombatLayerResConst.GetConstResource(), slot0_0.super.getResource(slot0))
end

slot0_0.downloadChapterPreCombatRes = function(slot0_1, slot1_1, slot2_1)
	SplitPackConst.DownloadByLuaArr(ResList.ChapterPreCombatLayerResConst.GetResource(slot1_1), function ()
		if slot0_1.exited or slot0_1.chapter ~= slot1_1 then
			return
		end

		slot2_1()
	end)
end

slot0_0.init = function(slot0)
	local slot1
	slot0._startBtn = slot0.rtAdapt:Find("right/start")
	slot0._popup = slot0.rtAdapt:Find("right/popup")
	slot0._costText = slot0.rtAdapt:Find("right/popup/Text")
	slot0._costTip = slot0.rtAdapt:Find("right/popup/tip")
	slot0._extraCostBuffIcon = slot0.rtAdapt:Find("right/operation_buff_icon")
	slot0._backBtn = slot0.rtAdapt:Find("top/back_btn")
	slot0._moveLayer = slot0._tf:Find("moveLayer")
	slot1 = slot0.rtAdapt:Find("middle")
	slot0._mainGS = slot1:Find("gear_score/main/Text")
	slot0._vanguardGS = slot1:Find("gear_score/vanguard/Text")

	setText(slot0._mainGS, 0)
	setText(slot0._vanguardGS, 0)

	slot0._gridTFs = {
		vanguard = {},
		main = {}
	}
	slot0._gridFrame = slot1:Find("mask/GridFrame")

	for slot5 = 1, 3 do
		slot0._gridTFs[TeamType.Vanguard][slot5] = slot0._gridFrame:Find("vanguard_" .. slot5)
		slot0._gridTFs[TeamType.Main][slot5] = slot0._gridFrame:Find("main_" .. slot5)
	end

	slot0._heroContainer = slot1:Find("HeroContainer")
	slot0._strategy = slot1:Find("strategy")

	setActive(slot0._strategy, true)

	slot0._spoilsContainer = slot0.rtAdapt:Find("right/infomation/spoils/items/items_container")
	slot0._goals = slot0.rtAdapt:Find("right/infomation/goal")
	slot0._item = slot0:getTpl("right/infomation/spoils/items/item_tpl", slot0.rtAdapt)
	slot0._heroInfo = slot0:getTpl("heroInfo")
	slot0._starTpl = slot0:getTpl("star_tpl")
	slot0._middle = slot0.rtAdapt:Find("middle")
	slot2 = slot0.rtAdapt
	slot0._right = slot2:Find("right")
	slot0._formationLogic = BaseFormation.New(slot0._tf, slot0._heroContainer, slot0._heroInfo, slot0._gridTFs)

	setmetatable({
		Shift = function (slot0, slot1, slot2)
		end
	}, slot0._formationLogic)
	setText(slot0.rtAdapt:Find("middle/gear_score/vanguard/line/Image/Text1"), i18n("pre_combat_vanguard"))
	setText(slot0.rtAdapt:Find("middle/gear_score/main/line/Image/Text1"), i18n("pre_combat_main"))

	slot0._fleet = slot0.rtAdapt:Find("middle/fleet")

	setText(slot0._fleet:Find("title_bg/Text"), i18n("pre_combat_team"))

	slot0._ship_tpl = slot0._fleet:Find("shiptpl")
	slot0._empty_tpl = slot0._fleet:Find("emptytpl")

	setActive(slot0._ship_tpl, false)
	setActive(slot0._empty_tpl, false)

	slot0._autoToggle = slot0.rtAdapt:Find("middle/auto_toggle")
	slot0._autoSubToggle = slot0.rtAdapt:Find("middle/sub_toggle_container/sub_toggle")
	slot0.topPanel = slot0.rtAdapt:Find("top")
	slot0.strategyInfo = slot0._tf:Find("strategy_info")

	setActive(slot0.strategyInfo, false)

	slot0._operaionBuffTips = slot0._extraCostBuffIcon:Find("popup")

	setAnchoredPosition(slot0._middle, {
		x = -840
	})
	setAnchoredPosition(slot0._right, {
		x = 470
	})
	slot0:Register()
end

slot0_0.uiStartAnimating = function(slot0)
	setAnchoredPosition(slot0.topPanel, {
		y = 100
	})

	slot1 = 0
	slot2 = 0.3

	shiftPanel(slot0._middle, 0, nil, slot2, slot1, true, true)
	shiftPanel(slot0._right, 0, nil, slot2, slot1, true, true, nil)
	shiftPanel(slot0.topPanel, nil, 0, slot2, slot1, true, true, nil, nil)
end

slot0_0.uiExitAnimating = function(slot0)
	slot1 = 0
	slot2 = 0.3

	shiftPanel(slot0._middle, -840, nil, slot2, slot1, true, true)
	shiftPanel(slot0._right, 470, nil, slot2, slot1, true, true)
	shiftPanel(slot0.topPanel, nil, slot0.topPanel.rect.height, slot2, slot1, true, true, nil, nil)
end

slot0_0.didEnter = function(slot0_1)
	local slot1, slot3
	onButton(slot0_1, slot0_1._backBtn, function ()
		local slot1
		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false
		slot1 = slot0_1

		slot1:uiExitAnimating()
		LeanTween.delayedCall(0.3, System.Action(function ()
			slot0_1:emit(slot0_0.ON_CLOSE)
		end))
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._startBtn, function ()
		slot0_1:emit(ChapterPreCombatMediator.ON_START)
	end, SFX_UI_WEIGHANCHOR)
	onToggle(slot0_1, slot0_1._autoToggle, function (slot0)
		slot0_1:emit(ChapterPreCombatMediator.ON_AUTO, {
			isOn = not slot0,
			toggle = slot0_1._autoToggle
		})

		if slot0 and slot0_1.subUseable == true then
			setActive(slot0_1._autoSubToggle, true)
			onToggle(slot0_1, slot0_1._autoSubToggle, function (slot0)
				slot0_1:emit(ChapterPreCombatMediator.ON_SUB_AUTO, {
					isOn = not slot0,
					toggle = slot0_1._autoSubToggle
				})
			end, SFX_PANEL, SFX_PANEL)
			triggerToggle(slot0_1._autoSubToggle, ys.Battle.BattleState.IsAutoSubActive())
		else
			setActive(slot0_1._autoSubToggle, false)
		end
	end, SFX_PANEL, SFX_PANEL)

	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1._tf)
	onNextTick(function ()
		if slot0_1.exited then
			return
		end

		triggerToggle(slot0_1._autoToggle, ys.Battle.BattleState.IsAutoBotActive())
	end)
	setAnchoredPosition(slot0_1.topPanel, {
		y = slot0_1.topPanel.rect.height
	})
	onNextTick(function ()
		slot0_1:uiStartAnimating()
	end)

	slot3 = slot0_1.rtAdapt

	onButton(slot0_1, slot3:Find("middle/gear_score/vanguard/SonarTip"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.fleet_antisub_range_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._costTip, function ()
		local slot0, slot2, slot3, slot4, slot5
		slot0 = slot0_1.chapter.fleet
		slot2, slot3, slot4 = slot0_1.chapter:isOverFleetCost(slot0, slot0_1.chapter:getStageId(slot0.line.row, slot0.line.column))
		slot5 = pg.MsgboxMgr.GetInstance()

		slot5:ShowMsgBox({
			hideNo = true,
			content = i18n("use_oil_limit_help", slot4, slot3)
		})
	end)
end

slot0_0.Register = function(slot0_1)
	local slot1
	slot1 = slot0_1._formationLogic

	slot1:AddHeroInfoModify(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot14, slot15, slot17, slot18
		setAnchoredPosition(slot0, {
			x = 0,
			y = 0
		})
		SetActive(slot0, true)

		slot0.name = "info"
		slot3 = slot0:Find("info")
		slot4 = slot3:Find("stars")
		slot5 = slot1:getEnergy() <= Ship.ENERGY_MID
		slot6 = slot3:Find("energy")

		if slot5 then
			slot7, slot8 = slot1:getEnergyPrint()
			slot9 = GetSpriteFromAtlas("energy", slot7)

			if not slot9 then
				warning("找不到疲劳")
			end

			setImageSprite(slot6, slot9)
		end

		setActive(slot6, slot5)

		slot7 = slot1:getStar()

		for slot11 = 1, slot7 do
			cloneTplTo(slot0_1._starTpl, slot4)
		end

		slot8 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot8 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(slot3:Find("type"), slot8, true)
		setText(slot3:Find("frame/lv_contain/lv"), slot1.level)

		slot9 = slot3:Find("blood")
		slot10 = slot9:Find("fillarea/green")
		slot11 = slot9:Find("fillarea/red")

		setActive(slot10, ChapterConst.HpGreen <= slot1.hpRant)
		setActive(slot11, slot1.hpRant < ChapterConst.HpGreen)

		slot12 = slot1.hpRant
		slot12 = ChapterConst.HpGreen <= slot12 and slot10 or slot11
		slot12:GetComponent("Image").fillAmount = slot1.hpRant * 0.0001

		slot2:SetVisible(slot1.hpRant > 0)
		SetActive(slot0, slot1.hpRant > 0)

		slot14 = getProxy(ActivityProxy):getBuffShipList()[slot1:getGroupId()]
		slot15 = slot3:Find("expbuff")

		setActive(slot15, slot14 ~= nil)

		if slot14 then
			slot17 = slot14 % 100
			slot18 = tostring(slot14 / 100)

			if slot17 > 0 then
				slot18 = slot18 .. "." .. tostring(slot17)
			end

			setText(slot15:Find("text"), string.format("EXP +%s%%", slot18))
		end
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddShiftOnly(function (slot0)
		slot0_1:updateView(false)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddEndDrag(function ()
		slot0_1:emit(ChapterPreCombatMediator.ON_SWITCH_SHIP, slot0_1.chapter.fleet)
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddCheckRemove(function (slot0, slot1)
		slot0()
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddCheckSwitch(function (slot0, slot1, slot2, slot3, slot4)
		if slot3.ships[slot3:getTeamByName(slot4)[slot2]].hpRant == 0 then
			return
		end

		slot0()
	end)

	slot1 = slot0_1._formationLogic

	slot1:AddCheckBeginDrag(function (slot0, slot1, slot2)
		return slot0.hpRant > 0
	end)
end

slot0_0.setPlayerInfo = function(slot0, slot1)
end

slot0_0.updateChapter = function(slot0_1, slot1_1)
	slot0_1.chapter = slot1_1

	slot0_1:downloadChapterPreCombatRes(slot1_1, function ()
		slot0_1:updateChapterAfterDownload(slot1_1)
	end)
end

slot0_0.updateChapterAfterDownload = function(slot0, slot1)
	if slot0.chapter ~= slot1 then
		return
	end

	slot2 = slot0.chapter.fleet

	slot0._formationLogic:SetFleetVO(slot2)
	slot0._formationLogic:SetShipVOs(slot2.ships)
	slot0:updateView(true)
end

slot0_0.setSubFlag = function(slot0, slot1)
	slot0.subUseable = slot1 or false
end

slot0_0.updateView = function(slot0, slot1)
	slot0._formationLogic:ResetGrid(TeamType.Vanguard, true)
	slot0._formationLogic:ResetGrid(TeamType.Main, true)
	SetActive(slot0._gridTFs[TeamType.Main][1]:Find("flag"), true)

	if slot1 then
		slot2 = slot0.chapter.fleet

		slot0:updateStageView(slot0.chapter:getStageId(slot2.line.row, slot2.line.column))
		slot0._formationLogic:LoadAllCharacter()
	else
		slot0._formationLogic:SetAllCharacterPos()
	end

	slot0:updateBattleFleetView()
	slot0:updateStrategyIcon()
	slot0:displayFleetInfo()
end

slot0_0.updateStageView = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot6_1
	slot2 = pg.expedition_data_template[slot1]

	assert(slot2, "expedition_data_template not exist: " .. slot1)

	slot3 = slot2.limit_type
	slot4 = slot2.time_limit
	slot5 = slot2.sink_limit
	slot6_1 = Clone(slot2.award_display)
	slot7 = checkExist(pg.expedition_activity_template[slot1], {
		"pt_drop_display"
	})

	if slot7 and type(slot7) == "table" then
		slot8 = getProxy(ActivityProxy)

		for slot12 = #slot7, 1, -1 do
			slot13, slot14, slot15, slot16 = unpack(slot7[slot12])
			slot17 = slot8:getActivityById(slot13)

			if slot17 and not slot17:isEnd() then
				if slot14 == DROP_TYPE_RESOURCE then
					table.insert(slot6_1, 1, {
						DROP_TYPE_ITEM,
						id2ItemId(slot15)
					})
				else
					table.insert(slot6_1, 1, {
						slot14,
						slot15
					})
				end
			end
		end
	end

	slot8 = UIItemList.New(slot0_1._spoilsContainer, slot0_1._item)

	slot8:make(function (slot0, slot1, slot2)
		local slot3, slot4_2, slot5_2
		slot3 = slot2
		slot4_2 = slot6_1[slot1 + 1]
		slot5_2 = {
			type = slot4_2[1],
			id = slot4_2[2]
		}

		updateDrop(slot3, slot5_2)
		onButton(slot0_1, slot3, function ()
			local slot0_3
			slot0_3 = Item.getConfigData(slot4_2[2])

			if slot0_3 and slot2_0[slot0_3.type] then
				slot0_1:emit(ChapterPreCombatMediator.GET_CHAPTER_DROP_SHIP_LIST, slot0_1.chapter.id, function (slot0)
					local slot2, slot8, slot9
					slot2 = {}

					for slot6, slot7 in ipairs(slot0_3.display_icon) do
						slot8 = slot7[1]
						slot9 = slot7[2]
						slot2[#slot2 + 1] = {
							type = slot8,
							id = slot9,
							anonymous = slot8 == DROP_TYPE_SHIP and not table.contains(slot0, slot9)
						}
					end

					slot0_1:emit(slot0_0.ON_DROP_LIST, {
						item2Row = true,
						itemList = slot2,
						content = slot0_3.display
					})
				end)
			else
				slot0_1:emit(slot0_0.ON_DROP, slot5_2)
			end
		end, SFX_PANEL)
	end)
	slot8:align(math.min(#slot6_1, 6))

	slot9 = function(slot0, slot1)
		if type(slot0) == "table" then
			setActive(slot1, true)
			setWidgetText(slot1, i18n(PreCombatLayer.ObjectiveList[slot0[1]], slot0[2]))
		else
			setActive(slot1, false)
		end
	end

	slot10 = {
		slot0_1._goals:Find("goal_tpl"),
		slot0_1._goals:Find("goal_sink")
	}
	slot11 = slot0_1._goals
	slot10[MULTRES] = slot11:Find("goal_time")
	slot12 = 1

	for slot16, slot17 in ipairs({
		slot2.objective_1,
		slot2.objective_2,
		slot2.objective_3
	}) do
		if type(slot17) ~= "string" then
			slot9(slot17, slot10[slot12])

			slot12 = slot12 + 1
		end
	end

	for slot16 = slot12, #slot10 do
		slot9("", slot10[slot16])
	end
end

slot0_0.updateBattleFleetView = function(slot0_1)
	local slot1, slot2
	slot1 = function(slot0, slot1)
		local slot6, slot7, slot8, slot9, slot10, slot11
		removeAllChildren(slot0)

		for slot5 = 1, 3 do
			if slot1[slot5] then
				slot6 = cloneTplTo(slot0_1._ship_tpl, slot0)

				updateShip(slot6, slot1[slot5])

				slot7 = slot1[slot5].hpRant
				slot8 = slot6:Find("blood")
				slot9 = slot6:Find("blood/fillarea/green")
				slot10 = slot6:Find("blood/fillarea/red")

				setActive(slot9, ChapterConst.HpGreen <= slot7)
				setActive(slot10, slot7 < ChapterConst.HpGreen)

				slot11 = ChapterConst.HpGreen
				slot11 = slot11 <= slot7 and slot9 or slot10
				slot11:GetComponent("Image").fillAmount = slot7 * 0.0001

				setActive(slot6:Find("broken"), slot7 == 0)
			end
		end
	end

	slot2 = slot0_1.chapter.fleet

	slot1(slot0_1._fleet:Find("main"), slot2:getShipsByTeam(TeamType.Main, true))
	slot1(slot0_1._fleet:Find("vanguard"), slot2:getShipsByTeam(TeamType.Vanguard, true))
end

slot0_0.displayFleetInfo = function(slot0)
	local slot1, slot2, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot3_1
	slot1 = slot0.chapter.fleet
	slot2 = slot0.chapter
	slot2 = slot2:getStageId(slot1.line.row, slot1.line.column)
	slot3_1 = slot1:getCommanders()
	slot4 = _.reduce(slot1:getShipsByTeam(TeamType.Vanguard, false), 0, function (slot0, slot1)
		return slot0 + slot1:getShipCombatPower(slot3_1)
	end)
	slot5 = _.reduce(slot1:getShipsByTeam(TeamType.Main, false), 0, function (slot0, slot1)
		return slot0 + slot1:getShipCombatPower(slot3_1)
	end)
	slot6 = 0
	slot9 = slot0.chapter
	slot10 = slot9
	slot11 = slot1

	for slot10, slot11 in ipairs({
		slot9.getFleetCost(slot10, slot11, slot2)
	}) do
		slot6 = slot6 + slot11.oil
	end

	slot7 = slot0.chapter:isOverFleetCost(slot1, slot2)

	setActive(slot0._popup, true)
	setActive(slot0._costTip, slot7)
	setTextColor(slot0._costText, slot7 and Color(0.9803921568627451, 0.39215686274509803, 0.39215686274509803) or Color.white)
	slot1_0.tweenNumText(slot0._costText, slot6)
	slot1_0.tweenNumText(slot0._vanguardGS, slot4)
	slot1_0.tweenNumText(slot0._mainGS, slot5)

	slot8, slot9 = slot0.chapter:GetExtraCostRate()

	setActive(slot0._extraCostBuffIcon, #slot9 > 0)

	for slot13, slot14_1 in ipairs(slot9) do
		if slot14_1.benefit_type == Chapter.OPERATION_BUFF_TYPE_COST then
			setText(slot0._extraCostBuffIcon:Find("text_cost"), tonumber(slot14_1.benefit_effect) * 0.01 + 1)
		elseif slot14_1.benefit_type == Chapter.OPERATION_BUFF_TYPE_EXP then
			setText(slot0._extraCostBuffIcon:Find("text_reward"), tonumber(slot14_1.benefit_effect) * 0.01 + 1)
		elseif slot14_1.benefit_type == Chapter.OPERATION_BUFF_TYPE_DESC then
			onButton(slot0, slot0._extraCostBuffIcon, function ()
				local slot0, slot3
				slot0 = ActivityBuff.GetBenefitCondition(slot14_1.benefit_condition)

				assert(slot0[1] == "item")

				slot3 = pg.MsgboxMgr.GetInstance()

				slot3:ShowMsgBox({
					hideNo = true,
					type = MSGBOX_TYPE_SINGLE_ITEM,
					drop = {
						count = 1,
						type = DROP_TYPE_ITEM,
						id = slot0[2]
					},
					intro = pg.strategy_data_template[slot14_1.id].desc
				})
			end)
		end
	end

	slot10 = slot0.rtAdapt:Find("middle/gear_score/vanguard")
	slot12 = ChapterFleet.StaticTransformChapterFleet2Fleet(slot1):GetFleetSonarRange()

	setActive(slot10:Find("SonarActive"), slot12 > 0)
	setActive(slot10:Find("SonarInactive"), slot12 <= 0)

	if slot12 > 0 then
		setText(slot10:Find("SonarActive/Text"), math.floor(slot12))
	end
end

slot0_0.updateStrategyIcon = function(slot0_1)
	local slot4, slot5, slot9, slot11, slot2_1, slot6_1, slot7_1, slot10_1
	slot2_1 = _.detect(slot0_1.chapter.fleet:getStrategies(), function (slot0)
		return slot0.id == ChapterConst.StrategyRepair
	end)

	GetImageSpriteFromAtlasAsync("strategyicon/" .. pg.strategy_data_template[slot2_1.id].icon, "", slot0_1._strategy:Find("icon"))
	onButton(slot0_1, slot0_1._strategy, function ()
		slot0_1:displayStrategyInfo(slot2_1)
	end, SFX_PANEL)
	setText(slot0_1._strategy:Find("nums"), slot2_1.count)
	setActive(slot0_1._strategy:Find("mask"), slot2_1.count == 0)
	setActive(slot0_1._strategy:Find("selected"), false)

	slot4 = slot0_1.rtAdapt:Find("middle/formation_list")
	slot5 = slot4:Find("formation")

	setActive(slot5, false)

	slot6_1 = ChapterConst.StrategyForms
	slot7_1 = {}

	table.insert(slot7_1, {
		isNormalForm = true,
		id = slot0_1.chapter.fleet:getFormationStg()
	})

	slot9 = slot0_1.chapter.fleet:getOwnedSpecialForms()

	if #slot9 > 0 then
		slot10_1 = slot0_1.chapter.fleet:getStoredSpecialFormStg()
		slot11 = nil

		table.insert(slot7_1, {
			isSpecialFormSlot = true,
			id = slot10_1 ~= 0 and slot0_1.chapter.fleet:ownsSpecialFormTrigger(slot10_1) and slot10_1 or slot0_1.chapter.fleet:getUsableSpecialForms()[1] or slot9[1]
		})
	end

	slot10_1 = slot0_1.chapter.fleet:getActiveFormationStg()
	slot11 = UIItemList.New(slot4, slot5)

	slot11:make(function (slot0, slot1, slot2)
		local slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot7_1[slot1 + 1]
			slot4 = pg.strategy_data_template[slot3_2.id]

			if not slot4 then
				return
			end

			if slot4.type ~= ChapterConst.StgTypeForm and slot4.type ~= ChapterConst.StgTypeSpecialForm then
				return
			end

			GetImageSpriteFromAtlasAsync("strategyicon/" .. slot4.icon, "", slot2:Find("icon"))
			onButton(slot0_1, slot2, function ()
				local slot0, slot1, slot2, slot3
				slot0 = slot0_1.chapter.fleet
				slot1 = slot3_2.id == slot10_1

				if slot3_2.isNormalForm then
					slot2 = nil
					slot2 = (not slot1 or slot6_1[table.indexof(slot6_1, slot3_2.id) % #slot6_1 + 1]) and slot3_2.id
					slot3 = slot0:getNextStgUser(slot2)

					slot0_1:emit(ChapterPreCombatMediator.ON_OP, {
						type = ChapterConst.OpStrategy,
						id = slot3,
						arg1 = slot2
					})
				elseif slot3_2.isSpecialFormSlot then
					slot2 = slot0:getSpecialFormClickTarget(slot3_2.id, slot1)

					if slot2 == 0 then
						pg.TipsMgr.GetInstance():ShowTips(i18n("chapter_tip_change_special_ban"))

						return
					end

					slot3 = slot0:getNextStgUser(slot2)

					slot0_1:emit(ChapterPreCombatMediator.ON_OP, {
						type = ChapterConst.OpStrategy,
						id = slot3,
						arg1 = slot2
					})
				end
			end, SFX_PANEL)
			setText(slot2:Find("nums"), "")

			slot5 = slot0_1.chapter.fleet

			setActive(slot2:Find("selected"), slot3_2.id == slot10_1)

			if slot3_2.isSpecialFormSlot then
				setActive(slot2:Find("mask"), not slot5:canActivateSpecialForm(slot3_2.id))
			else
				setActive(slot2:Find("mask"), false)
			end
		end
	end)
	slot11:align(#slot7_1)
end

slot0_0.displayStrategyInfo = function(slot0_1, slot1_1)
	slot0_1.strategyPanel = slot0_1.strategyPanel or StrategyPanel.New(slot0_1.strategyInfo)

	slot0_1.strategyPanel:attach(slot0_1)
	slot0_1.strategyPanel:set(slot1_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.strategyPanel._tf)

	slot0_1.strategyPanel.onConfirm = function()
		local slot1, slot2, slot3
		slot1 = slot0_1.chapter.fleet
		slot2 = pg.strategy_data_template[slot1_1.id]

		if not slot1:canUseStrategy(slot1_1) then
			return
		end

		slot3 = slot1:getNextStgUser(slot1_1.id)

		slot0_1:emit(ChapterPreCombatMediator.ON_OP, {
			type = ChapterConst.OpStrategy,
			id = slot3,
			arg1 = slot1_1.id
		})
		slot0_1:hideStrategyInfo()
	end

	slot0_1.strategyPanel.onCancel = function()
		slot0_1:hideStrategyInfo()
	end
end

slot0_0.hideStrategyInfo = function(slot0)
	if slot0.strategyPanel then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.strategyPanel._tf)
		slot0.strategyPanel:detach()
	end
end

slot0_0.onBackPressed = function(slot0)
	if slot0.strategyPanel and slot0.strategyPanel._go and isActive(slot0.strategyPanel._go) then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		slot0:hideStrategyInfo()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(slot0._backBtn)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.strategyPanel and slot0.strategyPanel._go and isActive(slot0.strategyPanel._go) then
		slot0:hideStrategyInfo()
	end

	slot0._formationLogic:Destroy()

	slot0._formationLogic = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
