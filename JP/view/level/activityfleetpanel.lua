local slot0_0
slot0_0 = class("ActivityFleetPanel", import("..level.LevelEliteFleetPanel"))
slot0_0.ON_OPEN_DOCK = "ActivityFleetPanel:ON_OPEN_DOCK"
slot0_0.ON_FLEET_RECOMMEND = "ActivityFleetPanel:ON_FLEET_RECOMMEND"
slot0_0.ON_FLEET_CLEAR = "ActivityFleetPanel:ON_FLEET_CLEAR"

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)
end

slot0_0.set = function(slot0_1, slot1, slot2)
	slot0_1.groupNum = slot1
	slot0_1.submarineNum = slot2

	setActive(slot0_1.tfLimitElite, false)
	setActive(slot0_1.tfLimitTips, false)
	setActive(slot0_1.tfLimit, false)
	onButton(slot0_1, slot0_1.btnGo, function ()
		if slot0_1.onCombat then
			slot0_1.onCombat()
		end
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnBack, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end

		if slot0_1.onCommit then
			slot0_1.onCommit()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.onCancel then
			slot0_1.onCancel()
		end

		if slot0_1.onCommit then
			slot0_1.onCommit()
		end
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.toggleMask, function ()
		slot0_1:hideToggleMask()
	end, SFX_CANCEL)
	onToggle(slot0_1, slot0_1.commanderBtn, function (slot0)
		slot0_1.parent.contextData.showCommander = slot0

		for slot4, slot5 in pairs(slot0_1.tfFleets) do
			for slot9 = 1, #slot5 do
				slot0_1:updateCommanderBtn(slot4, slot9)
			end
		end
	end, SFX_PANEL)
	triggerToggle(slot0_1.commanderBtn, slot0_1.parent.contextData.showCommander)
	setActive(slot0_1.commanderBtn, slot0_1.parent.openedCommanerSystem)
	slot0_1:clearFleets()
	slot0_1:updateFleets()
end

slot0_0.getLimitNums = function(slot0, slot1)
	slot2 = 0

	if slot1 == FleetType.Normal then
		slot2 = slot0.groupNum
	elseif slot1 == FleetType.Submarine then
		slot2 = slot0.submarineNum
	end

	return slot2
end

slot0_0.updateFleets = function(slot0)
	for slot4, slot5 in pairs(slot0.tfFleets) do
		for slot9 = 1, #slot5 do
			slot0:updateFleet(slot4, slot9)
		end
	end
end

slot0_0.updateLimit = function(slot0)
end

slot0_0.updateCommanderBtn = function(slot0, slot1, slot2)
	local slot3, slot4, slot7, slot8, slot9, slot10, slot13
	slot3 = slot2 <= slot0:getLimitNums(slot1)
	slot4 = slot0.fleets[slot1][slot2]
	slot5 = slot0.tfFleets[slot1][slot2]
	slot7 = slot5:Find("btn_clear")
	slot8 = slot5:Find("btn_recom")
	slot9 = slot5:Find("blank")
	slot10 = slot5:Find("commander")

	setActive(slot5:Find("btn_select"), false)

	slot13 = slot3 and not slot0.parent.contextData.showCommander

	setActive(slot7, slot13)

	slot13 = slot3 and not slot0.parent.contextData.showCommander

	setActive(slot8, slot13)
	setActive(slot9, not slot3 or slot3 and not slot4 and slot0.parent.contextData.showCommander)
	setActive(slot10, slot0.parent.contextData.showCommander and slot3 and slot4)
end

slot0_0.updateFleet = function(slot0_1, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot15, slot18, slot3_1
	slot0_1:updateCommanderBtn(slot1, slot2)

	slot3_1 = slot0_1.fleets[slot1][slot2]
	slot4 = slot2 <= slot0_1:getLimitNums(slot1)
	slot5 = slot0_1.tfFleets[slot1][slot2]
	slot6 = findTF(slot5, "bg/name")
	slot7 = slot5:Find(TeamType.Main)
	slot8 = slot5:Find(TeamType.Vanguard)
	slot9 = slot5:Find(TeamType.Submarine)
	slot10 = slot5:Find("btn_select")
	slot11 = slot5:Find("btn_recom")
	slot12 = slot5:Find("btn_clear")
	slot13 = slot5:Find("blank")
	slot15 = slot5:Find("commander")

	setActive(slot5:Find("selected"), false)
	setText(slot6, "")

	if slot7 then
		slot18 = slot4 and slot3_1

		setActive(slot7, slot18)
	end

	if slot8 then
		slot18 = slot4 and slot3_1

		setActive(slot8, slot18)
	end

	if slot9 then
		setActive(slot9, slot4 and slot3_1)
	end

	if slot4 then
		if slot3_1 then
			setText(slot6, slot3_1.name == "" and Fleet.DEFAULT_NAME[slot3_1.id] or slot3_1.name)

			if slot1 == FleetType.Submarine then
				slot0_1:updateShips(slot9, slot3_1.subShips, slot3_1.id, TeamType.Submarine, slot3_1)
			else
				slot0_1:updateShips(slot7, slot3_1.mainShips, slot3_1.id, TeamType.Main, slot3_1)
				slot0_1:updateShips(slot8, slot3_1.vanguardShips, slot3_1.id, TeamType.Vanguard, slot3_1)
			end

			slot0_1:updateCommanders(slot15, slot3_1)
		end

		onButton(slot0_1, slot11, function ()
			slot0_1.parent:emit(slot0_0.ON_FLEET_RECOMMEND, slot3_1.id)
		end)
		onButton(slot0_1, slot12, function ()
			slot0_1.parent:emit(slot0_0.ON_FLEET_CLEAR, slot3_1.id)
		end, SFX_UI_CLICK)
	end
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
			slot0_1.parent:openCommanderPanel(slot2_1, slot2_1.id)
		end, SFX_PANEL)
		onButton(slot0_1, slot10, function ()
			slot0_1.parent:openCommanderPanel(slot2_1, slot2_1.id)
		end, SFX_PANEL)
	end
end

slot0_0.updateShips = function(slot0_1, slot1, slot2_1, slot3_1, slot4_1, slot5_1)
	local slot6
	slot6 = UIItemList.New(slot1, slot0_1.tfShipTpl)

	slot6:make(function (slot0, slot1, slot2)
		local slot5
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2, slot6_2
			slot3_2 = getProxy(BayProxy)
			slot4_2 = slot3_2:getShipById(slot2_1[slot1 + 1])

			if slot4_2 then
				setActive(slot2:Find("icon_bg"), true)
				setActive(slot2:Find("empty"), false)
				updateShip(slot2, slot4_2)
			else
				setActive(slot2:Find("icon_bg"), false)
				setActive(slot2:Find("empty"), true)
			end

			setActive(findTF(slot2, "ship_type"), false)

			slot5 = GetOrAddComponent(slot2, typeof(UILongPressTrigger))

			slot6_2 = function()
				slot0_1.onCancel()
				slot0_1.parent:emit(slot0_0.ON_OPEN_DOCK, {
					shipType = 0,
					fleet = slot2_1,
					shipVO = slot4_2,
					fleetIndex = slot3_1,
					teamType = slot4_1
				})
			end

			slot5.onReleased:RemoveAllListeners()
			slot5.onLongPressed:RemoveAllListeners()
			slot5.onReleased:AddListener(function ()
				slot6_2()
			end)
			slot5.onLongPressed:AddListener(function ()
				if slot4_2 then
					slot0_1.onCancel()
					slot0_1.onLongPressShip(slot4_2.id, _.map(slot5_1:getShipIds(), function (slot0)
						return slot3_2:getShipById(slot0)
					end))
				else
					slot6_2()
				end
			end)
		end
	end)
	slot6:align(3)
end

slot0_0.showToggleMask = function(slot0, slot1_1, slot2_1)
	local slot3, slot10, slot12, slot13
	setActive(slot0.toggleMask, true)

	slot3 = _.filter(slot0.fleets, function (slot0)
		return slot0:getFleetType() == slot1_1
	end)

	for slot7, slot8 in ipairs(slot0.toggles) do
		local slot9_1
		slot9_1 = slot3[slot7]

		setActive(slot8, slot9_1)

		if slot9_1 then
			local slot11_1
			slot10, slot11_1 = slot9_1:isUnlock()
			slot12 = slot8:Find("lock")

			setButtonEnabled(slot8, slot10)
			setActive(slot12, not slot10)

			if slot10 then
				slot13 = table.contains(slot0.selectIds[slot1_1], slot9_1.id)

				setActive(findTF(slot8, "selected"), slot13)
				setActive(findTF(slot8, "text"), not slot13)
				setActive(findTF(slot8, "text_selected"), slot13)
				onButton(slot0, slot8, function ()
					slot2_1(slot9_1.id)
				end, SFX_UI_TAG)
			else
				onButton(slot0, slot12, function ()
					pg.TipsMgr.GetInstance():ShowTips(slot11_1)
				end, SFX_UI_CLICK)
			end
		end
	end
end

slot0_0.hideToggleMask = function(slot0)
	setActive(slot0.toggleMask, false)
end

slot0_0.setFleets = function(slot0, slot1)
	slot0.fleets = {
		[FleetType.Normal] = {},
		[FleetType.Submarine] = {}
	}

	for slot5, slot6 in pairs(slot1) do
		if slot6:isSubmarineFleet() then
			table.insert(slot0.fleets[FleetType.Submarine], slot6)
		else
			table.insert(slot0.fleets[FleetType.Normal], slot6)
		end
	end
end

slot0_0.clearFleets = function(slot0_1)
	for slot4, slot5 in pairs(slot0_1.tfFleets) do
		_.each(slot5, function (slot0)
			slot0_1:clearFleet(slot0)
		end)
	end
end

slot0_0.clearFleet = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:Find(TeamType.Main)
	slot3 = slot1:Find(TeamType.Vanguard)
	slot4 = slot1:Find(TeamType.Submarine)

	if slot2 then
		removeAllChildren(slot2)
	end

	if slot3 then
		removeAllChildren(slot3)
	end

	if slot4 then
		removeAllChildren(slot4)
	end
end

slot0_0.clear = function(slot0)
	triggerToggle(slot0.commanderBtn, false)
end

return slot0_0
