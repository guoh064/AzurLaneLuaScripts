slot0 = class("BossSingleBattleFleetSelectSubPanelLite", import("view.base.BaseSubPanel"))

slot0.getUIName = function(slot0)
	return "BossSingleFleetSelectView"
end

slot0.OnInit = function(slot0)
	slot0.tfShipTpl = slot0._tf:Find("panel/shiptpl")
	slot1 = slot0._tf
	slot0.tfEmptyTpl = slot1:Find("panel/emptytpl")
	slot4 = slot0._tf
	slot4 = slot4.Find
	slot0.tfFleets = {
		[FleetType.Normal] = {
			slot0._tf:Find("panel/fleet/1"),
			slot0._tf:Find("panel/fleet/2")
		},
		[FleetType.Submarine] = {
			slot4(slot4, "panel/sub/1")
		}
	}
	slot0.limitList = slot0._tf:Find("panel/limit_list")
	slot0.btnBack = slot0._tf:Find("panel/btnBack")
	slot0.btnGo = slot0._tf:Find("panel/start_button")
	slot0.btnTry = slot0._tf:Find("panel/try_button")
	slot0.btnASHelp = slot0._tf:Find("panel/title/ASvalue")
	slot0.commanderToggle = slot0._tf:Find("panel/commander_btn")
	slot0.formationToggle = slot0._tf:Find("panel/formation_btn")
	slot0.toggleMask = slot0._tf:Find("mask")
	slot0.toggleList = slot0._tf:Find("mask/list")
	slot0.toggles = {}

	for slot4 = 0, slot0.toggleList.childCount - 1 do
		table.insert(slot0.toggles, slot0.toggleList:Find("item" .. slot4 + 1))
	end

	slot0.btnSp = slot0._tf:Find("panel/sp")
	slot0.spMask = slot0._tf:Find("mask_sp")

	setActive(slot0.tfShipTpl, false)
	setActive(slot0.tfEmptyTpl, false)
	setActive(slot0.toggleMask, false)
	setActive(slot0.btnSp, false)
	setActive(slot0.spMask, false)
	setActive(slot0.btnASHelp, false)
	setActive(slot0.commanderToggle, false)
	setActive(slot0.btnTry, false)
	setActive(slot0.limitList, false)
	setText(slot0._tf:Find("panel/formation_btn/text"), i18n("autofight_formation"))
	setText(slot0._tf:Find("panel/commander_btn/text"), i18n("autofight_cat"))
	setText(slot0._tf:Find("panel/title/Image/text"), i18n("fleet_select_title"))
	slot0:InitInteractable()
end

slot0.InitInteractable = function(slot0_1)
	onButton(slot0_1, slot0_1.btnGo, function ()
		slot0_1:OnCombat()
		slot0_1:OnHide()
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:OnHide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:OnHide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.toggleMask, function ()
		slot0_1:hideToggleMask()
	end, SFX_CANCEL)
end

slot0.SetFleets = function(slot0, slot1)
	slot0.selectIds = {
		[FleetType.Normal] = {
			1
		},
		[FleetType.Submarine] = {}
	}
	slot0.fleets = _(_.values(slot1)):chain():filter(function (slot0)
		return slot0:isRegularFleet()
	end):sort(function (slot0, slot1)
		return slot0.id < slot1.id
	end):value()
end

slot0.SetSettings = function(slot0, slot1, slot2, slot3, slot4, slot5)
	slot0.groupNum = slot1
	slot0.submarineNum = slot2
	slot0.stageID = slot3
	slot0.system = slot4
	slot0.actID = slot5
end

slot0.UpdateView = function(slot0)
	slot0:clearFleets()
	slot0:UpdateFleets()
end

slot0.getLimitNums = function(slot0, slot1)
	local slot3
	slot2 = 0
	slot3 = FleetType.Normal

	if slot1 == slot3 then
		slot2 = slot0.groupNum
	else
		slot3 = FleetType.Submarine

		if slot1 == slot3 then
			slot2 = slot0.submarineNum
		end
	end

	return slot2 or 0
end

slot0.UpdateFleets = function(slot0)
	for slot4, slot5 in pairs(slot0.tfFleets) do
		for slot9 = 1, #slot5 do
			slot0:updateFleet(slot4, slot9)
		end
	end
end

slot0.showToggleMask = function(slot0_1, slot1_1, slot2_1)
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

slot0.hideToggleMask = function(slot0)
	setActive(slot0.toggleMask, false)
end

slot0.updateFleet = function(slot0_1, slot1_1, slot2_1)
	local slot3, slot6, slot7, slot8, slot9, slot10, slot11, slot15, slot18, slot12_1, slot13_1
	slot3 = slot2_1 <= slot0_1:getLimitNums(slot1_1)
	slot6 = slot0_1:getFleetById(slot0_1.selectIds[slot1_1][slot2_1])
	slot7 = slot0_1.tfFleets[slot1_1][slot2_1]
	slot8 = findTF(slot7, "bg/name")
	slot9 = slot7:Find(TeamType.Main)
	slot10 = slot7:Find(TeamType.Vanguard)
	slot11 = slot7:Find(TeamType.Submarine)

	setActive(slot7:Find("btn_recom"), false)

	slot12_1 = slot7:Find("btn_clear")

	setActive(slot12_1, false)

	slot13_1 = slot7:Find("btn_select")

	setActive(slot13_1, slot3)

	slot15 = slot7:Find("commander")

	setActive(slot7:Find("selected"), false)
	setText(slot8, "")

	if slot9 then
		slot18 = slot3 and slot6

		setActive(slot9, slot18)
	end

	if slot10 then
		slot18 = slot3 and slot6

		setActive(slot10, slot18)
	end

	if slot11 then
		setActive(slot11, slot3 and slot6)
	end

	if slot3 and slot6 then
		setText(slot8, slot6 and slot6:GetName() or "")

		if slot1_1 == FleetType.Submarine then
			slot0_1:updateShips(slot11, slot6.subShips, slot6.id, TeamType.Submarine)
		else
			slot0_1:updateShips(slot9, slot6.mainShips, slot6.id, TeamType.Main)
			slot0_1:updateShips(slot10, slot6.vanguardShips, slot6.id, TeamType.Vanguard)
		end
	end

	onButton(slot0_1, slot13_1, function ()
		local slot0
		slot0_1.toggleList.position = (slot13_1.position + slot12_1.position) / 2
		slot0_1.toggleList.anchoredPosition = slot0_1.toggleList.anchoredPosition + Vector2(-slot0_1.toggleList.rect.width / 2, -slot13_1.rect.height / 2)
		slot0 = slot0_1

		slot0:showToggleMask(slot1_1, function (slot0)
			slot0_1:hideToggleMask()
			slot0_1:selectFleet(slot1_1, slot2_1, slot0)
		end)
	end, SFX_UI_CLICK)
end

slot0.getFleetById = function(slot0, slot1_1)
	return _.detect(slot0.fleets, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0.updateShips = function(slot0, slot1, slot2, slot3, slot4)
	local slot10, slot11, slot12
	removeAllChildren(slot1)

	slot5 = getProxy(BayProxy)

	for slot9 = 1, 3 do
		slot11 = slot5
		slot10 = slot5.getShipById(slot11, slot2[slot9])

		if slot10 then
			slot12 = cloneTplTo(slot10 and slot0.tfShipTpl, slot1)

			setActive(slot12, true)

			if slot10 then
				updateShip(slot12, slot10)
				setActive(slot12:Find("event_block"), false)
			end

			setActive(slot12:Find("ship_type"), false)
		end
	end
end

slot0.selectFleet = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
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

	slot4[slot2] = slot3

	slot0:updateFleet(slot1, slot2)
end

slot0.clearFleets = function(slot0_1)
	for slot4, slot5 in pairs(slot0_1.tfFleets) do
		_.each(slot5, function (slot0)
			slot0_1:clearFleet(slot0)
		end)
	end
end

slot0.clearFleet = function(slot0, slot1)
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

slot0.OnShow = function(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	setActive(slot0._tf, true)
end

slot0.OnHide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.viewParent._tf)
	setActive(slot0._tf, false)
end

slot0.OnCombat = function(slot0)
	slot0:emit(ActivityMediator.GO_SINGLE_PRECOMBAT, {
		system = slot0.system,
		stageId = slot0.stageID,
		activityID = slot0.actID,
		fleets = {
			slot0.fleets[slot0.selectIds[FleetType.Normal][1]]
		}
	})
end

return slot0
