local slot0_0
slot0_0 = class("PlayerVitaeDockyardScene", import("view.ship.DockyardScene"))

slot0_0.SortShips = function(slot0, slot1)
	local slot3, slot5, slot4_1
	slot3 = getProxy(PlayerProxy):getRawData().characters
	slot4_1 = {}
	slot5 = #slot3 + 1

	for slot9, slot10 in ipairs(slot3) do
		slot4_1[slot10] = slot5 - slot9
	end

	table.insert(slot1, 1, function (slot0)
		return slot0:isActivityNpc() and 0 or 1
	end)
	table.insert(slot1, function (slot0)
		return -(slot4_1[slot0.id] or 0)
	end)
	table.sort(slot0.shipVOs, CompareFuncs(slot1))
end

slot0_0.init = function(slot0)
	local slot1, slot2, slot6, slot7
	slot0_0.super.init(slot0)

	slot0.selectedMarks = {}
	slot1 = ipairs
	slot2 = slot0.contextData.selectedMarks or {}

	for slot4, slot5 in slot1(slot2) do
		slot6, slot7 = ShipPhantom.UnpackMark(slot5)

		if slot7 == 0 then
			table.insert(slot0.selectedIds, slot6)
		else
			table.insert(slot0.selectedMarks, slot5)
		end
	end

	slot0.contextData.selectedMarks = nil

	setActive(slot0.togglePhantom, true)
end

slot0_0.OnClickPhantom = function(slot0, slot1)
	if slot1.phantomId == 0 then
		slot0:selectShip(slot1)
	else
		slot0:selectPhantom(slot1)
	end
end

slot0_0.selectPhantom = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6, slot7
	slot2 = slot1_1:GetShipPhantomMark()
	slot3 = false
	slot4 = nil

	for slot8, slot9 in ipairs(slot0_1.selectedMarks) do
		if slot9 == slot2 then
			slot3 = true
			slot4 = slot8

			break
		end
	end

	if slot3 or slot0_1.selectedMax == 1 and slot0_1:GetSelectCount() > 0 then
		slot4 = defaultValue(slot4, 1)
		slot5 = getProxy(BayProxy)
		slot6, slot7 = slot0_1.onCancelShip(slot5:GetShipPhantom(slot0_1.selectedMarks[slot4]), function ()
			if not slot0_1.exited then
				return
			end

			slot0_1:selectPhantom(slot1_1)
		end, slot0_1.selectedMarks)

		if not slot6 then
			if slot7 then
				pg.TipsMgr.GetInstance():ShowTips(slot7)
			end

			return
		end

		table.remove(slot0_1.selectedMarks, slot4)
	end

	if not slot3 then
		slot5, slot6 = slot0_1.checkShip(slot1_1, function ()
			if slot0_1.exited then
				return
			end

			slot0_1:selectPhantom(slot1_1)
		end, slot0_1.selectedMarks)

		if not slot5 then
			if slot6 then
				pg.TipsMgr.GetInstance():ShowTips(slot6)
			end

			return
		end

		if slot0_1.selectedMax == 0 or slot0_1:GetSelectCount() < slot0_1.selectedMax then
			table.insert(slot0_1.selectedMarks, slot2)
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("ship_dockyardScene_error_choiseRoleLess", slot0_1.selectedMax))

			return
		end
	end

	slot0_1:updateSelected()

	if slot0_1.contextData.mode == slot0_0.MODE_DESTROY then
		slot0_1:updateDestroyRes()
	elseif slot0_1.contextData.mode == slot0_0.MODE_MOD then
		slot0_1:updateModAttr()
	end

	slot0_1:UpdateGuildViewEquipmentsBtn()
end

slot0_0.GetSelectCount = function(slot0)
	return #slot0.selectedIds + #slot0.selectedMarks
end

slot0_0.GetConfirmSelect = function(slot0)
	local slot1
	slot1 = {}

	for slot5, slot6 in ipairs(slot0.selectedIds) do
		table.insert(slot1, ShipPhantom.PackMark(slot6, 0))
	end

	table.insertto(slot1, slot0.selectedMarks)

	return slot1
end

return slot0_0
