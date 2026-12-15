slot0 = class("WSFleetPanel", import("...BaseEntity"))
slot0.Fields = {
	map = "table",
	onCancel = "function",
	btnGo = "userdata",
	transform = "userdata",
	toggles = "table",
	rtLimitTips = "userdata",
	btnBack = "userdata",
	toggleList = "userdata",
	toggleMask = "userdata",
	rtShipTpl = "userdata",
	rtEmptyTpl = "userdata",
	fleets = "table",
	onConfirm = "function",
	rtFleets = "table",
	rtLimitElite = "userdata",
	rtLimit = "userdata",
	selectIds = "table"
}

slot0.Setup = function(slot0)
	pg.DelegateInfo.New(slot0)
	slot0:Init()
end

slot0.Dispose = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	slot0:Clear()
end

slot0.Init = function(slot0)
	slot1 = slot0.transform
	slot0.rtShipTpl = slot1:Find("panel/shiptpl")
	slot0.rtEmptyTpl = slot1:Find("panel/emptytpl")
	slot5 = slot1.Find
	slot0.rtFleets = {
		[FleetType.Normal] = {
			slot1:Find("panel/bg/content/fleet/1"),
			slot1:Find("panel/bg/content/fleet/2"),
			slot1:Find("panel/bg/content/fleet/3"),
			slot1:Find("panel/bg/content/fleet/4")
		},
		[FleetType.Submarine] = {
			slot5(slot1, "panel/bg/content/sub/1")
		}
	}
	slot0.rtLimit = slot1:Find("panel/limit")
	slot0.rtLimitElite = slot1:Find("panel/limit_elite")
	slot0.rtLimitTips = slot1:Find("panel/limit_tip")
	slot0.btnBack = slot1:Find("panel/btnBack")
	slot0.btnGo = slot1:Find("panel/start_button")
	slot0.toggleMask = slot1:Find("mask")
	slot0.toggleList = slot1:Find("mask/list")
	slot0.toggles = {}

	for slot5 = 0, slot0.toggleList.childCount - 1 do
		table.insert(slot0.toggles, slot0.toggleList:Find("item" .. slot5 + 1))
	end

	setActive(slot0.rtShipTpl, false)
	setActive(slot0.rtEmptyTpl, false)
	setActive(slot0.toggleMask, false)
end

slot0.UpdateMulti = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot5, slot9, slot10, slot11
	slot0_1.map = slot1
	slot0_1.fleets = _(_.values(slot2)):chain():filter(function (slot0)
		return slot0:isRegularFleet()
	end):sort(function (slot0, slot1)
		return slot0.id < slot1.id
	end):value()
	slot0_1.selectIds = {
		[FleetType.Normal] = {},
		[FleetType.Submarine] = {}
	}
	slot4 = ipairs
	slot5 = slot3 or {}

	for slot7, slot8 in slot4(slot5) do
		slot9 = slot0_1:getFleetById(slot8)

		if slot9 then
			slot10 = slot9:getFleetType()
			slot11 = slot0_1.selectIds[slot10]

			if #slot11 < slot0_1:getLimitNums(slot10) then
				table.insert(slot11, slot8)
			end
		end
	end

	setActive(slot0_1.rtLimitElite, false)
	setActive(slot0_1.rtLimitTips, false)
	setActive(slot0_1.rtLimit, true)
	onButton(slot0_1, slot0_1.btnGo, function ()
		slot0_1.onConfirm(slot0_1:getSelectIds())
	end, SFX_UI_WEIGHANCHOR_GO)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1.onCancel()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.transform, function ()
		slot0_1.onCancel()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1.toggleMask, function ()
		slot0_1:hideToggleMask()
	end, SFX_CANCEL)
	slot0_1:clearFleets()
	slot0_1:updateFleets()
	slot0_1:updateLimit()
end

slot0.getFleetById = function(slot0, slot1_1)
	return _.detect(slot0.fleets, function (slot0)
		return slot0.id == slot1_1
	end)
end

slot0.getLimitNums = function(slot0, slot1)
	slot2 = 0

	if slot1 == FleetType.Normal then
		slot2 = 4
	elseif slot1 == FleetType.Submarine then
		slot2 = 1
	end

	return slot2
end

slot0.getSelectIds = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in pairs(slot0.selectIds) do
		for slot10, slot11 in ipairs(slot6) do
			if slot11 > 0 then
				table.insert(slot1, slot11)
			end
		end
	end

	_.sort(slot1, function (slot0, slot1)
		return slot0 < slot1
	end)

	return slot1
end

slot0.updateFleets = function(slot0)
	for slot4, slot5 in pairs(slot0.rtFleets) do
		for slot9 = 1, #slot5 do
			slot0:updateFleet(slot4, slot9)
		end
	end
end

slot0.updateLimit = function(slot0)
	slot5 = slot0.rtLimit

	setText(slot5:Find("number"), string.format("%d/%d", #_.filter(slot0.selectIds[FleetType.Normal], function (slot0)
		return slot0 > 0
	end), slot0:getLimitNums(FleetType.Normal)))

	slot6 = slot0.rtLimit

	setText(slot6:Find("number_sub"), string.format("%d/%d", #_.filter(slot0.selectIds[FleetType.Submarine], function (slot0)
		return slot0 > 0
	end), slot0:getLimitNums(FleetType.Submarine)))
end

slot0.selectFleet = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	if fleetId ~= slot3 then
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
		slot0:updateLimit()
	end
end

slot0.updateFleet = function(slot0_1, slot1_1, slot2_1)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot13, slot15, slot16, slot19, slot12_1, slot14_1
	slot5 = slot0_1:getFleetById(slot0_1.selectIds[slot1_1][slot2_1])
	slot6 = slot2_1 <= slot0_1:getLimitNums(slot1_1)
	slot7 = slot0_1.rtFleets[slot1_1][slot2_1]
	slot8 = slot7:Find("bg/name")
	slot9 = slot7:Find("main")
	slot10 = slot7:Find("vanguard")
	slot11 = slot7:Find("sub")
	slot12_1 = slot7:Find("btn_select")
	slot13 = slot7:Find("btn_recom")
	slot14_1 = slot7:Find("btn_clear")
	slot15 = slot7:Find("blank")
	slot16 = slot7:Find("selected")

	setText(slot8, "")
	setActive(slot16, false)
	setActive(slot12_1, slot6)
	setActive(slot14_1, slot6)
	setActive(slot13, false)
	setActive(slot15, not slot6)

	if slot9 then
		slot19 = slot6 and slot5

		setActive(slot9, slot19)
	end

	if slot10 then
		slot19 = slot6 and slot5

		setActive(slot10, slot19)
	end

	if slot11 then
		setActive(slot11, slot6 and slot5)
	end

	if slot6 then
		if slot5 then
			setText(slot8, slot5.name == "" and Fleet.DEFAULT_NAME[slot5.id] or slot5.name)

			if slot1_1 == FleetType.Submarine then
				slot0_1:updateShips(slot11, slot5.subShips)
			else
				slot0_1:updateShips(slot9, slot5.mainShips)
				slot0_1:updateShips(slot10, slot5.vanguardShips)
			end
		end

		onButton(slot0_1, slot12_1, function ()
			local slot0
			slot0_1.toggleList.position = (slot12_1.position + slot14_1.position) / 2
			slot0_1.toggleList.anchoredPosition = slot0_1.toggleList.anchoredPosition + Vector2(-slot0_1.toggleList.rect.width / 2, -slot12_1.rect.height / 2)
			slot0 = slot0_1

			slot0:showToggleMask(slot1_1, function (slot0)
				slot0_1:hideToggleMask()
				slot0_1:selectFleet(slot1_1, slot2_1, slot0)
			end)
		end, SFX_UI_CLICK)
		onButton(slot0_1, slot14_1, function ()
			slot0_1:selectFleet(slot1_1, slot2_1, 0)
		end, SFX_UI_CLICK)
	end
end

slot0.updateShips = function(slot0, slot1, slot2_1)
	local slot3
	slot3 = UIItemList.New(slot1, slot0.rtShipTpl)

	slot3:make(function (slot0, slot1, slot2)
		local slot4, slot5, slot6
		if slot0 == UIItemList.EventUpdate then
			slot4 = getProxy(BayProxy):getShipById(slot2_1[slot1 + 1])

			updateShip(slot2, slot4)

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
end

slot0.showToggleMask = function(slot0, slot1_1, slot2_1)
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

				setActive(slot8:Find("selected"), slot13)
				setActive(slot8:Find("text"), not slot13)
				setActive(slot8:Find("text_selected"), slot13)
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

slot0.hideToggleMask = function(slot0)
	setActive(slot0.toggleMask, false)
end

slot0.clearFleets = function(slot0_1)
	for slot4, slot5 in pairs(slot0_1.rtFleets) do
		_.each(slot5, function (slot0)
			slot0_1:clearFleet(slot0)
		end)
	end
end

slot0.clearFleet = function(slot0, slot1)
	local slot2, slot3, slot4
	slot2 = slot1:Find("main")
	slot3 = slot1:Find("vanguard")
	slot4 = slot1:Find("sub")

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

return slot0
