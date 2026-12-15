local slot0_0, slot1_0
slot0_0 = class("LevelEliteFleetPanel", import("..base.BasePanel"))
slot1_0 = {
	vanguard = 1,
	submarine = 3,
	main = 2
}

slot0_0.init = function(slot0)
	local slot1
	slot0_0.super.init(slot0)

	slot0.tfShipTpl = slot0._tf:Find("panel/shiptpl")
	slot1 = slot0._tf
	slot0.tfEmptyTpl = slot1:Find("panel/emptytpl")
	slot0.tfFleets = {
		[FleetType.Normal] = {
			slot0._tf:Find("panel/fleet/1"),
			slot0._tf:Find("panel/fleet/2")
		},
		[FleetType.Submarine] = {
			slot0._tf:Find("panel/sub/1")
		}
	}
	slot0.tfLimit = slot0._tf:Find("panel/limit")
	slot0.tfLimitTips = slot0._tf:Find("panel/limit_tip")
	slot0.tfLimitElite = slot0._tf:Find("panel/limit_elite")
	slot0.tfLimitContainer = slot0._tf:Find("panel/limit_elite/limit_list")
	slot0.tfLimitTpl = slot0._tf:Find("panel/limit_elite/condition")
	slot0.btnBack = slot0._tf:Find("panel/btnBack")
	slot0.btnGo = slot0._tf:Find("panel/start_button")
	slot0.btnAdHelp = slot0._tf:Find("panel/title/ADvalue/helpbtn")
	slot0.commanderBtn = slot0._tf:Find("panel/commander_btn")
	slot0.toggleMask = slot0._tf:Find("mask")

	setActive(slot0.tfShipTpl, false)
	setActive(slot0.tfEmptyTpl, false)
	setActive(slot0.tfLimitTpl, false)
	setActive(slot0.toggleMask, false)

	slot0.onConfirm = nil
	slot0.onCancel = nil
	slot0.onClick = nil
	slot0.onLongPressed = nil
	slot0.onEliteClear = nil
	slot0.onEliteRecommend = nil
end

slot0_0.set = function(slot0_1, slot1)
	slot0_1.chapter = slot1
	slot0_1.propetyLimitation = slot0_1.chapter:getConfig("property_limitation")
	slot0_1.eliteFleetList = slot0_1.chapter:getEliteFleetList()
	slot0_1.chapterADValue = slot0_1.chapter:getConfig("air_dominance")
	slot0_1.suggestionValue = math.max(slot0_1.chapter:getConfig("best_air_dominance"), 150)
	slot0_1.eliteCommanderList = slot0_1.chapter:getEliteFleetCommanders()
	slot0_1.typeLimitations = slot0_1.chapter:getConfig("limitation")

	onButton(slot0_1, slot0_1.btnGo, function ()
		if slot0_1.onConfirm then
			slot0_1.onConfirm()
		end
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnAdHelp, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = i18n("help_battle_ac")
		})
	end, SFX_UI_CLICK)
	onButton(slot0_1, slot0_1.btnBack, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.commanderBtn, function (slot0)
		slot0_1.parent.contextData.EditingCommander = slot0

		slot0_1:flush()
	end, SFX_PANEL)
	triggerToggle(slot0_1.commanderBtn, slot0_1.parent.contextData.EditingCommander)
	setActive(slot0_1.commanderBtn, slot0_1.parent.openedCommanerSystem)
	slot0_1:flush()
end

slot0_0.clear = function(slot0)
	triggerToggle(slot0.commanderBtn, false)
end

slot0_0.flush = function(slot0)
	slot0:updateLimit()

	if OPEN_AIR_DOMINANCE and slot0.chapterADValue > 0 then
		setActive(slot0._tf:Find("panel/title/ADvalue"), true)
		slot0:updateFleetPanelADValue()
	else
		setActive(slot0._tf:Find("panel/title/ADvalue"), false)
	end

	slot0:updateFleets()
end

slot0_0.updateLimit = function(slot0)
	local slot12
	setActive(slot0.toggleMask, false)
	setActive(slot0.tfLimit, false)
	setActive(slot0.tfLimitTips, #slot0.propetyLimitation == 0)
	setActive(slot0.tfLimitElite, #slot0.propetyLimitation > 0)
	removeAllChildren(slot0.tfLimitContainer)

	if #slot0.propetyLimitation > 0 then
		slot1, slot2 = slot0.chapter:IsPropertyLimitationSatisfy()

		for slot6, slot7 in ipairs(slot0.propetyLimitation) do
			slot8, slot9, slot10, slot11 = unpack(slot7)
			slot12 = cloneTplTo(slot0.tfLimitTpl, slot0.tfLimitContainer)

			if slot1[slot6] == 1 then
				slot12:Find("Text"):GetComponent(typeof(Text)).color = Color.New(1, 0.9607843137254902, 0.5019607843137255)
			else
				slot12:Find("Text"):GetComponent(typeof(Text)).color = Color.New(0.9568627450980393, 0.30196078431372547, 0.30196078431372547)
			end

			setActive(slot12, true)
			setText(slot12:Find("Text"), AttributeType.EliteCondition2Name(slot8, slot11) .. AttributeType.eliteConditionCompareTip(slot9) .. slot10 .. "（" .. slot2[slot8] .. "）")
		end

		setActive(slot0.tfLimitElite:Find("sub"), slot0.chapter:getConfig("submarine_num") > 0)
	end
end

slot0_0.updateFleetPanelADValue = function(slot0)
	local slot2, slot3, slot8
	slot1 = getProxy(BayProxy)
	slot2 = 0

	for slot6, slot7 in ipairs(slot0.eliteFleetList) do
		slot8 = {}

		for slot12, slot13 in pairs(slot0.eliteCommanderList[slot6]) do
			slot8[slot12] = getProxy(CommanderProxy):getCommanderById(slot13)
		end

		for slot12, slot13 in ipairs(slot7) do
			slot2 = slot2 + calcAirDominanceValue(slot1:getShipById(slot13), slot8)
		end
	end

	slot2 = math.floor(slot2)
	slot3 = slot0._tf:Find("panel/title/ADvalue/Text")

	setText(slot3, i18n("level_scene_title_word_5"))
	setText(slot3:Find("Num1"), setColorStr(slot2, slot2 < slot0.suggestionValue and "#f1dc36" or COLOR_WHITE))
	setText(slot3:Find("Num2"), slot0.suggestionValue)
end

slot0_0.initAddButton = function(slot0_1, slot1, slot2_1, slot3, slot4_1)
	local slot7, slot8, slot9, slot10, slot11, slot12, slot17, slot20, slot21, slot23, slot5_1, slot6_1
	slot5_1 = slot0_1.eliteFleetList[slot4_1]
	slot6_1 = {}
	slot7 = {}

	for slot11, slot12 in ipairs(slot5_1) do
		slot6_1[slot0_1.parent.shipVOs[slot12]] = true

		if slot2_1 == slot0_1.parent.shipVOs[slot12]:getTeamType() then
			table.insert(slot7, slot12)
		end
	end

	removeAllChildren(slot1)

	slot8 = 0
	slot9 = false
	slot10 = 0
	slot3 = Clone(slot3)

	table.sort(slot3, function (slot0, slot1)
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

	slot11 = {}
	slot12 = {}

	for slot16 = 1, 3 do
		local slot18_1, slot19_1, slot22_1
		slot17, slot18_1, slot19_1 = nil
		slot20 = slot7[slot16] and slot0_1.parent.shipVOs[slot7[slot16]]
		slot20 = slot20 or nil

		if slot20 then
			for slot24, slot25 in ipairs(slot3) do
				if ShipType.ContainInLimitBundle(slot25, slot20:getShipType()) then
					slot18_1 = slot20
					slot19_1 = slot25

					table.remove(slot3, slot24)
					table.insert(slot11, slot24)

					slot9 = slot9 or slot25 ~= 0

					break
				end
			end
		else
			slot19_1 = slot3[1]

			table.remove(slot3, 1)
			table.insert(slot11, 1)
		end

		if slot19_1 == 0 then
			slot10 = slot10 + 1
		end

		slot21 = slot18_1 and cloneTplTo(slot0_1.tfShipTpl, slot1)
		slot21 = slot21 or cloneTplTo(slot0_1.tfEmptyTpl, slot1)

		table.insert(slot12, slot21)
		setActive(slot21, true)

		if slot18_1 then
			updateShip(slot21, slot18_1)
			setActive(slot21:Find("event_block"), slot18_1:getFlag("inEvent"))

			slot6_1[slot18_1] = true
		else
			slot8 = slot8 + 1
		end

		slot17 = findTF(slot21, "icon_bg")

		setActive(slot21:Find("ship_type"), true)

		if type(slot19_1) == "number" then
			if slot19_1 ~= 0 then
				setImageSprite(slot21:Find("ship_type"), GetSpriteFromAtlas("shiptype", ShipType.Type2CNLabel(slot19_1)), true)
			else
				setActive(slot21:Find("ship_type"), false)
			end
		elseif type(slot19_1) == "string" then
			setImageSprite(slot21:Find("ship_type"), GetSpriteFromAtlas("shiptype", ShipType.BundleType2CNLabel(slot19_1)), true)
		end

		setActive(slot21:Find("ship_type"), not slot18_1 and slot19_1 ~= 0)

		slot22_1 = _.map(slot5_1, function (slot0)
			return slot0_1.parent.shipVOs[slot0]
		end)

		table.sort(slot22_1, function (slot0, slot1)
			return slot1_0[slot0:getTeamType()] < slot1_0[slot1:getTeamType()] or slot1_0[slot0:getTeamType()] == slot1_0[slot1:getTeamType()] and table.indexof(slot5_1, slot0.id) < table.indexof(slot5_1, slot1.id)
		end)

		slot23 = GetOrAddComponent(slot17, typeof(UILongPressTrigger))

		slot23.onReleased:RemoveAllListeners()
		slot23.onLongPressed:RemoveAllListeners()
		slot23.onReleased:AddListener(function ()
			slot0_1.onClick({
				shipType = slot19_1,
				fleet = slot6_1,
				chapter = slot0_1.chapter,
				shipVO = slot18_1,
				fleetIndex = slot4_1,
				teamType = slot2_1
			})
		end)
		slot23.onLongPressed:AddListener(function ()
			if not slot18_1 then
				slot0_1.onClick({
					shipType = slot19_1,
					fleet = slot6_1,
					chapter = slot0_1.chapter,
					shipVO = slot18_1,
					fleetIndex = slot4_1,
					teamType = slot2_1
				})
			else
				slot0_1.onLongPressed({
					shipId = slot18_1.id,
					shipVOs = slot22_1,
					chapter = slot0_1.chapter
				})
			end
		end)
	end

	for slot16 = 3, 1, -1 do
		slot12[slot16]:SetSiblingIndex(slot11[slot16] - 1)
	end

	if (slot9 == true or slot10 == 3) and slot8 ~= 3 then
		return true
	else
		return false
	end
end

slot0_0.initCommander = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot5, slot10, slot11, slot12, slot13, slot14
	slot5 = slot3_1:getEliteFleetCommanders()[slot1_1]

	for slot9 = 1, 2 do
		local slot15_1
		slot10 = slot5[slot9]
		slot11 = nil

		if slot10 then
			slot11 = getProxy(CommanderProxy):getCommanderById(slot10)
		end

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
			slot0_1.parent:openCommanderPanel(slot15_1, slot3_1.id, slot1_1)
		end, SFX_PANEL)
		onButton(slot0_1, slot14, function ()
			slot0_1.parent:openCommanderPanel(slot15_1, slot3_1.id, slot1_1)
		end, SFX_PANEL)
	end
end

slot0_0.updateFleets = function(slot0_1)
	local slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot14, slot16
	for slot4_1, slot5 in ipairs(slot0_1.tfFleets[FleetType.Normal]) do
		slot6 = slot5:Find("btn_clear")
		slot7 = slot5:Find("btn_recom")
		slot9 = slot5:Find("blank")
		slot10 = slot5:Find("commander")

		setActive(slot5:Find("btn_select"), false)
		setActive(findTF(slot5, "selected"), false)

		slot11 = slot4_1 <= slot0_1.chapter:getConfig("group_num")

		setActive(findTF(slot5, TeamType.Main), slot11)

		slot14 = slot11

		setActive(findTF(slot5, TeamType.Vanguard), slot14)

		slot14 = slot11 and not slot0_1.contextData.EditingCommander

		setActive(slot6, slot14)
		setActive(slot7, slot11 and not slot0_1.contextData.EditingCommander)
		setActive(slot9, not slot11)
		setActive(slot10, slot11 and slot0_1.contextData.EditingCommander)
		setText(slot5:Find("bg/name"), slot11 and Fleet.DEFAULT_NAME[slot4_1] or "")

		if slot11 then
			slot12 = slot0_1.typeLimitations[slot4_1]
			slot16 = slot0_1:initAddButton(slot5:Find(TeamType.Vanguard), TeamType.Vanguard, slot12[2], slot4_1)

			slot0_1:initCommander(slot4_1, slot10, slot0_1.chapter)

			if slot0_1:initAddButton(slot5:Find(TeamType.Main), TeamType.Main, slot12[1], slot4_1) and slot16 then
				setActive(slot5:Find("selected"), true)
			end

			onButton(slot0_1, slot6, function ()
				local slot0
				if #slot0_1.eliteFleetList[slot4_1] ~= 0 then
					slot0 = pg.MsgboxMgr.GetInstance()

					slot0:ShowMsgBox({
						content = i18n("battle_preCombatLayer_clear_confirm"),
						onYes = function ()
							slot0_1.onEliteClear({
								index = slot4_1,
								chapterVO = slot0_1.chapter
							})
						end
					})
				end
			end)
			onButton(slot0_1, slot7, function ()
				local slot0, slot1
				slot0 = #slot0_1.eliteFleetList[slot4_1]

				if slot0 ~= 6 then
					if slot0 ~= 0 then
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							content = i18n("battle_preCombatLayer_auto_confirm"),
							onYes = function ()
								slot0_1.onEliteRecommend({
									index = slot4_1,
									chapterVO = slot0_1.chapter
								})
							end
						})
					else
						slot0_1.onEliteRecommend({
							index = slot4_1,
							chapterVO = slot0_1.chapter
						})
					end
				end
			end)
		end
	end

	for slot4, slot5 in ipairs(slot0_1.tfFleets[FleetType.Submarine]) do
		local slot6_1
		slot6_1 = slot4 + 2
		slot7 = slot5:Find("btn_clear")
		slot8 = slot5:Find("btn_recom")
		slot10 = slot5:Find("blank")
		slot11 = slot5:Find("commander")

		setActive(slot5:Find("btn_select"), false)
		setActive(findTF(slot5, "selected"), false)
		setActive(findTF(slot5, TeamType.Submarine), slot4 <= slot0_1.chapter:getConfig("submarine_num"))
		setActive(slot7, slot4 <= slot0_1.chapter:getConfig("submarine_num") and not slot0_1.contextData.EditingCommander)
		setActive(slot8, slot4 <= slot0_1.chapter:getConfig("submarine_num") and not slot0_1.contextData.EditingCommander)
		setActive(slot10, slot0_1.chapter:getConfig("submarine_num") < slot4)
		setActive(slot11, slot4 <= slot0_1.chapter:getConfig("submarine_num") and slot0_1.contextData.EditingCommander)
		setText(slot5:Find("bg/name"), slot4 <= slot0_1.chapter:getConfig("submarine_num") and Fleet.DEFAULT_NAME[Fleet.SUBMARINE_FLEET_ID + slot4 - 1] or "")
		slot0_1:initCommander(slot6_1, slot11, slot0_1.chapter)

		if slot4 <= slot0_1.chapter:getConfig("submarine_num") then
			if slot0_1:initAddButton(slot5:Find(TeamType.Main), TeamType.Submarine, {
				0,
				0,
				0
			}, slot6_1) then
				setActive(slot5:Find("selected"), true)
			end

			onButton(slot0_1, slot7, function ()
				local slot0
				if #slot0_1.eliteFleetList[slot6_1] ~= 0 then
					slot0 = pg.MsgboxMgr.GetInstance()

					slot0:ShowMsgBox({
						content = i18n("battle_preCombatLayer_clear_confirm"),
						onYes = function ()
							slot0_1.onEliteClear({
								index = slot6_1,
								chapterVO = slot0_1.chapter
							})
						end
					})
				end
			end)
			onButton(slot0_1, slot8, function ()
				local slot0, slot1
				slot0 = #slot0_1.eliteFleetList[slot6_1]

				if slot0 ~= 3 then
					if slot0 ~= 0 then
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							content = i18n("battle_preCombatLayer_auto_confirm"),
							onYes = function ()
								slot0_1.onEliteRecommend({
									index = slot6_1,
									chapterVO = slot0_1.chapter
								})
							end
						})
					else
						slot0_1.onEliteRecommend({
							index = slot6_1,
							chapterVO = slot0_1.chapter
						})
					end
				end
			end)
		end
	end
end

return slot0_0
