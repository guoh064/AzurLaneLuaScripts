local slot0_0
slot0_0 = class("FormationUI", import("..base.BaseUI"))
slot0_0.RADIUS = 60
slot0_0.LONGPRESS_Y = 30
slot0_0.INTERVAL = math.pi / 2 / 6
slot0_0.MAX_FLEET_NUM = 6
slot0_0.MAX_SHIPP_NUM = 5
slot0_0.TOGGLE_DETAIL = "_detailToggle"
slot0_0.TOGGLE_FORMATION = "_formationToggle"
slot0_0.BUFF_TYEP = {
	blue = "blue",
	pink = "pink",
	cyan = "cyan"
}
slot0_0.TeamNum = {
	"FIRST",
	"SECOND",
	"THIRD",
	"FOURTH",
	"FIFTH",
	"SIXTH"
}

slot0_0.getUIName = function(slot0)
	return "FormationUI"
end

slot0_0.preloadUIList = function(slot0)
	return {
		slot0:getUIName(),
		"CommanderFormationUI"
	}
end

slot0_0.getResource = function(slot0)
	return table.insertto({
		"shiptype",
		"energy",
		"shipframeb",
		"ui/proposeshipcard"
	}, slot0_0.super.getResource(slot0))
end

slot0_0.getFleetShipResList = function(slot0, slot1)
	local slot2_1, slot3_1
	slot2_1 = {}
	slot3_1 = slot0.shipVOs
	slot3_1 = slot3_1 or {}

	if slot1 then
		_.each(slot1:getShipIds(), function (slot0)
			local slot1, slot5, slot6
			slot1 = slot3_1[slot0]

			if slot1 then
				table.insertto(slot2_1, ResPathSupport.GetSpineCharListByPrefabName(slot1:getPrefab()))

				if pg.ship_skin_expression[slot1:getPrefab()] then
					table.insert(slot2_1, "paintingface/" .. slot1:getPrefab())
				end

				table.insertto(slot2_1, ResPathSupport.GetPaintingListByPaintingName(slot1:getPainting()))
				table.insert(slot2_1, string.format(ResPathSupport.ConstPath.BG.ShipCard, slot1:rarity2bgPrint()))

				slot5, slot6 = slot1:GetFrameAndEffect(true)

				table.insert(slot2_1, ResPathSupport.CombinePath(ResPathSupport.ConstPath.UI.Effect, slot6))
				_.each(slot1:getAttachmentPrefab(), function (slot0)
					local slot1, slot2
					slot1 = slot0.config
					slot2 = slot1 and slot1.orbit_ui

					if noEmptyStr(slot2) then
						table.insert(slot2_1, ys.Battle.BattleResourceManager.GetOrbitPath(slot2))
					end
				end)
			end
		end)
	end

	return slot2_1
end

slot0_0.setPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.setCommanderPrefabFleet = function(slot0, slot1)
	slot0.commanderPrefabFleets = slot1
end

slot0_0.init = function(slot0)
	local slot1, slot4
	slot0.eventTriggers = {}
	slot0.backBtn = slot0._blurLayer:Find("top/back_btn")
	slot0._bgFleet = slot0._adapt:Find("bg_fleet")
	slot0._bgSub = slot0._adapt:Find("bg_sub")
	slot0._bottomPanel = slot0._blurLayer:Find("bottom")
	slot0._detailToggle = slot0._bottomPanel:Find("toggle_list/detail_toggle")
	slot0._formationToggle = slot0._bottomPanel:Find("toggle_list/formation_toggle")
	slot0._nextPage = slot0._adapt:Find("nextPage")
	slot0._prevPage = slot0._adapt:Find("prevPage")
	slot0._starTpl = slot0._tf:Find("star_tpl")
	slot0._heroInfoTpl = slot0._tf:Find("heroInfo")
	slot1 = slot0._blurLayer
	slot0.topPanel = slot1:Find("top")
	slot0._gridTFs = {
		[TeamType.Vanguard] = {},
		[TeamType.Main] = {},
		[TeamType.Submarine] = {}
	}
	slot0._gridFrame = slot0._adapt:Find("GridFrame")

	for slot4 = 1, 3 do
		slot0._gridTFs[TeamType.Main][slot4] = slot0._gridFrame:Find("main_" .. slot4)
		slot0._gridTFs[TeamType.Vanguard][slot4] = slot0._gridFrame:Find("vanguard_" .. slot4)
		slot0._gridTFs[TeamType.Submarine][slot4] = slot0._gridFrame:Find("submarine_" .. slot4)
	end

	slot0._heroContainer = slot0._adapt:Find("HeroContainer")
	slot4 = slot0._heroInfoTpl
	slot0._formationLogic = BaseFormation.New(slot0._tf, slot0._heroContainer, slot4, slot0._gridTFs)
	slot0._fleetInfo = slot0._blurLayer:Find("fleet_info")
	slot0._fleetNumText = slot0._fleetInfo:Find("fleet_number")
	slot0._fleetNameText = slot0._fleetInfo:Find("fleet_name/Text")
	slot0._fleetNameEditBtn = slot0._fleetInfo:Find("edit_btn")
	slot0._renamePanel = slot0._tf:Find("changeName_panel")
	slot0._renameConfirmBtn = slot0._renamePanel:Find("frame/queren")
	slot0._renameCancelBtn = slot0._renamePanel:Find("frame/cancel")

	setLocalPosition(slot0._renamePanel, {
		z = -45
	})

	slot0._propertyFrame = slot0._blurLayer:Find("property_frame")
	slot0._cannonPower = slot0._propertyFrame:Find("cannon/Text")
	slot0._torpedoPower = slot0._propertyFrame:Find("torpedo/Text")
	slot0._AAPower = slot0._propertyFrame:Find("antiaircraft/Text")
	slot0._airPower = slot0._propertyFrame:Find("air/Text")
	slot0._airDominance = slot0._propertyFrame:Find("ac/Text")
	slot0._cost = slot0._propertyFrame:Find("cost/Text")
	slot0._mainGS = slot0._adapt:Find("gear_score/main")
	slot0._vanguardGS = slot0._adapt:Find("gear_score/vanguard")
	slot0._subGS = slot0._adapt:Find("gear_score/submarine")
	slot0._arrUpVan = slot0._vanguardGS:Find("up")
	slot0._arrDownVan = slot0._vanguardGS:Find("down")
	slot0._arrUpMain = slot0._mainGS:Find("up")
	slot0._arrDownMain = slot0._mainGS:Find("down")
	slot0._arrUpSub = slot0._subGS:Find("up")
	slot0._arrDownSub = slot0._subGS:Find("down")
	slot0._attrFrame = slot0._blurLayer:Find("attr_frame")
	slot0._cardTpl = slot0._tf:Find("RectShipCardTpl")
	slot0._cards = {
		[TeamType.Main] = {},
		[TeamType.Vanguard] = {},
		[TeamType.Submarine] = {}
	}

	setActive(slot0._attrFrame, false)
	setActive(slot0._cardTpl, false)

	slot0.btnRegular = slot0._bottomPanel:Find("fleet_select/regular")
	slot0._regularEnFllet = slot0.btnRegular:Find("fleet/enFleet")
	slot0._regularNum = slot0.btnRegular:Find("fleet/num")
	slot0._regualrCnFleet = slot0.btnRegular:Find("fleet/CnFleet")
	slot0.btnSub = slot0._bottomPanel:Find("fleet_select/sub")
	slot0._subEnFllet = slot0.btnSub:Find("fleet/enFleet")
	slot0._subNum = slot0.btnSub:Find("fleet/num")
	slot0._subCnFleet = slot0.btnSub:Find("fleet/CnFleet")
	slot0.fleetToggleMask = slot0._tf:Find("blur_panel/list_mask")
	slot0.fleetToggleList = slot0.fleetToggleMask:Find("list")
	slot0.fleetToggles = {}

	for slot4 = 1, slot0_0.MAX_FLEET_NUM do
		slot0.fleetToggles[slot4] = slot0.fleetToggleList:Find("item" .. slot4)
	end

	slot0._vanGSTxt = slot0._vanguardGS:Find("Text"):GetComponent("Text")
	slot0._mainGSTxt = slot0._mainGS:Find("Text"):GetComponent("Text")
	slot0._subGSTxt = slot0._subGS:Find("Text"):GetComponent("Text")
	slot0.prevMainGS = slot0.contextData.mainGS
	slot0.prevVanGS = slot0.contextData.vanGS
	slot0.prevSubGS = slot0.contextData.subGS
	slot0.mainGSInited = slot0.contextData.mainGS and true or false
	slot0.VanGSInited = slot0.contextData.vanGS and true or false
	slot0.SubGSInited = slot0.contextData.subGS and true or false
	slot0._vanGSTxt.text = slot0.prevVanGS or 0
	slot0._mainGSTxt.text = slot0.prevMainGS or 0
	slot0._subGSTxt.text = slot0.prevSubGS or 0
	slot0.commanderFormationPanel = CommanderFormationPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.index = {
		[FleetType.Normal] = 1,
		[FleetType.Submarine] = 1
	}

	setText(slot0._adapt:Find("gear_score/main/line/Image/text1"), i18n("pre_combat_main"))
	setText(slot0._adapt:Find("gear_score/vanguard/line/Image/text1"), i18n("pre_combat_vanguard"))
	setText(slot0._adapt:Find("gear_score/submarine/line/Image/text1"), i18n("pre_combat_submarine"))

	slot0.uiSuggestionBtn = slot0._tf:Find("blur_panel/suggestionBtn")

	setText(slot0.uiSuggestionBtn:Find("Text"), i18n("formation_suggestion"))
end

slot0_0.setShips = function(slot0, slot1)
	slot0.shipVOs = slot1

	slot0._formationLogic:SetShipVOs(slot0.shipVOs)
end

slot0_0.SetFleets = function(slot0, slot1)
	slot0._fleetVOs = _(slot1):chain():values():filter(function (slot0)
		return slot0:isRegularFleet()
	end):sort(function (slot0, slot1)
		return slot0.id < slot1.id
	end):value()

	if slot0._currentFleetVO then
		slot0._currentFleetVO = slot0:getFleetById(slot0._currentFleetVO.id)

		slot0._formationLogic:SetFleetVO(slot0._currentFleetVO)
	end
end

slot0_0.getFleetById = function(slot0, slot1_1)
	return _.detect(slot0._fleetVOs, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0_0.UpdateFleetView = function(slot0_1, slot1_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getFleetShipResList(slot0_1._currentFleetVO), function ()
		if slot0_1.exited then
			return
		end

		slot0_1:updateFleetViewAfterResDownload(slot1_1)
	end)
end

slot0_0.updateFleetViewAfterResDownload = function(slot0, slot1)
	slot0:displayFleetInfo()
	slot0:updateFleetBg()
	slot0._formationLogic:UpdateGridVisibility()
	slot0._formationLogic:ResetGrid(TeamType.Vanguard)
	slot0._formationLogic:ResetGrid(TeamType.Main)
	slot0._formationLogic:ResetGrid(TeamType.Submarine)
	slot0:resetFormationComponent()
	slot0:updateAttrFrame()
	slot0:updateFleetButton()

	if slot1 then
		slot0._formationLogic:LoadAllCharacter()
	else
		slot0._formationLogic:SetAllCharacterPos()
	end
end

slot0_0.updateFleetBg = function(slot0)
	local slot1
	slot1 = slot0._currentFleetVO:getFleetType()

	setActive(slot0._bgFleet, slot1 == FleetType.Normal)
	setActive(slot0._bgSub, slot1 == FleetType.Submarine)
end

slot0_0.updateFleetButton = function(slot0)
	local slot1, slot2
	slot1 = nil
	slot2 = slot0._currentFleetVO:getFleetType()
	slot0.index[slot2] = slot0._currentFleetVO:getIndex()
	slot1 = slot0.index[FleetType.Normal]

	setText(slot0._regularEnFllet, slot0_0.TeamNum[slot1] .. " FLEET")
	setText(slot0._regualrCnFleet, Fleet.DEFAULT_NAME[slot1])
	setText(slot0._regularNum, slot1)

	slot1 = slot0.index[FleetType.Submarine]

	setText(slot0._subEnFllet, slot0_0.TeamNum[slot1] .. " FLEET")
	setText(slot0._subCnFleet, Fleet.DEFAULT_NAME[slot1])
	setText(slot0._subNum, slot1)
	setActive(slot0.btnRegular:Find("on"), slot2 == FleetType.Normal)
	setActive(slot0.btnRegular:Find("off"), slot2 ~= FleetType.Normal)
	setActive(slot0.btnSub:Find("on"), slot2 == FleetType.Submarine)
	setActive(slot0.btnSub:Find("off"), slot2 ~= FleetType.Submarine)
end

slot0_0.SetFleetNameLabel = function(slot0)
	setText(slot0._fleetNameText, slot0.defaultFleetName(slot0._currentFleetVO))
end

slot0_0.ForceDropChar = function(slot0)
	slot0._formationLogic:ForceDropChar()

	if slot0._currentDragDelegate then
		slot0._forceDropCharacter = true

		LuaHelper.triggerEndDrag(slot0._currentDragDelegate)
	end
end

slot0_0.quickExitFunc = function(slot0_1)
	slot0_1:ForceDropChar()
	slot0_1:emit(FormationMediator.COMMIT_FLEET, function ()
		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

		slot0_1:emit(slot0_0.ON_HOME)
	end)
end

slot0_0.OnVisible = function(slot0)
	if slot0._currentFleetVO then
		slot0:UpdateFleetView(true)
	end
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	slot0_1.isOpenCommander = pg.SystemOpenMgr.GetInstance():isOpenSystem(slot0_1.player.level, "CommanderCatMediator") and not LOCK_COMMANDER
	slot1_1 = getProxy(ActivityProxy):getBuffShipList()

	slot0_1._formationLogic:AddHeroInfoModify(function (slot0, slot1)
		local slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot13
		slot2 = slot1:getConfigTable()
		slot3 = pg.ship_data_template[slot1.configId]
		slot4 = findTF(slot0, "info")
		slot5 = findTF(slot4, "stars")
		slot6 = findTF(slot4, "energy")
		slot7 = slot1:getStar()

		for slot11 = 1, slot7 do
			cloneTplTo(slot0_1._starTpl, slot5)
		end

		slot8 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot8 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(findTF(slot4, "type"), slot8, true)
		setText(findTF(slot4, "frame/lv_contain/lv"), slot1.level)

		if slot1.energy <= Ship.ENERGY_MID then
			setImageSprite(slot6, GetSpriteFromAtlas("energy", slot1:getEnergyPrint()))
			setActive(slot6, true)
		end

		slot9 = slot1_1[slot1:getGroupId()]
		slot10 = slot4:Find("expbuff")

		setActive(slot10, slot9 ~= nil)

		if slot9 then
			slot12 = slot9 % 100
			slot13 = tostring(slot9 / 100)

			if slot12 > 0 then
				slot13 = slot13 .. "." .. tostring(slot12)
			end

			setText(slot10:Find("text"), string.format("EXP +%s%%", slot13))
		end
	end)
	slot0_1._formationLogic:AddLongPress(function (slot0, slot1, slot2)
		slot0_1:emit(FormationMediator.OPEN_SHIP_INFO, slot1.id, slot0_1._currentFleetVO, slot0_0.TOGGLE_FORMATION)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
	end)
	slot0_1._formationLogic:AddClick(function (slot0, slot1)
		slot0_1:emit(FormationMediator.CHANGE_FLEET_SHIP, slot0, slot0_1._currentFleetVO, slot0_0.TOGGLE_FORMATION, slot1)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
	end)
	slot0_1._formationLogic:AddBeginDrag(function (slot0)
		SetActive(findTF(slot0, "info"), false)
	end)
	slot0_1._formationLogic:AddEndDrag(function (slot0)
		SetActive(findTF(slot0, "info"), true)
	end)
	slot0_1._formationLogic:AddShiftOnly(function (slot0)
		slot0_1:emit(FormationMediator.CHANGE_FLEET_SHIPS_ORDER, slot0)
	end)
	slot0_1._formationLogic:AddRemoveShip(function (slot0, slot1)
		slot0_1:emit(FormationMediator.REMOVE_SHIP, slot0, slot1)
	end)
	slot0_1._formationLogic:AddCheckRemove(function (slot0, slot1, slot2, slot3, slot4)
		local slot5
		if not slot3:canRemove(slot2) then
			slot5, slot6 = slot3:getShipPos(slot2)

			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_formationUI_removeError_onlyShip", slot2:getConfigTable().name, slot3.name, Fleet.C_TEAM_NAME[slot6]))
			slot0()
		else
			slot5 = pg.MsgboxMgr.GetInstance()

			slot5:ShowMsgBox({
				hideNo = false,
				zIndex = -30,
				content = i18n("ship_formationUI_quest_remove", slot2:getName()),
				onYes = slot1,
				onNo = slot0
			})
		end
	end)
	slot0_1._formationLogic:AddGridTipClick(function (slot0, slot1)
		slot0_1:emit(FormationMediator.CHANGE_FLEET_SHIP, nil, slot1, slot0_0.TOGGLE_FORMATION, slot0)
	end)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:ForceDropChar()

		if slot0_1._attrFrame.gameObject.activeSelf then
			triggerToggle(slot0_1._formationToggle, true)
		else
			slot0_1:emit(FormationMediator.COMMIT_FLEET, function ()
				GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

				slot0_1:emit(slot0_0.ON_BACK)
			end)
		end
	end, SOUND_BACK)

	slot0_1._stamp = slot0_1._adapt:Find("stamp")

	setActive(slot0_1._stamp, not LOCK_CLICK_MINGSHI and (BATTLE_DEBUG or getProxy(TaskProxy):mingshiTouchFlagEnabled()))
	onButton(slot0_1, slot0_1._stamp, function ()
		if BATTLE_DEBUG then
			print(slot0_1._currentFleetVO:genRobotDataString())
		end

		getProxy(TaskProxy):dealMingshiTouchFlag(6)
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1._fleetNameEditBtn, function ()
		slot0_1:DisplayRenamePanel(true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._renameConfirmBtn, function ()
		slot0_1:emit(FormationMediator.CHANGE_FLEET_NAME, slot0_1._currentFleetVO.id, getInputText(findTF(slot0_1._renamePanel, "frame/name_field")))
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1._renameCancelBtn, function ()
		slot0_1:DisplayRenamePanel(false)
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1._detailToggle, function (slot0)
		slot0_1:ForceDropChar()

		if slot0 then
			slot0_1:displayAttrFrame()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1._formationToggle, function (slot0)
		slot0_1:ForceDropChar()

		if slot0 then
			slot0_1:hideAttrFrame()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._attrFrame, function ()
		triggerToggle(slot0_1._formationToggle, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.fleetToggleMask, function ()
		setActive(slot0_1.fleetToggleMask, false)
		slot0_1:tweenTabArrow(true)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.btnRegular, function ()
		slot0_1:updateToggleList(_.filter(slot0_1._fleetVOs, function (slot0)
			return slot0:getFleetType() == FleetType.Normal
		end))
		triggerToggle(slot0_1.fleetToggles[slot0_1.index[FleetType.Normal]], true)

		if slot0_1._currentFleetVO:getFleetType() == FleetType.Normal then
			setActive(slot0_1.fleetToggleMask, true)
			slot0_1:tweenTabArrow(false)
			setAnchoredPosition(slot0_1.fleetToggleList, Vector3.New(209, 129))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnSub, function ()
		slot0_1:updateToggleList(_.filter(slot0_1._fleetVOs, function (slot0)
			return slot0:getFleetType() == FleetType.Submarine
		end))
		triggerToggle(slot0_1.fleetToggles[slot0_1.index[FleetType.Submarine]], true)

		if slot0_1._currentFleetVO:getFleetType() == FleetType.Submarine then
			setActive(slot0_1.fleetToggleMask, true)
			slot0_1:tweenTabArrow(false)
			setAnchoredPosition(slot0_1.fleetToggleList, Vector3.New(755, 129))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._prevPage, function ()
		local slot0
		slot0 = slot0_1:selectFleetByStep(-1)

		slot0_1:ForceDropChar()
		slot0_1:emit(FormationMediator.ON_CHANGE_FLEET, slot0)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._nextPage, function ()
		local slot0
		slot0 = slot0_1:selectFleetByStep(1)

		slot0_1:ForceDropChar()
		slot0_1:emit(FormationMediator.ON_CHANGE_FLEET, slot0)
	end, SFX_PANEL)
	slot0_1:SetCurrentFleetID(defaultValue(slot0_1.contextData.number, 1))

	if slot0_1.isOpenCommander then
		slot0_1.commanderFormationPanel:ActionInvoke("Show")
	end

	slot0_1:UpdateFleetView(true)
	triggerToggle(slot0_1[slot0_1.contextData.toggle or slot0_0.TOGGLE_FORMATION], true)
	slot0_1:tweenTabArrow(true)
	onButton(slot0_1, slot0_1._vanguardGS:Find("SonarTip"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.fleet_antisub_range_tip.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.uiSuggestionBtn, function ()
		slot0_1:emit(BaseUI.ON_GO_SCENE, SCENE.FORMATION_SUGGESTION)
	end, SFX_PANEL)
	setActive(slot0_1.uiSuggestionBtn, LevelTools.HasUnlockSuggestionMap())
end

slot0_0.SetCurrentFleetID = function(slot0, slot1)
	slot0._currentFleetVO = slot0:getFleetById(slot1)

	slot0._formationLogic:SetFleetVO(slot0._currentFleetVO)
	slot0:updateCommanderFormation()
end

slot0_0.updateCommanderFormation = function(slot0)
	if slot0.isOpenCommander then
		slot0.commanderFormationPanel:Load()
		slot0.commanderFormationPanel:ActionInvoke("Update", slot0._currentFleetVO, slot0.commanderPrefabFleets)
	end
end

slot0_0.selectFleetByStep = function(slot0, slot1)
	local slot2, slot3
	slot2 = table.indexof(slot0._fleetVOs, slot0._currentFleetVO)

	while true do
		slot2 = slot2 + slot1

		if slot2 < 1 or slot2 > #slot0._fleetVOs then
			break
		end

		slot3 = slot0._fleetVOs[slot2]

		if slot3:isUnlock() then
			return slot3.id
		end
	end
end

slot0_0.updateToggleList = function(slot0_1, slot1)
	local slot2, slot8, slot10, slot11, slot12, slot16, slot3_1
	slot2 = slot0_1.fleetToggleList:GetComponent(typeof(ToggleGroup))
	slot2.allowSwitchOff = true
	slot3_1 = slot0_1._currentFleetVO.id

	for slot7 = 1, #slot0_1.fleetToggles do
		local slot9_1
		slot8 = slot0_1.fleetToggles[slot7]
		slot9_1 = slot1[slot7]

		setActive(slot8, slot9_1)

		if slot9_1 then
			local slot13_1
			slot10 = slot8:GetComponent(typeof(Toggle))
			slot11 = slot8:Find("lock")
			slot12, slot13_1 = slot9_1:isUnlock()

			setToggleEnabled(slot8, slot12)
			setActive(slot11, not slot12)

			slot16 = slot8

			setActive(slot8.Find(slot16, "on"), slot12 and slot3_1 == slot9_1.id)

			slot16 = slot8

			setActive(slot8.Find(slot16, "off"), slot12 and slot3_1 ~= slot9_1.id)

			if slot12 then
				slot10.isOn = slot9_1.id == slot3_1

				onToggle(slot0_1, slot8, function (slot0)
					if slot0 then
						setActive(slot0_1.fleetToggleMask, false)
						slot0_1:tweenTabArrow(true)

						if slot9_1.id ~= slot3_1 then
							slot0_1:ForceDropChar()
							slot0_1:emit(FormationMediator.ON_CHANGE_FLEET, slot9_1.id)
						end
					end
				end, SFX_UI_TAG)
			else
				onButton(slot0_1, slot11, function ()
					pg.TipsMgr.GetInstance():ShowTips(slot13_1)
				end, SFX_UI_CLICK)
			end
		end
	end

	slot2.allowSwitchOff = false
end

slot0_0.resetFormationComponent = function(slot0)
	SetActive(slot0._gridTFs.main[1]:Find("flag"), #slot0._currentFleetVO:getTeamByName(TeamType.Main) ~= 0)
	SetActive(slot0._gridTFs.submarine[1]:Find("flag"), #slot0._currentFleetVO:getTeamByName(TeamType.Submarine) ~= 0)
end

slot0_0.sortCardSiblingIndex = function(slot0_1)
	_.each({
		TeamType.Main,
		TeamType.Vanguard,
		TeamType.Submarine
	}, function (slot0)
		local slot1
		slot1 = slot0_1._cards[slot0]

		if #slot1 > 0 then
			for slot5 = 1, #slot1 do
				slot1[slot5].tr:SetSiblingIndex(slot5 - 1)
			end
		end
	end)
end

slot0_0.displayFleetInfo = function(slot0)
	local slot2, slot3, slot4, slot5, slot6, slot7, slot8
	SetActive(slot0._prevPage, slot0:selectFleetByStep(-1))
	SetActive(slot0._nextPage, slot0:selectFleetByStep(1))
	setActive(slot0._adapt:Find("gear_score"), true)
	setActive(slot0._vanguardGS, false)
	setActive(slot0._mainGS, false)
	setActive(slot0._subGS, false)

	slot1 = slot0._currentFleetVO:GetPropertiesSum()
	slot2 = math.floor(slot0._currentFleetVO:GetGearScoreSum(TeamType.Vanguard))
	slot3 = math.floor(slot0._currentFleetVO:GetGearScoreSum(TeamType.Main))
	slot4 = math.floor(slot0._currentFleetVO:GetGearScoreSum(TeamType.Submarine))
	slot5 = slot0._currentFleetVO:GetCostSum()

	slot0.tweenNumText(slot0._cannonPower, slot1.cannon)
	slot0.tweenNumText(slot0._torpedoPower, slot1.torpedo)
	slot0.tweenNumText(slot0._AAPower, slot1.antiAir)
	slot0.tweenNumText(slot0._airPower, slot1.air)
	slot0.tweenNumText(slot0._cost, slot5.oil)

	if OPEN_AIR_DOMINANCE then
		setActive(slot0._airDominance.parent, true)
		slot0.tweenNumText(slot0._airDominance, slot0._currentFleetVO:getFleetAirDominanceValue())
	else
		setActive(slot0._airDominance.parent, false)
	end

	slot6 = slot0._currentFleetVO:getFleetType()

	if slot6 == FleetType.Normal then
		setActive(slot0._vanguardGS, true)
		setActive(slot0._mainGS, true)
		setActive(slot0._arrUpVan, false)
		setActive(slot0._arrDownVan, false)
		setActive(slot0._arrUpMain, false)
		setActive(slot0._arrDownMain, false)

		slot0.prevVanGS = tonumber(slot0._vanGSTxt.text)

		slot0.tweenNumText(slot0._vanguardGS:Find("Text"), slot2)

		if slot0.VanGSInited then
			setActive(slot0._arrUpVan, slot0.prevVanGS < slot2)
			setActive(slot0._arrDownVan, slot2 < slot0.prevVanGS)
		end

		slot0.prevMainGS = tonumber(slot0._mainGSTxt.text)

		slot0.tweenNumText(slot0._mainGS:Find("Text"), slot3)

		if slot0.mainGSInited then
			setActive(slot0._arrUpMain, slot0.prevMainGS < slot3)
			setActive(slot0._arrDownMain, slot3 < slot0.prevMainGS)
		end

		slot0.contextData.mainGS = slot3
		slot0.contextData.vanGS = slot2
		slot0.mainGSInited = true
		slot0.VanGSInited = true
		slot7 = slot0._currentFleetVO:GetFleetSonarRange()

		setActive(slot0._vanguardGS:Find("SonarActive"), slot7 > 0)
		setActive(slot0._vanguardGS:Find("SonarInactive"), slot7 <= 0)

		slot8 = function()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip.fleet_antisub_range_tip.tip
			})
		end

		if slot7 > 0 then
			setText(slot0._vanguardGS:Find("SonarActive/Text"), math.floor(slot7))
			onButton(slot0, slot0._vanguardGS:Find("SonarActive"), slot8, SFX_PANEL)
		else
			onButton(slot0, slot0._vanguardGS:Find("SonarInactive"), slot8, SFX_PANEL)
		end
	elseif slot6 == FleetType.Submarine then
		setActive(slot0._arrUpSub, false)
		setActive(slot0._arrDownSub, false)
		setActive(slot0._subGS, true)

		slot0.prevSubGS = tonumber(slot0._subGSTxt.text)

		slot0.tweenNumText(slot0._subGS:Find("Text"), slot4)

		if slot0.SubGSInited then
			setActive(slot0._arrUpSub, slot0.prevSubGS < slot4)
			setActive(slot0._arrDownSub, slot4 < slot0.prevSubGS)
		end

		slot0.contextData.subGS = slot4
		slot0.SubGSInited = true
	end

	slot0:SetFleetNameLabel()
	setText(slot0._fleetNumText, slot0._currentFleetVO:getIndex())
end

slot0_0.DisplayRenamePanel = function(slot0, slot1)
	SetActive(slot0._renamePanel, slot1)

	if slot1 then
		pg.UIMgr.GetInstance():BlurPanel(slot0._renamePanel)
		setInputText(findTF(slot0._renamePanel, "frame/name_field"), getText(slot0._fleetNameText))
	else
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._renamePanel, slot0._tf)
	end
end

slot0_0.hideAttrFrame = function(slot0)
	SetActive(slot0._attrFrame, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._blurLayer, slot0._tf)
end

slot0_0.displayAttrFrame = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._blurLayer)
	SetActive(slot0._attrFrame, true)
	slot0:initAttrFrame()
end

slot0_0.initAttrFrame = function(slot0)
	local slot8
	slot2 = false

	for slot6, slot7 in pairs({
		[TeamType.Main] = slot0._currentFleetVO.mainShips,
		[TeamType.Vanguard] = slot0._currentFleetVO.vanguardShips,
		[TeamType.Submarine] = slot0._currentFleetVO.subShips
	}) do
		slot8 = slot0._cards[slot6]

		if #slot8 == 0 then
			slot9 = slot0._attrFrame:Find(slot6 .. "/list")

			for slot13 = 1, 3 do
				table.insert(slot8, FormationDetailCard.New(cloneTplTo(slot0._cardTpl, slot9).gameObject))
			end

			slot2 = true
		end
	end

	if slot2 then
		slot0:updateAttrFrame()
	end
end

slot0_0.updateAttrFrame = function(slot0)
	local slot2, slot8, slot9
	slot2 = slot0._currentFleetVO:getFleetType()

	for slot6, slot7 in pairs({
		[TeamType.Main] = slot0._currentFleetVO.mainShips,
		[TeamType.Vanguard] = slot0._currentFleetVO.vanguardShips,
		[TeamType.Submarine] = slot0._currentFleetVO.subShips
	}) do
		slot8 = slot0._cards[slot6]

		if #slot8 > 0 then
			slot9 = slot2 == FleetType.Submarine and slot6 == TeamType.Vanguard

			for slot13 = 1, 3 do
				if slot13 <= #slot7 then
					slot14 = slot0.shipVOs[slot7[slot13]]

					slot8[slot13]:update(slot14, slot9)
					slot8[slot13]:updateProps(slot0:getCardAttrProps(slot14))
				else
					slot8[slot13]:update(nil, slot9)
				end

				slot0:detachOnCardButton(slot8[slot13])

				if not slot9 then
					slot0:attachOnCardButton(slot8[slot13], slot6)
				end
			end
		end
	end

	setActive(slot0._attrFrame:Find(TeamType.Main), slot2 == FleetType.Normal)
	setActive(slot0._attrFrame:Find(TeamType.Submarine), slot2 == FleetType.Submarine)
	setActive(slot0._attrFrame:Find(TeamType.Vanguard .. "/vanguard"), slot2 ~= FleetType.Submarine)
	slot0:updateUltimateTitle()
end

slot0_0.updateUltimateTitle = function(slot0)
	local slot1
	slot1 = slot0._cards[TeamType.Main]
	slot2 = slot0._currentFleetVO.mainShips

	if #slot1 > 0 then
		for slot6 = 1, #slot1 do
			go(slot1[slot6].shipState):SetActive(slot6 == 1)
		end
	end
end

slot0_0.getCardAttrProps = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:getProperties()
	slot3 = slot1:getShipCombatPower()
	slot4 = slot1:getBattleTotalExpend()

	return {
		{
			i18n("word_attr_durability"),
			tostring(math.floor(slot2.durability))
		},
		{
			i18n("word_attr_luck"),
			"" .. tostring(math.floor(slot4))
		},
		{
			i18n("word_synthesize_power"),
			"<color=#ffff00>" .. slot3 .. "</color>"
		}
	}
end

slot0_0.detachOnCardButton = function(slot0, slot1)
	slot2 = GetOrAddComponent(slot1.go, "EventTriggerListener")

	slot2:RemovePointClickFunc()
	slot2:RemoveBeginDragFunc()
	slot2:RemoveDragFunc()
	slot2:RemoveDragEndFunc()
end

slot0_0.attachOnCardButton = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = GetOrAddComponent(slot1_1.go, "EventTriggerListener")
	slot0_1.eventTriggers[slot3_1] = true

	slot3_1:AddPointClickFunc(function (slot0, slot1)
		if not slot0_1.carddrag and slot0 == slot1_1.go then
			if slot1_1.shipVO then
				slot0_1:emit(FormationMediator.OPEN_SHIP_INFO, slot1_1.shipVO.id, slot0_1._currentFleetVO, slot0_0.TOGGLE_DETAIL)
			else
				slot0_1:emit(FormationMediator.CHANGE_FLEET_SHIP, slot1_1.shipVO, slot0_1._currentFleetVO, slot0_0.TOGGLE_DETAIL, slot2_1)
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
		end
	end)

	if slot1_1.shipVO then
		local slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
		slot4_1 = slot0_1._cards[slot2_1]
		slot5_1 = slot1_1.tr.parent
		slot5_1 = slot5_1:GetComponent("ContentSizeFitter")
		slot6_1 = slot1_1.tr.parent
		slot6_1 = slot6_1:GetComponent("HorizontalLayoutGroup")
		slot7_1 = slot1_1.tr.rect.width * 0.5
		slot8_1 = {}

		slot3_1:AddBeginDragFunc(function ()
			if slot0_1.carddrag then
				return
			end

			slot0_1._currentDragDelegate = slot3_1
			slot0_1.carddrag = slot1_1
			slot5_1.enabled = false
			slot6_1.enabled = false

			slot1_1.tr:SetSiblingIndex(#slot4_1)

			for slot3 = 1, #slot4_1 do
				if slot4_1[slot3] == slot1_1 then
					slot0_1._shiftIndex = slot3
				end

				slot8_1[slot3] = slot4_1[slot3].tr.anchoredPosition
			end

			LeanTween.scale(slot1_1.paintingTr, Vector3(1.1, 1.1, 0), 0.3)
		end)
		slot3_1:AddDragFunc(function (slot0, slot1)
			local slot2, slot3, slot7
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			slot2 = slot1_1.tr.localPosition
			slot2.x = slot0_1:change2ScrPos(slot1_1.tr.parent, slot1.position).x
			slot1_1.tr.localPosition = slot2
			slot3 = 1

			for slot7 = 1, #slot4_1 do
				if slot4_1[slot7] ~= slot1_1 and slot4_1[slot7].shipVO and slot1_1.tr.localPosition.x > slot4_1[slot7].tr.localPosition.x + (slot3 < slot0_1._shiftIndex and 1.1 or -1.1) * slot7_1 then
					slot3 = slot3 + 1
				end
			end

			if slot0_1._shiftIndex ~= slot3 then
				slot0_1._formationLogic:Shift(slot0_1._shiftIndex, slot3, slot2_1)

				slot7 = slot3

				slot0_1:shiftCard(slot0_1._shiftIndex, slot7, slot2_1)

				for slot7 = 1, #slot4_1 do
					if slot4_1[slot7] and slot4_1[slot7] ~= slot1_1 then
						slot4_1[slot7].tr.anchoredPosition = slot8_1[slot7]
					end
				end
			end
		end)
		slot3_1:AddDragEndFunc(function (slot0, slot1)
			local slot4
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			resetCard = function()
				for slot3 = 1, #slot4_1 do
					slot4_1[slot3].tr.anchoredPosition = slot8_1[slot3]
				end

				slot5_1.enabled = true
				slot6_1.enabled = true
				slot0_1._shiftIndex = nil

				slot0_1:updateUltimateTitle()
				slot0_1._formationLogic:SortSiblingIndex()
				slot0_1:sortCardSiblingIndex()
				slot0_1:emit(FormationMediator.CHANGE_FLEET_SHIPS_ORDER, slot0_1._currentFleetVO)

				slot3_1.enabled = true
				slot0_1.carddrag = nil
			end

			slot0_1._forceDropCharacter = nil
			slot0_1._currentDragDelegate = nil
			slot3_1.enabled = false

			if slot0_1._forceDropCharacter then
				resetCard()

				slot1_1.paintingTr.localScale = Vector3(1, 1, 0)
			else
				slot4 = LeanTween.value(slot1_1.go, slot1_1.tr.anchoredPosition.x, slot8_1[slot0_1._shiftIndex].x, math.min(math.abs(slot1_1.tr.anchoredPosition.x - slot8_1[slot0_1._shiftIndex].x) / 200, 1) * 0.3)
				slot4 = slot4:setEase(LeanTweenType.easeOutCubic)
				slot4 = slot4:setOnUpdate(System.Action_float(function (slot0)
					local slot1
					slot1 = slot1_1.tr.anchoredPosition
					slot1.x = slot0
					slot1_1.tr.anchoredPosition = slot1
				end))

				slot4:setOnComplete(System.Action(function ()
					resetCard()
					LeanTween.scale(slot1_1.paintingTr, Vector3(1, 1, 0), 0.3)
				end))
			end
		end)
	end
end

slot0_0.shiftCard = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0._cards[slot3]

	if #slot4 > 0 then
		slot5 = slot4[slot2]
		slot4[slot2] = slot4[slot1]
		slot4[slot1] = slot5
	end

	slot0._shiftIndex = slot2
end

slot0_0.change2ScrPos = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot1, slot2, pg.UIMgr.GetInstance().overlayCameraComp)
end

slot0_0.tweenNumText = function(slot0_1, slot1, slot2, slot3_1, slot4)
	local slot7, slot9
	slot7 = slot0_1
	slot9 = slot1

	LeanTween.value(go(slot7), slot4 or 0, math.floor(slot9), slot2 or 0.7):setOnUpdate(System.Action_float(function (slot0)
		setText(slot0_1, math.floor(slot0))
	end)):setOnComplete(System.Action(function ()
		if slot3_1 then
			slot3_1()
		end
	end))
end

slot0_0.defaultFleetName = function(slot0)
	if slot0.name == "" or slot0.name == nil then
		return Fleet.DEFAULT_NAME[slot0.id]
	else
		return slot0.name
	end
end

slot0_0.GetFleetCount = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in pairs(slot0._fleetVOs) do
		slot1 = slot1 + 1
	end

	return slot1
end

slot0_0.tweenTabArrow = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.btnRegular:Find("arr")
	slot3 = slot0.btnSub:Find("arr")

	setActive(slot2, slot1)
	setActive(slot3, slot1)

	if slot1 then
		LeanTween.moveLocalY(go(slot2), slot2.localPosition.y + 8, 0.8):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(-1)
		LeanTween.moveLocalY(go(slot3), slot3.localPosition.y + 8, 0.8):setEase(LeanTweenType.easeInOutSine):setLoopPingPong(-1)
	else
		LeanTween.cancel(go(slot2))
		LeanTween.cancel(go(slot3))

		slot4 = slot2.localPosition
		slot4.y = 80
		slot2.localPosition = slot4
		slot5 = slot3.localPosition
		slot5.y = 80
		slot3.localPosition = slot5
	end
end

slot0_0.recyclePainting = function(slot0)
	for slot4, slot5 in pairs(slot0._cards) do
		for slot9, slot10 in ipairs(slot5) do
			slot10:clear()
		end
	end
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)

	if isActive(slot0._renamePanel) then
		slot0:DisplayRenamePanel(false)
	else
		triggerButton(slot0.backBtn)
	end
end

slot0_0.willExit = function(slot0)
	slot0.commanderFormationPanel:Destroy()

	if slot0._attrFrame.gameObject.activeSelf then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._blurLayer, slot0._tf)
	end

	slot0._formationLogic:Destroy()
	slot0:recyclePainting()
	slot0:DisplayRenamePanel(false)
	slot0:tweenTabArrow(false)

	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end

	if slot0.eventTriggers then
		for slot4, slot5 in pairs(slot0.eventTriggers) do
			ClearEventTrigger(slot4)
		end

		slot0.eventTriggers = nil
	end
end

return slot0_0
