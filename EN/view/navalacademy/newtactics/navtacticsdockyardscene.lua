local slot0_0
slot0_0 = class("NavTacticsDockyardScene", import("view.ship.DockyardScene"))

slot0_0.init = function(slot0)
	slot0_0.super.init(slot0)

	slot0.toggleTr = slot0._tf:Find("blur_panel/adapt/left_length/frame/toggle_nav")
	slot0.toggleOnTr = slot0.toggleTr:Find("on")
	slot0.toggleOffTr = slot0.toggleTr:Find("off")

	setActive(slot0.toggleTr, true)
end

slot0_0.didEnter = function(slot0_1)
	local slot2, slot3, slot1_1
	slot0_0.super.didEnter(slot0_1)

	slot1_1 = function()
		local slot0
		slot0 = slot0_1.isShowRecent

		setActive(slot0_1.toggleOnTr, slot0)
		setActive(slot0_1.toggleOffTr, not slot0)
	end

	slot0_1.isShowRecent = false

	onButton(slot0_1, slot0_1.toggleTr, function ()
		local slot0
		slot0 = slot0_1:CollectionRecentShips()

		if #slot0 <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("tactics_no_recent_ships"))

			return
		end

		slot0_1.isShowRecent = not slot0_1.isShowRecent
		slot0_0.ToggleOn = slot0_1.isShowRecent

		slot1_1()
		slot0_1:OnRecentShips(slot0)
	end, SFX_PANEL)

	if slot0_0.ToggleOn and #slot0_1:CollectionRecentShips() == 0 then
		slot2 = false
	end

	if slot2 then
		triggerButton(slot0_1.toggleTr)
	else
		slot3 = slot0_1:CollectionRecentShips()

		slot1_1()
		slot0_1:OnRecentShips(slot3)
	end
end

slot0_0.GetCard = function(slot0, slot1)
	return NavTacticsDockyardShipItem.New(slot1, slot0.contextData.hideTagFlags, slot0.contextData.blockTagFlags)
end

slot0_0.OnClickCard = function(slot0, slot1)
	if slot1.shipVO then
		slot0_0.super.OnClickCard(slot0, slot1)
	end
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	slot0_0.super.onUpdateItem(slot0, slot1, slot2)

	if slot0.isShowRecent and slot1 + 1 <= slot0.maxRecnetShipCnt then
		setActive(slot0.scrollItems[slot2].recentTr, slot0.shipVOs[slot1 + 1])
	end
end

slot0_0.OnRecentShips = function(slot0, slot1)
	slot0.recentShips = slot1

	if #slot0.recentShips > 0 then
		slot0:filter()
	end
end

slot0_0.updateShipCount = function(slot0, slot1)
	if slot0.isShowRecent and #slot0.recentShips > 0 then
		for slot5 = #slot0.recentShips + 1, slot0.maxRecnetShipCnt do
			table.insert(slot0.shipVOs, 1, false)
		end

		for slot5 = #slot0.recentShips, 1, -1 do
			table.insert(slot0.shipVOs, 1, slot0.recentShips[slot5])
		end

		slot0_0.super.updateShipCount(slot0, slot1)
	else
		slot0_0.super.updateShipCount(slot0, slot1)
	end
end

slot0_0.CollectionRecentShips = function(slot0)
	local slot1, slot2, slot7
	slot1 = {}
	slot2 = getProxy(NavalAcademyProxy):GetRecentShips()

	for slot6 = #slot2, 1, -1 do
		if #slot1 == slot0.maxRecnetShipCnt then
			break
		end

		slot7 = tonumber(slot2[slot6])

		if slot7 > 0 and slot0.shipVOsById[slot7] then
			table.insert(slot1, slot0.shipVOsById[slot7])
		end
	end

	return slot1
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)
	setActive(slot0.toggleTr, false)
end

return slot0_0
