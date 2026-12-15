local slot0_0, slot1_0
slot0_0 = class("WorldDetailLayer", import("..base.BaseUI"))
slot1_0 = import("..ship.FormationUI")

slot0_0.getUIName = function(slot0)
	return "WorldDetailUI"
end

slot0_0.TOGGLE_DETAIL = "detailToggle"
slot0_0.TOGGLE_FORMATION = "formationToggle"

slot0_0.init = function(slot0)
	slot0.eventTriggers = {}
	slot0.rtMain = slot0._tf:Find("main")
	slot0.bgFleet = slot0.rtMain:Find("bg_fleet")
	slot0.bgSub = slot0.rtMain:Find("bg_sub")
	slot0.vanguardGS = slot0.rtMain:Find("gear_score/vanguard")
	slot0.vanguardUpGS = slot0.vanguardGS:Find("up")
	slot0.vanguardDownGS = slot0.vanguardGS:Find("down")
	slot0.mainGS = slot0.rtMain:Find("gear_score/main")
	slot0.mainUpGS = slot0.mainGS:Find("up")
	slot0.mainDownGS = slot0.mainGS:Find("down")
	slot0.subGS = slot0.rtMain:Find("gear_score/submarine")
	slot0.subUpGS = slot0.subGS:Find("up")
	slot0.subDownGS = slot0.subGS:Find("down")

	setText(slot0.mainGS:Find("Text"), slot0.contextData.mainGS or 0)
	setText(slot0.vanguardGS:Find("Text"), slot0.contextData.vanGS or 0)
	setText(slot0.subGS:Find("Text"), slot0.contextData.subGS or 0)

	slot0.gridTFs = {
		[TeamType.Vanguard] = {},
		[TeamType.Main] = {},
		[TeamType.Submarine] = {}
	}
	slot0.gridFrame = slot0.rtMain:Find("GridFrame")

	for slot4 = 1, 3 do
		slot0.gridTFs[TeamType.Vanguard][slot4] = slot0.gridFrame:Find("vanguard_" .. slot4)
		slot0.gridTFs[TeamType.Main][slot4] = slot0.gridFrame:Find("main_" .. slot4)
		slot0.gridTFs[TeamType.Submarine][slot4] = slot0.gridFrame:Find("submarine_" .. slot4)
	end

	slot0.nextPage = slot0.rtMain:Find("nextPage")
	slot0.prevPage = slot0.rtMain:Find("prevPage")
	slot0.heroContainer = slot0.rtMain:Find("HeroContainer")
	slot0.blurLayer = slot0._tf:Find("blur_container")
	slot0.top = slot0.blurLayer:Find("top")
	slot0.backBtn = slot0.top:Find("back_btn")
	slot0.playerResOb = slot0.top:Find("res")
	slot0.resPanel = WorldResource.New()

	tf(slot0.resPanel._go):SetParent(tf(slot0.playerResOb), false)

	slot0.fleetToggleList = slot0.blurLayer:Find("bottom/fleet_select/panel")
	slot0.detailToggle = slot0.blurLayer:Find("bottom/toggle_list/detail_toggle")
	slot0.formationToggle = slot0.blurLayer:Find("bottom/toggle_list/formation_toggle")
	slot0.attrFrame = slot0.blurLayer:Find("attr_frame")
	slot0.cardTpl = slot0._tf:Find("RectShipCardTpl")
	slot0.cards = {
		[TeamType.Main] = {},
		[TeamType.Vanguard] = {},
		[TeamType.Submarine] = {}
	}

	setActive(slot0.attrFrame, false)
	setActive(slot0.cardTpl, false)

	slot0.heroInfo = slot0._tf:Find("heroInfo")
	slot0.starTpl = slot0._tf:Find("star_tpl")
	slot0.commanderFormationPanel = WorldCommanderFormationPage.New(slot0._tf, slot0.event, slot0.contextData)
	slot0.fleetIndex = 1
	slot0.formationLogic = BaseFormation.New(slot0._tf, slot0.heroContainer, slot0.heroInfo, slot0.gridTFs)

	slot0.formationLogic:DisableTip()
	slot0:Register()
end

slot0_0.Register = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = getProxy(ActivityProxy)
	slot1_1 = slot1_1:getBuffShipList()
	slot2 = slot0_1.formationLogic

	slot2:AddLoadComplete(function ()
		slot0_1:displayFleetInfo()
		pg.UIMgr.GetInstance():LoadingOff()
	end)

	slot2 = slot0_1.formationLogic

	slot2:AddHeroInfoModify(function (slot0, slot1, slot2)
		local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot20
		slot3 = WorldConst.FetchWorldShip(slot1.id)
		slot4 = slot1:getConfigTable()
		slot5 = pg.ship_data_template[slot1.configId]
		slot6 = findTF(slot0, "info")
		slot7 = findTF(slot6, "stars")
		slot8 = findTF(slot6, "energy")
		slot9 = slot1:getStar()

		for slot13 = 1, slot9 do
			cloneTplTo(slot0_1.starTpl, slot7)
		end

		slot10 = slot1:getEnergy() <= Ship.ENERGY_MID
		slot11 = findTF(slot6, "energy")

		if slot10 then
			slot12, slot13 = slot1:getEnergyPrint()
			slot14 = GetSpriteFromAtlas("energy", slot12)

			if not slot14 then
				warning("找不到疲劳")
			end

			setImageSprite(slot11, slot14)
		end

		setActive(slot11, slot10)

		slot12 = slot1_1[slot1:getGroupId()]
		slot13 = slot6:Find("expbuff")

		setActive(slot13, slot12 ~= nil)

		if slot12 then
			slot15 = slot12 % 100
			slot16 = tostring(slot12 / 100)

			if slot15 > 0 then
				slot16 = slot16 .. "." .. tostring(slot15)
			end

			setText(slot13:Find("text"), string.format("EXP +%s%%", slot16))
		end

		slot14 = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType()))

		if not slot14 then
			warning("找不到船形, shipConfigId: " .. slot1.configId)
		end

		setImageSprite(findTF(slot6, "type"), slot14, true)
		setText(findTF(slot6, "frame/lv_contain/lv"), slot1.level)

		slot15 = slot3:IsHpSafe()
		slot16 = findTF(slot6, "blood")
		slot17 = findTF(slot16, "fillarea/green")
		slot18 = findTF(slot16, "fillarea/red")

		setActive(slot17, slot15)
		setActive(slot18, not slot15)

		slot20 = slot16
		slot16.GetComponent(slot20, typeof(Slider)).fillRect = slot15 and slot17 or slot18

		setSlider(slot16, 0, 10000, slot3.hpRant)
		setActive(slot16:Find("broken"), slot3:IsBroken())
	end)

	slot2 = slot0_1.formationLogic

	slot2:AddCheckRemove(function (slot0, slot1, slot2, slot3, slot4)
		slot0()
	end)

	slot2 = slot0_1.formationLogic

	slot2:AddLongPress(function (slot0, slot1, slot2)
		slot0_1:emit(WorldDetailMediator.OnShipInfo, slot1.id)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
	end)

	slot2 = slot0_1.formationLogic

	slot2:AddBeginDrag(function (slot0)
		SetActive(findTF(slot0, "info"), false)
	end)

	slot2 = slot0_1.formationLogic

	slot2:AddEndDrag(function (slot0)
		SetActive(findTF(slot0, "info"), true)
	end)
end

slot0_0.didEnter = function(slot0_1)
	slot0_1:OverlayPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.backBtn, function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.detailToggle, function (slot0)
		if slot0 and not isActive(slot0_1.attrFrame) then
			slot0_1:displayAttrFrame()
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.formationToggle, function (slot0)
		if slot0 and isActive(slot0_1.attrFrame) then
			slot0_1:hideAttrFrame()
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.attrFrame, function ()
		triggerToggle(slot0_1.formationToggle, true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.prevPage, function ()
		local slot0
		slot0 = slot0_1:SelectFleetByStep(-1)

		if not slot0 then
			return
		end

		triggerToggle(slot0_1.fleetToggleList:GetChild(slot0 - 1), true)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.nextPage, function ()
		local slot0
		slot0 = slot0_1:SelectFleetByStep(1)

		if not slot0 then
			return
		end

		triggerToggle(slot0_1.fleetToggleList:GetChild(slot0 - 1), true)
	end, SFX_PANEL)
	slot0_1:updateFleetIndex(slot0_1.fleetIndex)
	slot0_1:updateToggleList()
	slot0_1.commanderFormationPanel:ActionInvoke("Show")
	triggerToggle(slot0_1[slot0_1.contextData.toggle or slot0_0.TOGGLE_FORMATION], true)
end

slot0_0.SelectFleetByStep = function(slot0, slot1)
	local slot2
	slot2 = slot0.fleetIndex + slot1

	return slot2 >= 1 and slot2 <= #slot0.fleets and slot0.fleets[slot2].id
end

slot0_0.onBackPressed = function(slot0)
	if isActive(slot0.attrFrame) then
		triggerToggle(slot0.formationToggle, true)

		return
	end

	slot0:closeView()
end

slot0_0.updateFleetBg = function(slot0)
	local slot1
	slot1 = slot0:getCurrentFleet():GetFleetType()

	setActive(slot0.bgFleet, slot1 == FleetType.Normal)
	setActive(slot0.bgSub, slot1 == FleetType.Submarine)
end

slot0_0.updateToggleList = function(slot0_1)
	local slot1, slot6, slot7, slot8, slot9, slot11
	slot1 = nil

	for slot5 = 1, slot0_1.fleetToggleList.childCount do
		local slot10_1
		slot6 = slot0_1.fleetToggleList:GetChild(slot5 - 1)
		slot7, slot8, slot9 = nowWorld():BuildFormationIds()

		setActive(slot6, slot5 <= slot9)

		slot10_1 = nil

		if slot5 == slot0_1.fleetToggleList.childCount then
			slot10_1 = slot0_1.fleets[#slot0_1.fleets]

			if slot10_1 and slot10_1:GetFleetType() ~= FleetType.Submarine then
				slot10_1 = nil
			end
		else
			slot10_1 = slot0_1.fleets[slot5]

			if slot10_1 and slot10_1:GetFleetType() ~= FleetType.Normal then
				slot10_1 = nil
			end
		end

		slot11 = tobool(slot10_1)

		setToggleEnabled(slot6, slot11)
		setActive(slot6:Find("lock"), not slot11)

		if slot11 then
			onToggle(slot0_1, slot6, function (slot0)
				if slot0 and slot10_1.id ~= slot0_1.fleetIndex then
					slot0_1:updateFleetIndex(slot10_1.id)
				end
			end, SFX_UI_TAG)

			if slot10_1.id == slot0_1.fleetIndex then
				slot1 = slot6
			end
		else
			onButton(slot0_1, slot6:Find("lock"), function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_redeploy_tip"))
			end)
		end
	end

	triggerToggle(slot1, true)
end

slot0_0.setPlayerInfo = function(slot0, slot1)
	slot0.resPanel:setPlayer(slot1)
	setActive(slot0.resPanel._tf, nowWorld():IsSystemOpen(WorldConst.SystemResource))
end

slot0_0.setFleets = function(slot0, slot1)
	slot0.fleets = slot1

	for slot5, slot6 in ipairs(slot0.fleets) do
		if slot6.id == slot0.contextData.fleetId then
			slot0.fleetIndex = slot5
		end
	end
end

slot0_0.getCurrentFleet = function(slot0)
	return slot0.fleets[slot0.fleetIndex]
end

slot0_0.updateFleetIndex = function(slot0, slot1)
	slot0.fleetIndex = slot1

	slot0:updateFormationData()
	slot0:updateFleetBg()
	slot0:updateCharacters()
	slot0:updatePageBtn()
	slot0:updateCommanderFormation()
end

slot0_0.updateFormationData = function(slot0)
	slot1 = {}

	slot0.formationLogic:SetShipVOs(slot0:getCurrentFleet():getShipVOsDic())
	slot0.formationLogic:SetFleetVO(slot0:getCurrentFleet())
end

slot0_0.updateCommanderFormation = function(slot0)
	slot0.commanderFormationPanel:Load()
	slot0.commanderFormationPanel:ActionInvoke("Update", slot0:getCurrentFleet())
end

slot0_0.updateCharacters = function(slot0)
	pg.UIMgr.GetInstance():LoadingOn()
	slot0.formationLogic:ResetGrid(TeamType.Vanguard, true)
	slot0.formationLogic:ResetGrid(TeamType.Main, true)
	slot0.formationLogic:ResetGrid(TeamType.Submarine, true)
	slot0:updateAttrFrame()
	slot0.formationLogic:LoadAllCharacter()
end

slot0_0.updatePageBtn = function(slot0)
	setActive(slot0.prevPage, slot0:SelectFleetByStep(-1))
	setActive(slot0.nextPage, slot0:SelectFleetByStep(1))
end

slot0_0.shiftCard = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot4 = slot0.cards[slot3]

	if #slot4 > 0 then
		slot5 = slot4[slot2]
		slot4[slot2] = slot4[slot1]
		slot4[slot1] = slot5
	end

	slot0.shiftIndex = slot2

	slot0:sortCardSiblingIndex()
end

slot0_0.sortCardSiblingIndex = function(slot0_1)
	_.each({
		TeamType.Main,
		TeamType.Vanguard,
		TeamType.Submarine
	}, function (slot0)
		local slot1
		slot1 = slot0_1.cards[slot0]

		if #slot1 > 0 then
			for slot5 = 1, #slot1 do
				slot1[slot5].tr:SetSiblingIndex(slot5 - 1)
			end
		end
	end)
end

slot0_0.displayFleetInfo = function(slot0)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0:getCurrentFleet()

	setActive(slot0.vanguardGS, false)
	setActive(slot0.mainGS, false)
	setActive(slot0.subGS, false)

	slot2 = slot1:GetFleetType()
	slot3 = _.reduce(slot1:GetTeamShipVOs(TeamType.Vanguard, false), 0, function (slot0, slot1)
		return slot0 + slot1:getShipCombatPower()
	end)
	slot4 = _.reduce(slot1:GetTeamShipVOs(TeamType.Main, false), 0, function (slot0, slot1)
		return slot0 + slot1:getShipCombatPower()
	end)
	slot5 = _.reduce(slot1:GetTeamShipVOs(TeamType.Submarine, false), 0, function (slot0, slot1)
		return slot0 + slot1:getShipCombatPower()
	end)

	if slot2 == FleetType.Normal then
		setActive(slot0.vanguardGS, true)
		setActive(slot0.vanguardUpGS, false)
		setActive(slot0.vanguardDownGS, false)
		setActive(slot0.mainGS, true)
		setActive(slot0.mainUpGS, false)
		setActive(slot0.mainDownGS, false)

		if slot0.contextData.vanGS then
			setActive(slot0.vanguardUpGS, slot0.contextData.vanGS < slot3)
			setActive(slot0.vanguardDownGS, slot3 < slot0.contextData.vanGS)
		end

		slot1_0.tweenNumText(slot0.vanguardGS:Find("Text"), slot3)

		if slot0.contextData.mainGS then
			setActive(slot0.mainUpGS, slot0.contextData.mainGS < slot4)
			setActive(slot0.mainDownGS, slot4 < slot0.contextData.mainGS)
		end

		slot1_0.tweenNumText(slot0.mainGS:Find("Text"), slot4)

		slot0.contextData.vanGS = slot3
		slot0.contextData.mainGS = slot4
	elseif slot2 == FleetType.Submarine then
		setActive(slot0.subGS, true)
		setActive(slot0.subUpGS, false)
		setActive(slot0.subDownGS, false)

		if slot0.contextData.subGS then
			setActive(slot0.subUpGS, slot0.contextData.subGS < slot5)
			setActive(slot0.subDownGS, slot5 < slot0.contextData.subGS)
		end

		slot1_0.tweenNumText(slot0.subGS:Find("Text"), slot5)

		slot0.contextData.subGS = slot5
	end
end

slot0_0.displayAttrFrame = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0.blurLayer, {
		staticBlur = true
	})
	SetActive(slot0.attrFrame, true)
	slot0:initAttrFrame()
end

slot0_0.hideAttrFrame = function(slot0)
	SetActive(slot0.attrFrame, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.blurLayer, slot0._tf)
end

slot0_0.initAttrFrame = function(slot0)
	local slot9
	slot2 = slot0:getCurrentFleet()
	slot3 = false

	for slot7, slot8 in pairs({
		[TeamType.Main] = slot2[TeamType.Main],
		[TeamType.Vanguard] = slot2[TeamType.Vanguard],
		[TeamType.Submarine] = slot2[TeamType.Submarine]
	}) do
		slot9 = slot0.cards[slot7]

		if #slot9 == 0 then
			slot10 = slot0.attrFrame:Find(slot7 .. "/list")

			for slot14 = 1, 3 do
				table.insert(slot9, FormationDetailCard.New(cloneTplTo(slot0.cardTpl, slot10).gameObject))
			end

			slot3 = true
		end
	end

	if slot3 then
		slot0:updateAttrFrame()
	end
end

slot0_0.updateAttrFrame = function(slot0)
	local slot3, slot9, slot10
	slot2 = slot0:getCurrentFleet()
	slot3 = slot2:GetFleetType()

	for slot7, slot8 in pairs({
		[TeamType.Main] = slot2[TeamType.Main],
		[TeamType.Vanguard] = slot2[TeamType.Vanguard],
		[TeamType.Submarine] = slot2[TeamType.Submarine]
	}) do
		slot9 = slot0.cards[slot7]

		if #slot9 > 0 then
			slot10 = slot3 == FleetType.Submarine and slot7 == TeamType.Vanguard

			for slot14 = 1, 3 do
				if slot14 <= #slot8 then
					slot15 = WorldConst.FetchShipVO(slot8[slot14].id)

					slot9[slot14]:update(slot15, slot10)
					slot9[slot14]:updateProps(slot0:getCardAttrProps(slot15))
				else
					slot9[slot14]:update(nil, slot10)
				end

				slot0:detachOnCardButton(slot9[slot14])

				if not slot10 then
					slot0:attachOnCardButton(slot9[slot14], slot7)
				end
			end
		end
	end

	setActive(slot0.attrFrame:Find(TeamType.Main), slot3 == FleetType.Normal)
	setActive(slot0.attrFrame:Find(TeamType.Submarine), slot3 == FleetType.Submarine)
	setActive(slot0.attrFrame:Find(TeamType.Vanguard .. "/vanguard"), slot3 ~= FleetType.Submarine)
	slot0:updateUltimateTitle()
end

slot0_0.updateUltimateTitle = function(slot0)
	local slot1
	slot1 = slot0.cards[TeamType.Main]

	if #slot1 > 0 then
		for slot5 = 1, #slot1 do
			go(slot1[slot5].shipState):SetActive(slot5 == 1)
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
			"<color=#ffff00>" .. math.floor(slot3) .. "</color>"
		}
	}
end

slot0_0.detachOnCardButton = function(slot0, slot1)
	slot2 = GetOrAddComponent(slot1.go, "EventTriggerListener")

	slot2:RemovePointDownFunc()
	slot2:RemovePointUpFunc()
	slot2:RemoveBeginDragFunc()
	slot2:RemoveDragFunc()
	slot2:RemoveDragEndFunc()
end

slot0_0.attachOnCardButton = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = GetOrAddComponent(slot1_1.go, "EventTriggerListener")
	slot0_1.eventTriggers[slot3] = true

	slot3:AddPointClickFunc(function (slot0, slot1)
		if not slot0_1.carddrag and slot0 == slot1_1.go then
			if slot1_1.shipVO then
				slot0_1:emit(WorldDetailMediator.OnShipInfo, slot1_1.shipVO.id, slot0_0.TOGGLE_DETAIL)
			end

			pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)
		end
	end)

	if slot1_1.shipVO then
		local slot4_1, slot5_1, slot6_1, slot7_1, slot8_1
		slot4_1 = slot0_1.cards[slot2_1]
		slot5_1 = slot1_1.tr.parent
		slot5_1 = slot5_1:GetComponent("ContentSizeFitter")
		slot6_1 = slot1_1.tr.parent
		slot6_1 = slot6_1:GetComponent("HorizontalLayoutGroup")
		slot7_1 = slot1_1.tr.rect.width * 0.5
		slot8_1 = {}

		slot3:AddBeginDragFunc(function ()
			if slot0_1.carddrag then
				return
			end

			slot0_1.carddrag = slot1_1
			slot5_1.enabled = false
			slot6_1.enabled = false

			slot1_1.tr:SetSiblingIndex(#slot4_1)

			for slot3 = 1, #slot4_1 do
				if slot4_1[slot3] == slot1_1 then
					slot0_1.shiftIndex = slot3
				end

				slot8_1[slot3] = slot4_1[slot3].tr.anchoredPosition
			end

			LeanTween.scale(slot1_1.paintingTr, Vector3(1.1, 1.1, 0), 0.3)
		end)
		slot3:AddDragFunc(function (slot0, slot1)
			local slot2, slot3, slot7
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			slot2 = slot1_1.tr.localPosition
			slot2.x = slot0_1:change2ScrPos(slot1_1.tr.parent, slot1.position).x
			slot1_1.tr.localPosition = slot2
			slot3 = 1

			for slot7 = 1, #slot4_1 do
				if slot4_1[slot7] ~= slot1_1 and slot4_1[slot7].shipVO and slot1_1.tr.localPosition.x > slot4_1[slot7].tr.localPosition.x + (slot3 < slot0_1.shiftIndex and 1.1 or -1.1) * slot7_1 then
					slot3 = slot3 + 1
				end
			end

			if slot0_1.shiftIndex ~= slot3 then
				slot0_1.formationLogic:Shift(slot0_1.shiftIndex, slot3, slot2_1)

				slot7 = slot3

				slot0_1:shiftCard(slot0_1.shiftIndex, slot7, slot2_1)

				for slot7 = 1, #slot4_1 do
					if slot4_1[slot7] and slot4_1[slot7] ~= slot1_1 then
						slot4_1[slot7].tr.anchoredPosition = slot8_1[slot7]
					end
				end
			end
		end)
		slot3:AddDragEndFunc(function (slot0, slot1)
			local slot3
			if slot0_1.carddrag ~= slot1_1 then
				return
			end

			slot3 = LeanTween.value(slot1_1.go, slot1_1.tr.anchoredPosition.x, slot8_1[slot0_1.shiftIndex].x, math.min(math.abs(slot1_1.tr.anchoredPosition.x - slot8_1[slot0_1.shiftIndex].x) / 200, 1) * 0.3)
			slot3 = slot3:setEase(LeanTweenType.easeOutCubic)
			slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
				local slot1
				slot1 = slot1_1.tr.anchoredPosition
				slot1.x = slot0
				slot1_1.tr.anchoredPosition = slot1
			end))

			slot3:setOnComplete(System.Action(function ()
				slot5_1.enabled = true
				slot6_1.enabled = true
				slot0_1.shiftIndex = nil

				slot0_1:updateUltimateTitle()
				slot0_1.formationLogic:SwitchToDisplayMode()
				slot0_1.formationLogic:SortSiblingIndex()
				slot0_1:sortCardSiblingIndex()

				slot0_1.carddrag = nil

				LeanTween.scale(slot1_1.paintingTr, Vector3(1, 1, 0), 0.3)
			end))
		end)
	end
end

slot0_0.change2ScrPos = function(slot0, slot1, slot2)
	return LuaHelper.ScreenToLocal(slot1, slot2, GameObject.Find("OverlayCamera"):GetComponent("Camera"))
end

slot0_0.recyclePainting = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		for slot9, slot10 in ipairs(slot5) do
			slot10:clear()
		end
	end
end

slot0_0.willExit = function(slot0)
	slot0.commanderFormationPanel:Destroy()

	if isActive(slot0.attrFrame) then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0.blurLayer, slot0._tf)
	end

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

	slot1 = slot0:getCurrentFleet()

	slot0.formationLogic:Destroy()
	slot0:recyclePainting()
end

return slot0_0
