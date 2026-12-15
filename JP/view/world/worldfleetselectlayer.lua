local slot0_0
slot0_0 = class("WorldFleetSelectLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "WorldFleetSelect"
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = {
		"weaponframes",
		"shiptype"
	}

	table.insertto(slot1, slot0:getFleetSelectResList(slot0.contextData.fleets))

	return table.insertto(slot1, slot0_0.super.getResource(slot0))
end

slot0_0.insertFleetSelectRes = function(slot0, slot1, slot2)
	if noEmptyStr(slot2) and not table.contains(slot1, slot2) then
		table.insert(slot1, slot2)
	end
end

slot0_0.insertFleetSelectPrefixRes = function(slot0, slot1, slot2, slot3)
	if noEmptyStr(slot3) then
		slot0:insertFleetSelectRes(slot1, slot2 .. slot3)
	end
end

slot0_0.getShipIconResList = function(slot0, slot1)
	local slot2, slot24
	slot2 = {}
	slot3 = getProxy(BayProxy)
	slot4 = pairs
	slot5 = slot1 or {}

	for slot7, slot8 in slot4(slot5) do
		for slot12, slot13 in ipairs(slot8) do
			for slot17, slot18 in ipairs({
				TeamType.Main,
				TeamType.Vanguard,
				TeamType.Submarine
			}) do
				slot19 = pairs
				slot20 = slot13[slot18] or {}

				for slot22, slot23 in slot19(slot20) do
					slot24 = slot3:getShipById(slot23)

					if slot24 then
						slot0:insertFleetSelectPrefixRes(slot2, "SquareIcon/", slot24:getPainting())
					end
				end
			end
		end
	end

	return slot2
end

slot0_0.getCommanderIconResList = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot3 = pairs
	slot4 = slot1 or {}

	for slot6, slot7 in slot3(slot4) do
		for slot11, slot12 in ipairs(slot7) do
			for slot17, slot18 in pairs(Fleet.New({
				ship_list = {},
				commanders = slot12.commanders
			}):getCommanders()) do
				slot0:insertFleetSelectPrefixRes(slot2, "CommanderHrz/", slot18:getPainting())
			end
		end
	end

	return slot2
end

slot0_0.getFleetSelectResList = function(slot0, slot1)
	local slot2
	slot2 = {}
	slot6 = slot1

	for slot6, slot7 in ipairs(slot0:getShipIconResList(slot6)) do
		slot0:insertFleetSelectRes(slot2, slot7)
	end

	slot6 = slot1

	for slot6, slot7 in ipairs(slot0:getCommanderIconResList(slot6)) do
		slot0:insertFleetSelectRes(slot2, slot7)
	end

	return slot2
end

slot0_0.downloadFleetSelectResList = function(slot0_1, slot1, slot2_1)
	SplitPackConst.DownloadByLuaArr(slot0_1:getFleetSelectResList(slot1), function ()
		if slot0_1.exited then
			return
		end

		return existCall(slot2_1)
	end)
end

slot0_0.init = function(slot0)
	local slot2, slot1_1
	slot0.rtBg = slot0._tf:Find("bg")
	slot1_1 = nowWorld():GetRealm()

	eachChild(slot0.rtBg, function (slot0)
		setActive(slot0, slot0.name == tostring(slot1_1))
	end)

	slot0.rtPanel = slot0._tf:Find("panel")
	slot0.rtShipTpl = slot0.rtPanel:Find("shiptpl")

	setActive(slot0.rtShipTpl, false)

	slot0.rtEmptyTpl = slot0.rtPanel:Find("emptytpl")

	setActive(slot0.rtEmptyTpl, false)

	slot0.rtScroll = slot0.rtPanel:Find("bg")
	slot2 = slot0.rtScroll
	slot0.rtContent = slot2:Find("content")
	slot0.rtFleets = {
		[FleetType.Normal] = slot0.rtContent:Find("fleet"),
		[FleetType.Submarine] = slot0.rtContent:Find("sub")
	}
	slot0.btnBack = slot0.rtPanel:Find("btnBack")
	slot0.btnGo = slot0.rtPanel:Find("start_button")
	slot0.commanderToggle = slot0.rtPanel:Find("commander_btn")
	slot0.formationToggle = slot0.rtPanel:Find("formation_btn")
	slot0.tfLimitTip = slot0.rtPanel:Find("limit_tip")

	setText(slot0.tfLimitTip:Find("Text"), i18n("world_fleet_choose"))

	slot0.tfLimitSub = slot0.rtPanel:Find("limit_world/limit_sub")

	setText(slot0.tfLimitSub:Find("Text"), i18n("ship_limit_notice"))

	slot0.tfLimitContainer = slot0.rtPanel:Find("limit_world/limit_list")
	slot0.tfLimitTpl = slot0.tfLimitContainer:Find("condition")

	slot0:buildCommanderPanel()
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	pg.UIMgr.GetInstance():BlurPanel(slot0_1.rtPanel)
	onButton(slot0_1, slot0_1.btnGo, function ()
		local slot0, slot1
		slot0, slot1 = slot0_1:CheckValid()

		if slot0 then
			slot0_1:emit(WorldFleetSelectMediator.OnGO)
		else
			pg.TipsMgr.GetInstance():ShowTips(slot1)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:closeView()
	end, SFX_CANCEL)

	slot1_1 = function(slot0)
		slot0_1.contextData.showCommander = slot0

		for slot4, slot5 in pairs(slot0_1.rtFleets) do
			for slot9 = 1, #slot0_1.contextData.fleets[slot4] do
				slot0_1:updateCommanderBtn(slot5:GetChild(slot9 - 1))
			end
		end
	end

	onToggle(slot0_1, slot0_1.commanderToggle, function (slot0)
		if slot0 then
			slot1_1(slot0)
		end
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1.formationToggle, function (slot0)
		if slot0 then
			slot1_1(not slot0)
		end
	end, SFX_PANEL)
	slot0_1:UpdateFleets()
	scrollTo(slot0_1.rtContent, nil, slot0_1.contextData.scrollY)

	slot0_1.contextData.showCommander = defaultValue(slot0_1.contextData.showCommander, true)

	triggerToggle(slot0_1.contextData.showCommander and slot0_1.commanderToggle or slot0_1.formationToggle, true)
	seriesAsync({
		function (slot0)
			slot0_1:CheckWorldDelegateAward(slot0)
		end,
		function (slot0)
			slot0_1:CheckWorldResetAward(slot0)
		end
	}, function ()
	end)
end

slot0_0.willExit = function(slot0)
	slot0.contextData.scrollY = GetComponent(slot0.rtContent, typeof(ScrollRect)).normalizedPosition.y

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0.rtPanel, slot0._tf)
	slot0:destroyCommanderPanel()
end

slot0_0.onBackPressed = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("Hide")
	else
		slot0:closeView()
	end
end

slot0_0.UpdateFleets = function(slot0_1, slot1_1)
	slot0_1:downloadFleetSelectResList(slot0_1.contextData.fleets, function ()
		slot0_1:UpdateFleetsAfterResDownload()

		return existCall(slot1_1)
	end)
end

slot0_0.UpdateFleetsAfterResDownload = function(slot0_1)
	local slot1, slot7, slot8
	slot1 = slot0_1.contextData.fleets

	for slot5_1, slot6 in pairs(slot1) do
		slot7 = slot0_1.rtFleets[slot5_1]
		slot8 = UIItemList.New(slot7, slot7:GetChild(0))

		slot8:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				slot0_1:UpdateFleet(slot2, slot5_1, slot1 + 1)
			end
		end)
		slot8:align(#slot1[slot5_1])
		setActive(slot7, #slot1[slot5_1] > 0)
	end

	slot0_1:updateEliteLimit()
end

slot0_0.IsPropertyLimitationSatisfy = function(slot0)
	local slot2, slot3, slot4, slot5, slot10, slot11, slot22
	slot1 = getProxy(BayProxy):getRawData()
	slot2 = pg.gameset.world_fleet_unlock_level.description
	slot3 = {}

	for slot7, slot8 in ipairs(slot2) do
		slot3[slot8[1]] = 0
	end

	slot4 = 0

	for slot8, slot9 in ipairs(slot0.contextData.fleets[FleetType.Normal]) do
		if slot0:GetTeamShipCount(slot9[TeamType.Main]) ~= 0 then
			if slot0:GetTeamShipCount(slot9[TeamType.Vanguard]) ~= 0 then
				slot10 = {}
				slot11 = {}
				slot12 = 0

				for slot16, slot17 in ipairs(slot2) do
					slot18, slot19, slot20, slot21 = unpack(slot17)

					if string.sub(slot18, 1, 5) == "fleet" then
						slot10[slot18] = 0
						slot11[slot18] = slot21
					end
				end

				for slot16, slot17 in pairs(slot9) do
					for slot21 = 1, 3 do
						slot22 = slot17[slot21]
						slot22 = slot22 and slot1[slot17[slot21]]

						if slot22 then
							slot4 = slot4 + 1
							slot12 = slot12 + 1
							slot23 = intProperties(slot22:getProperties())

							for slot27, slot28 in pairs(slot3) do
								if string.sub(slot27, 1, 5) == "fleet" then
									if slot27 == "fleet_totle_level" then
										slot10[slot27] = slot10[slot27] + slot22.level
									end
								elseif slot27 == "level" then
									slot3[slot27] = slot28 + slot22.level
								else
									slot3[slot27] = slot28 + slot23[slot27]
								end
							end
						end
					end
				end

				for slot16, slot17 in pairs(slot10) do
					if slot16 == "fleet_totle_level" and slot11[slot16] < slot17 then
						slot3[slot16] = slot3[slot16] + 1
					end
				end
			end
		end
	end

	slot5 = {}

	for slot9, slot10 in ipairs(slot2) do
		slot11, slot12, slot13, slot14 = unpack(slot10)

		if slot11 == "level" and slot4 > 0 then
			slot3[slot11] = math.ceil(slot3[slot11] / slot4)
		end

		slot5[slot9] = AttributeType.EliteConditionCompare(slot12, slot3[slot11], slot13) and 1 or 0
	end

	return slot5, slot3
end

slot0_0.updateEliteLimit = function(slot0)
	local slot4, slot1_1, slot2_1, slot3_1
	slot1_1 = pg.gameset.world_fleet_unlock_level.description

	if #slot1_1 == 0 then
		return
	end

	slot2_1, slot3_1 = slot0:IsPropertyLimitationSatisfy()
	slot4 = UIItemList.New(slot0.tfLimitContainer, slot0.tfLimitTpl)

	slot4:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6, slot7
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			slot4, slot5, slot6, slot7 = unpack(slot1_1[slot1])

			if slot2_1[slot1] == 1 then
				slot2:Find("Text"):GetComponent(typeof(Text)).color = Color.New(1, 0.9607843137254902, 0.5019607843137255)
			else
				slot2:Find("Text"):GetComponent(typeof(Text)).color = Color.New(0.9568627450980393, 0.30196078431372547, 0.30196078431372547)
			end

			setText(slot2:Find("Text"), AttributeType.EliteCondition2Name(slot4, slot7) .. AttributeType.eliteConditionCompareTip(slot5) .. slot6 .. "（" .. slot3_1[slot4] .. "）")
		end
	end)
	slot4:align(#slot1_1)
end

slot0_0.updateCommanderBtn = function(slot0, slot1)
	local slot3, slot4
	slot3 = slot1:Find("btn_clear")
	slot4 = slot1:Find("commander")

	setActive(slot1:Find("btn_recom"), not slot0.contextData.showCommander)
	setActive(slot3, not slot0.contextData.showCommander)
	setActive(slot4, slot0.contextData.showCommander)
end

slot0_0.UpdateFleet = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot9, slot6_1
	slot0_1:updateCommanders(slot1_1:Find("commander"), slot2_1, slot3_1)

	slot6_1 = slot0_1.contextData.fleets[slot2_1][slot3_1]

	setText(slot1_1:Find("bg/name"), Fleet.DEFAULT_NAME[(slot2_1 == FleetType.Submarine and 10 or 0) + slot3_1])

	if slot2_1 == FleetType.Normal then
		slot0_1:UpdateShips(slot1_1:Find(TeamType.Main), TeamType.Main, slot6_1)
		slot0_1:UpdateShips(slot1_1:Find(TeamType.Vanguard), TeamType.Vanguard, slot6_1)
		setActive(slot1_1:Find("selected"), slot0_1:GetTeamShipCount(slot6_1[TeamType.Main]) > 0 and slot0_1:GetTeamShipCount(slot6_1[TeamType.Vanguard]) > 0)
	elseif slot2_1 == FleetType.Submarine then
		slot0_1:UpdateShips(slot1_1:Find(TeamType.Submarine), TeamType.Submarine, slot6_1)
		setActive(slot1_1:Find("selected"), slot0_1:GetTeamShipCount(slot6_1[TeamType.Submarine]) > 0)
	end

	slot9 = slot1_1:Find("btn_clear")

	onButton(slot0_1, slot1_1:Find("btn_recom"), function ()
		local slot0
		slot0 = slot0_1

		slot0:RecommendFormation(slot2_1, slot3_1)

		slot0 = slot0_1

		slot0:downloadFleetSelectResList(slot0_1.contextData.fleets, function ()
			slot0_1:UpdateFleet(slot1_1, slot2_1, slot3_1)
			slot0_1:updateEliteLimit()
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot9, function ()
		local slot0
		if slot0_1:GetTeamShipCount(slot6_1[TeamType.Main]) > 0 or slot0_1:GetTeamShipCount(slot6_1[TeamType.Vanguard]) > 0 or slot0_1:GetTeamShipCount(slot6_1[TeamType.Submarine]) > 0 then
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("battle_preCombatLayer_clear_confirm"),
				onYes = function ()
					slot6_1[TeamType.Main] = {}
					slot6_1[TeamType.Vanguard] = {}
					slot6_1[TeamType.Submarine] = {}

					slot0_1:UpdateFleet(slot1_1, slot2_1, slot3_1)
					slot0_1:updateEliteLimit()
				end
			})
		end
	end, SFX_CANCEL)
end

slot0_0.updateCommanders = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot10, slot11, slot12, slot13, slot14, slot5_1
	slot4 = slot0_1.contextData.fleets[slot2_1][slot3_1]
	slot5_1 = Fleet.New({
		ship_list = {},
		commanders = slot4.commanders
	})

	for slot9 = 1, 2 do
		slot10 = slot5_1:getCommanderByPos(slot9)
		slot11 = slot1:Find("pos" .. slot9)
		slot12 = slot11:Find("add")
		slot13 = slot11:Find("info")

		setActive(slot12, not slot10)
		setActive(slot13, slot10)

		if slot10 then
			setImageSprite(slot13:Find("frame"), GetSpriteFromAtlas("weaponframes", "commander_" .. Commander.rarity2Frame(slot10:getRarity())))
			GetImageSpriteFromAtlasAsync("CommanderHrz/" .. slot10:getPainting(), "", slot13:Find("mask/icon"))
		else
			slot14 = 1

			while slot4.commanders[slot14] and slot4.commanders[slot14].pos ~= slot9 do
				slot14 = slot14 + 1
			end

			if slot4.commanders[slot14] then
				table.remove(slot4.commanders, slot14)
			end
		end

		onButton(slot0_1, slot12, function ()
			slot0_1:openCommanderPanel(slot5_1, slot2_1, slot3_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot13, function ()
			slot0_1:openCommanderPanel(slot5_1, slot2_1, slot3_1)
		end, SFX_PANEL)
	end
end

slot0_0.UpdateShips = function(slot0_1, slot1, slot2_1, slot3)
	local slot4, slot11, slot13, slot14, slot16, slot5_1, slot6_1
	slot4 = getProxy(BayProxy)
	slot5_1 = slot3[slot2_1]
	slot6_1 = {}

	for slot10_1, slot11 in ipairs({
		TeamType.Vanguard,
		TeamType.Main,
		TeamType.Submarine
	}) do
		for slot15 = 1, 3 do
			slot16 = slot3[slot11][slot15] and slot4:getShipById(slot3[slot11][slot15]) or nil

			table.insert(slot6_1, slot16)

			if not slot16 then
				slot3[slot11][slot15] = nil
			end
		end
	end

	removeAllChildren(slot1)

	for slot10_1 = 1, 3 do
		local slot12_1
		slot11, slot12_1 = nil

		if slot5_1[slot10_1] then
			slot11 = cloneTplTo(slot0_1.rtShipTpl, slot1, "ship_" .. slot5_1[slot10_1])
			slot12_1 = slot4:getShipById(slot5_1[slot10_1])

			updateShip(slot11, slot12_1)
		else
			slot11 = cloneTplTo(slot0_1.rtEmptyTpl, slot1, "empty")

			setActive(slot11:Find("ship_type"), false)
		end

		onButton(slot0_1, slot11:Find("icon_bg"), function ()
			slot0_1:emit(WorldFleetSelectMediator.OnSelectShip, slot2_1, slot5_1, slot10_1)
		end, SFX_PANEL)

		slot13 = GetOrAddComponent(slot11:Find("icon_bg"), typeof(UILongPressTrigger))

		pg.DelegateInfo.Add(slot0_1, slot13.onLongPressed)

		slot14 = slot13.onLongPressed

		slot14:RemoveAllListeners()

		slot14 = slot13.onLongPressed

		slot14:AddListener(function ()
			if not slot12_1 then
				slot0_1:emit(WorldFleetSelectMediator.OnSelectShip, slot2_1, slot5_1, slot10_1)
			else
				slot0_1:emit(WorldFleetSelectMediator.OnShipDetail, {
					shipId = slot12_1.id,
					shipVOs = slot6_1
				})
			end
		end)
	end
end

slot0_0.setCommanderPrefabs = function(slot0, slot1)
	slot0.commanderPrefabs = slot1
end

slot0_0.openCommanderPanel = function(slot0_1, slot1, slot2_1, slot3_1)
	slot0_1.levelCMDFormationView:setCallback(function (slot0)
		if slot0.type == LevelUIConst.COMMANDER_OP_SHOW_SKILL then
			slot0_1:emit(WorldFleetSelectMediator.OnCommanderSkill, slot0.skill)
		elseif slot0.type == LevelUIConst.COMMANDER_OP_ADD then
			slot0_1.contextData.eliteCommanderSelected = {
				fleetType = slot2_1,
				fleetIndex = slot3_1,
				pos = slot0.pos
			}

			slot0_1:emit(WorldFleetSelectMediator.OnSelectEliteCommander, slot2_1, slot3_1, slot0.pos)
			slot0_1:closeCommanderPanel()
		else
			slot0_1:emit(WorldFleetSelectMediator.OnCommanderFormationOp, {
				FleetType = LevelUIConst.FLEET_TYPE_WORLD,
				data = slot0,
				fleets = slot0_1.contextData.fleets,
				fleetType = slot2_1,
				fleetIndex = slot3_1
			})
		end
	end)
	slot0_1.levelCMDFormationView:Load()
	slot0_1.levelCMDFormationView:ActionInvoke("update", slot1, slot0_1.commanderPrefabs)
	slot0_1.levelCMDFormationView:ActionInvoke("Show")
end

slot0_0.closeCommanderPanel = function(slot0)
	slot0.levelCMDFormationView:ActionInvoke("Hide")
end

slot0_0.updateCommanderFleet = function(slot0, slot1)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("updateFleet", slot1)
	end
end

slot0_0.updateCommanderPrefab = function(slot0)
	if slot0.levelCMDFormationView:isShowing() then
		slot0.levelCMDFormationView:ActionInvoke("updatePrefabs", slot0.commanderPrefabs)
	end
end

slot0_0.buildCommanderPanel = function(slot0)
	slot0.levelCMDFormationView = LevelCMDFormationView.New(slot0._tf, slot0.event, slot0.contextData)
end

slot0_0.destroyCommanderPanel = function(slot0)
	slot0.levelCMDFormationView:Destroy()

	slot0.levelCMDFormationView = nil
end

slot0_0.CheckValid = function(slot0)
	local slot3
	for slot4, slot5 in pairs(slot0.contextData.fleets) do
		if slot4 == FleetType.Normal then
			for slot9, slot10 in ipairs(slot5) do
				if slot0:GetTeamShipCount(slot10[TeamType.Main]) == 0 or slot0:GetTeamShipCount(slot10[TeamType.Vanguard]) == 0 then
					return false, i18n("world_fleet_formation_not_valid", Fleet.DEFAULT_NAME[slot9])
				end
			end
		end
	end

	slot1, slot2 = slot0:IsPropertyLimitationSatisfy()
	slot3 = 1

	for slot7, slot8 in ipairs(slot1) do
		slot3 = slot3 * slot8
	end

	if slot3 ~= 1 then
		return false, i18n("elite_disable_property_unsatisfied")
	end

	return true
end

slot0_0.GetTeamShipCount = function(slot0, slot1)
	local slot2
	slot2 = 0

	for slot6 = 1, 3 do
		if slot1[slot6] then
			slot2 = slot2 + 1
		end
	end

	return slot2
end

slot0_0.RecommendFormation = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot16, slot24
	slot3 = {
		[FleetType.Normal] = {
			TeamType.Main,
			TeamType.Vanguard
		},
		[FleetType.Submarine] = {
			TeamType.Submarine
		}
	}
	slot4 = {}

	for slot8, slot9 in pairs(slot0.contextData.fleets) do
		for slot13, slot14 in ipairs(slot9) do
			for slot18, slot19 in ipairs(slot3[slot8]) do
				for slot23 = 1, 3 do
					slot24 = slot14[slot19][slot23]

					if slot24 then
						table.insert(slot4, slot24)
					end
				end
			end
		end
	end

	slot5 = slot0.contextData.fleets[slot1][slot2]
	slot6 = getProxy(BayProxy)

	for slot10, slot11 in ipairs(slot3[slot1]) do
		for slot15 = 1, 3 do
			if not slot5[slot11][slot15] then
				slot16 = slot6:getWorldRecommendShip(slot11, slot4)

				if slot16 then
					slot5[slot11][slot15] = slot16.id

					table.insert(slot4, slot16.id)
				end
			end
		end
	end
end

slot0_0.CheckWorldDelegateAward = function(slot0, slot1)
	if getProxy(WorldProxy):GetDelegateAward() then
		getProxy(WorldProxy):RemoveDelegateAward()
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_auto_plan_error_tip4"))
	end

	slot1()
end

slot0_0.CheckWorldResetAward = function(slot0_1, slot1_1)
	local slot2, slot3_1, slot4_1
	slot2 = {}
	slot3_1 = nowWorld()
	slot4_1 = slot3_1.resetAward

	if slot4_1 and #slot4_1 > 0 then
		local slot5_1
		slot5_1 = pg.gameset.world_resetting_story.description[1]

		if #slot5_1 > 0 then
			table.insert(slot2, function (slot0)
				pg.NewStoryMgr.GetInstance():Play(slot5_1, slot0, true)
			end)
		end

		table.insert(slot2, function (slot0)
			local slot1_2
			slot1_2 = nil
			slot1_2 = {
				hideYes = true,
				hideNo = true,
				type = MSGBOX_TYPE_WORLD_RESET,
				itemFunc = function (slot0)
					slot0_1:emit(slot0_0.ON_DROP, slot0, function ()
						pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1_2)
					end)
				end,
				drops = slot4_1,
				tipWord = i18n("world_recycle_item_transform"),
				onNo = slot0
			}

			pg.MsgboxMgr.GetInstance():ShowMsgBox(slot1_2)
		end)
	end

	if slot3_1.resetLimitTip then
		table.insert(slot2, function (slot0)
			local slot1
			slot1 = pg.MsgboxMgr.GetInstance()

			slot1:ShowMsgBox({
				hideNo = true,
				content = i18n("world_resource_fill")
			})
		end)
	end

	seriesAsync(slot2, function ()
		slot3_1:ClearResetAward()
		slot1_1()
	end)
end

return slot0_0
