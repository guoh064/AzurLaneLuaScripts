local slot2, slot0_0, slot1_0, slot3_0, slot4_0
slot0_0 = class("WorldPreCombatLayer", import("..base.BaseUI"))
slot1_0 = import("..ship.FormationUI")
slot2 = {
	[99.0] = true
}
slot0_0.optionsPath = {
	"adapt/top/option"
}

slot0_0.getUIName = function(slot0)
	return "WorldPreCombatUI"
end

slot0_0.init = function(slot0)
	slot0.eventTriggers = {}
	slot0.middle = slot0._tf:Find("adapt/middle")
	slot0.right = slot0._tf:Find("adapt/right")
	slot0.top = slot0._tf:Find("adapt/top")
	slot0.moveLayer = slot0._tf:Find("adapt/moveLayer")
	slot0.backBtn = slot0.top:Find("back_btn")
	slot0.playerResOb = slot0.top:Find("playerRes")
	slot0.resPanel = WorldResource.New()
	slot4 = false

	tf(slot0.resPanel._go):SetParent(tf(slot0.playerResOb), slot4)

	slot0.strategyInfo = slot0.top:Find("strategy_info")

	setActive(slot0.strategyInfo, false)

	slot0.mainGS = slot0.middle:Find("gear_score/main/Text")
	slot1 = slot0.middle
	slot0.vanguardGS = slot1:Find("gear_score/vanguard/Text")

	setText(slot0.mainGS, 0)
	setText(slot0.vanguardGS, 0)

	slot0.gridTFs = {
		vanguard = {},
		main = {}
	}
	slot0.gridFrame = slot0.middle:Find("mask/GridFrame")

	for slot4 = 1, 3 do
		slot0.gridTFs[TeamType.Vanguard][slot4] = slot0.gridFrame:Find("vanguard_" .. slot4)
		slot0.gridTFs[TeamType.Main][slot4] = slot0.gridFrame:Find("main_" .. slot4)
	end

	slot0.heroContainer = slot0.middle:Find("HeroContainer")
	slot0.strategy = slot0.middle:Find("strategy")

	setActive(slot0.strategy, false)

	slot0.fleet = slot0.middle:Find("fleet")
	slot0.ship_tpl = findTF(slot0.fleet, "shiptpl")
	slot0.empty_tpl = findTF(slot0.fleet, "emptytpl")

	setActive(slot0.ship_tpl, false)
	setActive(slot0.empty_tpl, false)

	slot0.autoToggle = slot0.right:Find("auto_toggle")
	slot0.autoSubToggle = slot0.right:Find("sub_toggle_container/sub_toggle")
	slot0.startBtn = slot0.right:Find("start")
	slot0.infoBtn = slot0.right:Find("information")
	slot0.heroInfo = slot0:getTpl("heroInfo")
	slot0.starTpl = slot0:getTpl("star_tpl")
	slot0.energyDescTF = slot0._tf:Find("energy_desc")
	slot0.energyDescTextTF = slot0._tf:Find("energy_desc/Text")
	slot0.normaltab = slot0.right:Find("normal")
	slot0.informationtab = slot0.right:Find("infomation")
	slot0.buffInfo = slot0.normaltab:Find("buff")
	slot0.bossInfo = slot0.normaltab:Find("boss")
	slot0.spoilsContainer = slot0.normaltab:Find("spoils/items/items_container")
	slot0.spoilsItem = slot0.normaltab:Find("spoils/items/item_tpl")
	slot0.digits = slot0.Clone2Full(slot0.informationtab:Find("target/simple/digits"), 3)
	slot0.digitExtras = slot0.Clone2Full(slot0.informationtab:Find("target/detail"), 3)
	slot0.dropright = slot0.informationtab:Find("spoils/right")
	slot0.dropleft = slot0.informationtab:Find("spoils/left")
	slot0.dropitems = slot0.Clone2Full(slot0.informationtab:Find("spoils/items_container"), 3)

	setActive(slot0.informationtab:Find("target/simple"), true)

	slot4 = "target/detail"

	setActive(slot0.informationtab:Find(slot4), false)

	for slot4 = 1, #slot0.digitExtras do
		setText(slot0.digitExtras[slot4]:Find("desc"), i18n("world_mapbuff_compare_txt") .. "：")
	end
end

slot0_0.uiStartAnimating = function(slot0)
	setAnchoredPosition(slot0.middle, {
		x = -840
	})
	setAnchoredPosition(slot0.right, {
		x = 470
	})
	setAnchoredPosition(slot0.top, {
		y = slot0.top.rect.height
	})

	slot1 = 0
	slot2 = 0.3

	shiftPanel(slot0.middle, 0, nil, slot2, slot1, true, true)
	shiftPanel(slot0.right, 0, nil, slot2, slot1, true, true, nil)
	shiftPanel(slot0.top, nil, 0, slot2, slot1, true, true, nil, nil)
end

slot0_0.uiExitAnimating = function(slot0)
	slot1 = 0
	slot2 = 0.3

	shiftPanel(slot0.middle, -840, nil, slot2, slot1, true, true)
	shiftPanel(slot0.right, 470, nil, slot2, slot1, true, true)
	shiftPanel(slot0.top, nil, slot0.top.rect.height, slot2, slot1, true, true, nil, nil)
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot4, slot5, slot1_1
	onButton(slot0_1, slot0_1.backBtn, function ()
		GetOrAddComponent(slot0_1._tf, typeof(CanvasGroup)).interactable = false

		slot0_1:uiExitAnimating()
		LeanTween.delayedCall(0.3, System.Action(function ()
			slot0_1:emit(slot0_0.ON_CLOSE)
		end))
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.autoToggle, function (slot0)
		slot0_1:emit(WorldPreCombatMediator.OnAuto, {
			isOn = not slot0,
			toggle = slot0_1.autoToggle
		})

		if slot0 and nowWorld():GetSubAidFlag() then
			setActive(slot0_1.autoSubToggle, true)
			onToggle(slot0_1, slot0_1.autoSubToggle, function (slot0)
				slot0_1:emit(WorldPreCombatMediator.OnSubAuto, {
					isOn = not slot0,
					toggle = slot0_1.autoSubToggle
				})
			end, SFX_PANEL, SFX_PANEL)
			triggerToggle(slot0_1.autoSubToggle, ys.Battle.BattleState.IsAutoSubActive(SYSTEM_WORLD))
		else
			setActive(slot0_1.autoSubToggle, false)
		end
	end, SFX_PANEL, SFX_PANEL)
	slot0_1:OverlayPanel(slot0_1._tf)
	slot0_1:updateCharacters()
	slot0_1:updateStageView()
	triggerToggle(slot0_1.autoToggle, ys.Battle.BattleState.IsAutoBotActive(SYSTEM_WORLD))

	slot1_1 = slot0_1:GetCurrentAttachment()
	slot2 = slot1_1:GetBattleStageId()
	slot5 = pg.expedition_data_template[slot2]

	assert(slot5, "expedition_data_template not exist: " .. slot2)

	slot4 = pg.world_expedition_data[slot2]

	onNextTick(function ()
		slot0_1:uiStartAnimating()
	end)

	slot0_1.contextData.entetagain = true

	setActive(slot0_1.infoBtn, slot4 and slot4.battle_type and slot4.battle_type ~= 0)
	onButton(slot0_1, slot0_1.infoBtn, function ()
		slot0_1:emit(WorldPreCombatMediator.OnOpenSublayer, Context.New({
			mediator = WorldBossInformationMediator,
			viewComponent = WorldBossInformationLayer
		}), true, function ()
			slot0_1:closeView()
		end)
	end)
	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:emit(WorldPreCombatMediator.OnStartBattle, slot1_1:GetBattleStageId(), slot0_1:getCurrentFleet(), slot1_1)
	end, SFX_UI_WEIGHANCHOR)
end

slot0_0.onBackPressed = function(slot0)
	if slot0.strategyPanel and slot0.strategyPanel._go and isActive(slot0.strategyPanel._go) then
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		slot0:hideStrategyInfo()
	else
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
		triggerButton(slot0.backBtn)
	end
end

slot0_0.setPlayerInfo = function(slot0, slot1)
	slot0.resPanel:setPlayer(slot1)
	setActive(slot0.resPanel._tf, nowWorld():IsSystemOpen(WorldConst.SystemResource))
end

slot0_0.getCurrentFleet = function(slot0)
	return nowWorld():GetFleet()
end

slot0_0.GetCurrentAttachment = function(slot0)
	slot1 = nowWorld():GetActiveMap()
	slot2 = slot1:GetFleet()

	return slot1:GetCell(slot2.row, slot2.column):GetAliveAttachment(), slot1.config.difficulty
end

slot0_0.updateStageView = function(slot0)
	setActive(slot0.normaltab, false)
	setActive(slot0.informationtab, true)
	slot0:UpdateInformationtab()
end

slot0_0.UpdateNormaltab = function(slot0_1)
	local slot1, slot2, slot6, slot5_1
	slot1, slot2 = slot0_1:GetCurrentAttachment()
	slot5_1 = {}

	for slot9, slot10 in ipairs(pg.world_expedition_data[slot1:GetBattleStageId()].award_display_world) do
		if slot2 == slot10[1] then
			slot5_1 = slot10[2]
		end
	end

	slot6 = UIItemList.New(slot0_1.spoilsContainer, slot0_1.spoilsItem)

	slot6:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5_2
		slot3 = slot2
		slot4 = slot5_1[slot1 + 1]
		slot5_2 = {
			type = slot4[1],
			id = slot4[2]
		}

		updateDrop(slot3, slot5_2)
		onButton(slot0_1, slot3, function ()
			slot0_1:emit(slot0_0.ON_DROP, slot5_2)
		end, SFX_PANEL)
	end)
	slot6:align(#slot5_1)
end

slot3_0 = "fe2222"
slot4_0 = "92fc63"

slot0_0.UpdateInformationtab = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot17, slot20, slot22, slot23, slot5_1, slot6_1, slot7_1
	slot1, slot2 = slot0_1:GetCurrentAttachment()
	slot3 = slot1:GetBattleStageId()
	slot4 = pg.world_expedition_data[slot3]

	assert(slot4, "world_expedition_data not exist: " .. slot3)

	slot5_1 = {}

	for slot9, slot10 in ipairs(slot4.award_display_world) do
		if slot2 == slot10[1] then
			slot5_1 = slot10[2]
		end
	end

	slot6_1 = 0

	slot7_1 = function()
		local slot4, slot5
		for slot3 = 1, #slot0_1.dropitems do
			slot4 = slot0_1.dropitems[slot3]:Find("item_tpl")
			slot5 = slot5_1[slot3 + slot6_1]

			setActive(slot4, slot5 ~= nil)

			if slot5 then
				local slot6_2
				slot6_2 = {
					type = slot5[1],
					id = slot5[2]
				}

				updateDrop(slot4, slot6_2)
				setScrollText(slot4:Find("ScrollMask/DropName"), slot6_2:getConfig("name"))
				onButton(slot0_1, slot4, function ()
					slot0_1:emit(slot0_0.ON_DROP, slot6_2)
				end, SFX_PANEL)
			end
		end

		setActive(slot0_1.dropleft, slot6_1 > 0)
		setActive(slot0_1.dropright, #slot5_1 - slot6_1 > #slot0_1.dropitems)
	end

	onButton(slot0_1, slot0_1.dropright, function ()
		slot6_1 = slot6_1 + 1

		slot7_1()
	end)
	onButton(slot0_1, slot0_1.dropleft, function ()
		slot6_1 = slot6_1 - 1

		slot7_1()
	end)
	slot7_1()

	slot8 = nowWorld()
	slot9 = ys.Battle.BattleFormulas
	slot10 = slot8:GetWorldMapDifficultyBuffLevel()
	slot11 = {
		slot10[1] * (1 + slot4.expedition_sairenvalueA / 10000),
		slot10[2] * (1 + slot4.expedition_sairenvalueB / 10000),
		slot10[3] * (1 + slot4.expedition_sairenvalueC / 10000)
	}
	slot12 = slot8:GetWorldMapBuffLevel()
	slot13, slot14, slot15 = slot9.WorldMapRewardAttrEnhance(slot11, slot12)
	slot17 = {
		slot13,
		slot14,
		1 - slot9.WorldMapRewardHealingRate(slot11, slot12)
	}

	for slot21 = 1, #slot0_1.digits do
		slot22 = slot0_1.digits[slot21]

		setText(slot22:Find("digit"), string.format("%d", slot11[slot21]))

		slot23 = slot21 == 3 and 1 - slot17[slot21]

		setText(slot22:Find("desc"), i18n("world_mapbuff_attrtxt_" .. slot21) .. string.format("%3d%%", (slot23 or slot17[slot21] + 1) * 100))
	end

	for slot21 = 1, #slot0_1.digitExtras do
		slot22 = slot0_1.digitExtras[slot21]

		setText(slot22:Find("enemy"), string.format("%d", slot11[slot21]))
		setText(slot22:Find("ally"), string.format("%d", slot12[slot21]))
		setText(slot22:Find("result"), string.format("%d%%", slot17[slot21] * 100))
		setTextColor(slot22:Find("result"), slot17[slot21] > 0 and slot0_1.TransformColor(slot3_0) or slot0_1.TransformColor(slot4_0))
		setText(slot22:Find("result/arrow"), slot17[slot21] == 0 and "" or slot17[slot21] > 0 and "↑" or "↓")

		if slot17[slot21] ~= 0 then
			setTextColor(slot22:Find("result/arrow"), slot17[slot21] > 0 and slot0_1.TransformColor(slot3_0) or slot0_1.TransformColor(slot4_0))
		end
	end

	slot20 = slot0_1.informationtab

	onButton(slot0_1, slot20:Find("target/bg"), function ()
		local slot0, slot1, slot2
		slot0 = slot0_1.informationtab:Find("target/simple")
		slot1 = slot0_1.informationtab:Find("target/detail")
		slot2 = go(slot0).activeSelf

		setActive(slot0, not slot2)
		setActive(slot1, slot2)
	end, SFX_PANEL)
end

slot0_0.updateCharacters = function(slot0_1)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:LoadingOn()
	slot0_1:resetGrid(TeamType.Vanguard)
	slot0_1:resetGrid(TeamType.Main)
	slot0_1:loadAllCharacter(function ()
		slot0_1:updateFleetView()
		slot0_1:displayFleetInfo()
		pg.UIMgr.GetInstance():LoadingOff()
	end)
end

slot0_0.flushCharacters = function(slot0)
	slot0:resetGrid(TeamType.Vanguard)
	slot0:resetGrid(TeamType.Main)
	slot0:setAllCharacterPos(true)
	slot0:updateFleetView()
end

slot0_0.updateFleetView = function(slot0_1)
	local slot1, slot2
	slot1 = function(slot0, slot1)
		local slot6, slot7, slot8, slot9, slot10, slot11, slot12
		removeAllChildren(slot0)

		for slot5 = 1, 3 do
			if slot1[slot5] then
				slot6 = cloneTplTo(slot0_1.ship_tpl, slot0)

				updateShip(slot6, slot1[slot5])

				slot7 = WorldConst.FetchWorldShip(slot1[slot5].id)
				slot8 = slot7:IsHpSafe()
				slot9 = slot7:IsAlive()
				slot10 = findTF(slot6, "blood/fillarea/green")
				slot11 = findTF(slot6, "blood/fillarea/red")

				setActive(slot10, slot8)

				slot12 = setActive

				slot12(slot11, not slot8)

				slot12 = slot8 and slot10 or slot11
				slot12:GetComponent("Image").fillAmount = slot7.hpRant * 0.0001

				setActive(slot6:Find("broken"), slot7:IsBroken())
				setActive(slot6:Find("mask"), not slot9)
			end
		end
	end

	slot2 = slot0_1:getCurrentFleet()

	slot1(slot0_1.fleet:Find("main"), slot2:GetTeamShipVOs(TeamType.Main, true))
	slot1(slot0_1.fleet:Find("vanguard"), slot2:GetTeamShipVOs(TeamType.Vanguard, true))
end

slot0_0.loadAllCharacter = function(slot0_1, slot1_1)
	local slot4, slot2_1, slot3_1
	removeAllChildren(slot0_1.heroContainer)

	slot0_1.characterList = {
		[TeamType.Vanguard] = {},
		[TeamType.Main] = {}
	}

	slot2_1 = function(slot0, slot1, slot2, slot3)
		local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot18, slot19, slot21, slot22
		if slot0_1.exited then
			slot0:Dispose()

			return
		end

		slot4 = slot0:GetRootModel()
		slot5 = WorldConst.FetchWorldShip(slot1.id)
		slot0_1.characterList[slot2][slot3] = slot0

		slot0:SetParent(slot0_1.heroContainer, false)
		slot0:SetModelScale(Vector3(0.65, 0.65, 1))
		pg.ViewUtils.SetLayer(tf(slot4), Layer.UI)
		slot0_1:enabledCharacter(slot0, true, slot2)
		slot0_1:setCharacterPos(slot2, slot3, slot0)
		slot0_1:sortSiblingIndex()

		slot6 = cloneTplTo(slot0_1.heroInfo, slot4)

		setAnchoredPosition(slot6, {
			x = 0,
			y = 0
		})

		slot6.localScale = Vector3(2, 2, 1)

		SetActive(slot6, true)

		slot6.name = "info"
		slot7 = findTF(slot6, "info")
		slot8 = findTF(slot7, "stars")
		slot9 = slot1:getEnergy() <= Ship.ENERGY_MID
		slot10 = findTF(slot7, "energy")

		if slot9 then
			slot11, slot12 = slot1:getEnergyPrint()
			slot13 = GetSpriteFromAtlas("energy", slot11)

			if not slot13 then
				warning("找不到疲劳")
			end

			setImageSprite(slot10, slot13)
		end

		setActive(slot10, slot9)

		slot11 = slot1:getStar()

		for slot15 = 1, slot11 do
			cloneTplTo(slot0_1.starTpl, slot8)
		end

		slot12 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot12 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(findTF(slot7, "type"), slot12, true)
		setText(findTF(slot7, "frame/lv_contain/lv"), slot1.level)

		slot13 = slot5:IsHpSafe()
		slot14 = findTF(slot7, "blood")
		slot15 = findTF(slot14, "fillarea/green")
		slot16 = findTF(slot14, "fillarea/red")

		setActive(slot15, slot13)
		setActive(slot16, not slot13)

		slot18 = slot14
		slot14.GetComponent(slot18, typeof(Slider)).fillRect = slot13 and slot15 or slot16

		setSlider(slot14, 0, 10000, slot5.hpRant)
		setActive(slot14:Find("broken"), slot5:IsBroken())

		slot18 = getProxy(ActivityProxy):getBuffShipList()[slot1:getGroupId()]
		slot19 = slot7:Find("expbuff")

		setActive(slot19, slot18 ~= nil)

		if slot18 then
			slot21 = slot18 % 100
			slot22 = tostring(slot18 / 100)

			if slot21 > 0 then
				slot22 = slot22 .. "." .. tostring(slot21)
			end

			setText(slot19:Find("text"), string.format("EXP +%s%%", slot22))
		end
	end

	slot3_1 = {}

	slot4 = function(slot0_2)
		for slot6_2, slot7_2 in ipairs(slot0_1:getCurrentFleet():GetTeamShipVOs(slot0_2, false)) do
			table.insert(slot3_1, function (slot0_3)
				local slot1_3
				slot1_3 = SpineRole.New(slot7_2)

				slot1_3:LoadLite(function ()
					slot2_1(slot1_3, slot7_2, slot0_2, slot6_2)
					onNextTick(slot0_3)
				end)
			end)
		end
	end

	slot4(TeamType.Vanguard)
	slot4(TeamType.Main)
	seriesAsync(slot3_1, function (slot0)
		if slot0_1.exited then
			return
		end

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0_0.showEnergyDesc = function(slot0_1, slot1, slot2)
	local slot3
	if LeanTween.isTweening(go(slot0_1.energyDescTF)) then
		LeanTween.cancel(go(slot0_1.energyDescTF))

		slot0_1.energyDescTF.localScale = Vector3.one
	end

	setText(slot0_1.energyDescTextTF, slot2)

	slot0_1.energyDescTF.position = slot1

	setActive(slot0_1.energyDescTF, true)

	slot3 = LeanTween.scale(slot0_1.energyDescTF, Vector3.zero, 0.2)
	slot3 = slot3:setDelay(1)
	slot3 = slot3:setFrom(Vector3.one)

	slot3:setOnComplete(System.Action(function ()
		slot0_1.energyDescTF.localScale = Vector3.one

		setActive(slot0_1.energyDescTF, false)
	end))
end

slot0_0.setAllCharacterPos = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.characterList[TeamType.Vanguard]) do
		slot0:setCharacterPos(TeamType.Vanguard, slot5, slot6, slot1)
	end

	for slot5, slot6 in ipairs(slot0.characterList[TeamType.Main]) do
		slot0:setCharacterPos(TeamType.Main, slot5, slot6, slot1)
	end

	slot0:sortSiblingIndex()
end

slot0_0.setCharacterPos = function(slot0, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7
	slot5 = slot3:GetRootModel()

	SetActive(slot5, true)

	slot6 = slot0.gridTFs[slot1][slot2]
	slot7 = slot6.localPosition

	LeanTween.cancel(go(slot5))

	if slot4 then
		tf(slot5).localPosition = Vector3(slot7.x + 2, slot7.y - 80, slot7.z)

		LeanTween.moveLocalY(go(slot5), slot7.y - 110, 0.5):setDelay(0.5)
	else
		tf(slot5).localPosition = Vector3(slot7.x + 2, slot7.y - 110, slot7.z)
	end

	SetActive(slot6:Find("shadow"), true)
	slot3:SetAction("stand", 0)
end

slot0_0.resetGrid = function(slot0, slot1)
	for slot6, slot7 in ipairs(slot0.gridTFs[slot1]) do
		SetActive(slot7:Find("shadow"), false)
	end
end

slot0_0.switchToEditMode = function(slot0_1)
	local slot1
	slot1 = function(slot0)
		local slot7, slot8
		for slot4, slot5 in ipairs(slot0) do
			slot7 = tf(slot5:GetRootModel()):Find("mouseChild")

			if slot7 then
				slot8 = slot7:GetComponent("EventTriggerListener")
				slot0_1.eventTriggers[slot8] = true

				if slot8 then
					slot8:RemovePointEnterFunc()
				end

				if slot4 == slot0_1._shiftIndex then
					slot7:GetComponent(typeof(Image)).enabled = true
				end
			end
		end
	end

	slot1(slot0_1.characterList[TeamType.Vanguard])
	slot1(slot0_1.characterList[TeamType.Main])

	slot0_1._shiftIndex = nil

	slot0_1:flushCharacters()
end

slot0_0.switchToShiftMode = function(slot0_1, slot1, slot2_1)
	local slot11, slot3_1
	for slot6 = 1, 3 do
		setActive(slot0_1.gridTFs[TeamType.Vanguard][slot6]:Find("tip"), false)
		setActive(slot0_1.gridTFs[TeamType.Main][slot6]:Find("tip"), false)
		setActive(slot0_1.gridTFs[slot2_1][slot6]:Find("shadow"), false)
	end

	slot3_1 = slot0_1.characterList[slot2_1]

	for slot7, slot8 in ipairs(slot3_1) do
		local slot9_1
		slot9_1 = slot8:GetRootModel()

		if slot9_1 ~= slot1 then
			LeanTween.moveLocalY(slot9_1, slot0_1.gridTFs[slot2_1][slot7].localPosition.y - 80, 0.5)

			slot11 = tf(slot9_1)
			slot11 = slot11:Find("mouseChild")
			slot11 = slot11:GetComponent("EventTriggerListener")
			slot0_1.eventTriggers[slot11] = true

			slot11:AddPointEnterFunc(function ()
				for slot3, slot4 in ipairs(slot3_1) do
					if slot4:GetRootModel() == slot9_1 then
						slot0_1:shift(slot0_1._shiftIndex, slot3, slot2_1)

						break
					end
				end
			end)
		else
			slot0_1._shiftIndex = slot7
			tf(slot9_1):Find("mouseChild"):GetComponent(typeof(Image)).enabled = false
		end

		slot8:SetAction("normal", 0)
	end
end

slot0_0.shift = function(slot0, slot1, slot2, slot3)
	local slot9
	slot4 = slot0.characterList[slot3]
	slot6 = slot4[slot2]:GetRootModel()
	slot8 = slot0.gridTFs[slot3][slot1].localPosition
	tf(slot6).localPosition = Vector3(slot8.x + 2, slot8.y - 80, slot8.z)

	LeanTween.cancel(slot6)

	slot9 = slot4[slot2]
	slot4[slot2] = slot4[slot1]
	slot4[slot1] = slot9
	slot9 = slot0:getCurrentFleet()
	slot10 = slot9:GetTeamShips(slot3, false)

	slot9:SwitchShip(slot10[slot1].id, slot10[slot2].id)

	slot0._shiftIndex = slot2

	slot0:sortSiblingIndex()
end

slot0_0.sortSiblingIndex = function(slot0)
	local slot1, slot2, slot3, slot4
	slot1 = 3
	slot2 = 0

	while slot1 > 0 do
		slot3 = slot0.characterList[TeamType.Main][slot1]
		slot4 = slot0.characterList[TeamType.Vanguard][slot1]

		if slot3 then
			tf(slot3:GetRootModel()):SetSiblingIndex(slot2)

			slot2 = slot2 + 1
		end

		if slot4 then
			tf(slot4:GetRootModel()):SetSiblingIndex(slot2)

			slot2 = slot2 + 1
		end

		slot1 = slot1 - 1
	end
end

slot0_0.enabledTeamCharacter = function(slot0, slot1, slot2)
	for slot7, slot8 in ipairs(slot0.characterList[slot1]) do
		slot0:enabledCharacter(slot8, slot2, slot1)
	end
end

slot0_0.enabledCharacter = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot6, slot7, slot8
	if slot2 then
		local slot4_1
		slot4_1 = slot1_1:GetRootModel()
		slot5, slot6, slot7 = tf(slot4_1):Find("mouseChild")

		if slot5 then
			SetActive(slot5, true)
		else
			local slot9_1, slot10_1, slot11_1, slot12_1
			slot5 = GameObject("mouseChild")
			slot8 = tf(slot5)

			slot8:SetParent(tf(slot4_1))

			tf(slot5).localPosition = Vector3.zero
			slot6 = GetOrAddComponent(slot5, "ModelDrag")
			slot7 = GetOrAddComponent(slot5, "EventTriggerListener")
			slot0_1.eventTriggers[slot7] = true

			slot6:Init()

			slot8 = slot5:GetComponent(typeof(RectTransform))
			slot8.sizeDelta = Vector2(2.5, 2.5)
			slot8.pivot = Vector2(0.5, 0)
			slot8.anchoredPosition = Vector2(0, 0)
			slot9_1, slot10_1, slot11_1, slot12_1 = nil

			slot7:AddBeginDragFunc(function ()
				slot9_1 = UnityEngine.Screen.width
				slot10_1 = UnityEngine.Screen.height
				slot11_1 = rtf(slot0_1._tf).rect.width / slot9_1
				slot12_1 = rtf(slot0_1._tf).rect.height / slot10_1

				LeanTween.cancel(go(slot4_1))
				slot0_1:switchToShiftMode(slot4_1, slot3_1)
				slot1_1:SetAction("tuozhuai", 0)
				slot1_1:SetParent(slot0_1.moveLayer, false)
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_HOME_DRAG)
			end)
			slot7:AddDragFunc(function (slot0, slot1)
				rtf(slot4_1).anchoredPosition = Vector2((slot1.position.x - slot9_1 / 2) * slot11_1 + 20, (slot1.position.y - slot10_1 / 2) * slot12_1 - 20)
			end)
			slot7:AddDragEndFunc(function (slot0, slot1)
				slot1_1:SetAction("tuozhuai", 0)
				tf(slot4_1):SetParent(slot0_1.heroContainer, false)
				slot0_1:switchToEditMode()
				slot0_1:sortSiblingIndex()
				pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_UI_HOME_PUT)
			end)
		end

		return
	end

	SetActive(tf(model):Find("mouseChild"), false)
end

slot0_0.displayFleetInfo = function(slot0)
	local slot1, slot3
	slot1 = slot0:getCurrentFleet()
	slot3 = _.reduce(slot1:GetTeamShipVOs(TeamType.Main, false), 0, function (slot0, slot1)
		return slot0 + slot1:getShipCombatPower()
	end)

	slot1_0.tweenNumText(slot0.vanguardGS, _.reduce(slot1:GetTeamShipVOs(TeamType.Vanguard, false), 0, function (slot0, slot1)
		return slot0 + slot1:getShipCombatPower()
	end))
	slot1_0.tweenNumText(slot0.mainGS, slot3)
end

slot0_0.hideStrategyInfo = function(slot0)
	if slot0.strategyPanel then
		slot0.strategyPanel:detach()
	end
end

slot0_0.recycleCharacterList = function(slot0, slot1, slot2)
	for slot6, slot7 in ipairs(slot1) do
		if slot2[slot6] then
			slot2[slot6]:Dispose()

			slot2[slot6] = nil
		end
	end
end

slot0_0.willExit = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)

	if slot0.resPanel then
		slot0.resPanel:exit()

		slot0.resPanel = nil
	end

	if slot0.eventTriggers then
		for slot4, slot5 in pairs(slot0.eventTriggers) do
			ClearEventTrigger(slot4)
		end

		slot0.eventTriggers = nil
	end

	if slot0.tweens then
		cancelTweens(slot0.tweens)
	end

	slot1 = slot0:getCurrentFleet()

	slot0:recycleCharacterList(slot1:GetTeamShipVOs(TeamType.Main, false), slot0.characterList[TeamType.Main])
	slot0:recycleCharacterList(slot1:GetTeamShipVOs(TeamType.Vanguard, false), slot0.characterList[TeamType.Vanguard])
end

slot0_0.Clone2Full = function(slot0, slot1)
	local slot2, slot4
	slot2 = {}
	slot3 = slot0:GetChild(0)
	slot4 = slot0.childCount

	for slot8 = 0, slot4 - 1 do
		table.insert(slot2, slot0:GetChild(slot8))
	end

	for slot8 = slot4, slot1 - 1 do
		table.insert(slot2, tf(cloneTplTo(slot3, slot0)))
	end

	return slot2
end

slot0_0.TransformColor = function(slot0)
	return Color.New(tonumber(string.sub(slot0, 1, 2), 16) / 255, tonumber(string.sub(slot0, 3, 4), 16) / 255, tonumber(string.sub(slot0, 5, 6), 16) / 255)
end

return slot0_0
