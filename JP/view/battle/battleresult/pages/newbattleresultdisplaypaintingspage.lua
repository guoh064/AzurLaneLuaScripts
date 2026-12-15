local slot0_0, slot1_0, slot2_0
slot0_0 = class("NewBattleResultDisplayPaintingsPage", import("view.base.BaseSubView"))
slot1_0 = 6
slot2_0 = 295

slot0_0.getUIName = function(slot0)
	return "NewBattleResultDisplayPaintingsPages"
end

slot0_0.OnLoaded = function(slot0)
	slot0.slots = {
		slot0._tf:Find("tpl")
	}
	slot0.defaultPaintingPosition = slot0._tf:Find("tpl/mask/painting").anchoredPosition
end

slot0_0.StaticGetFinalExpandPosition = function(slot0)
	if slot0 <= slot1_0 then
		return slot0_0.StaticGetExpandPosition(slot0, slot1_0 - 1)
	else
		return slot0_0.StaticGetExpandPosition(slot0, slot0 - 1) - (slot0 - slot1_0) * Vector2(slot2_0, 0)
	end
end

slot0_0.StaticGetExpandPosition = function(slot0, slot1)
	local slot3
	slot3 = slot1 % 2 ~= 0
	slot4 = nil

	return ((slot0 > 6 and slot0 % 2 == 0 or slot0 <= 6) and (slot3 and Vector2(-730, 72) or Vector2(-457, -72)) or slot3 and Vector2(-751, -72) or Vector2(-437, 72)) + Vector2(590, 0) * (math.ceil(slot1 / 2) - 1)
end

slot0_0.GetExpandPosition = function(slot0, slot1, slot2)
	return slot0_0.StaticGetExpandPosition(slot1, slot2)
end

slot0_0.GetShrinkPosition = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot0:GetExpandPosition(slot1, slot2)
	slot4 = slot2 % 2 ~= 0
	slot5 = Vector2(-125, -936)

	if slot1 > 6 and slot1 % 2 == 0 or slot1 <= 6 then
		return slot4 and slot3 - slot5 or slot3 + slot5
	else
		return slot4 and slot3 + slot5 or slot3 - slot5
	end
end

slot0_0.SetUp = function(slot0_1, slot1_1)
	slot0_1:Show()

	slot0_1.displayShips = slot0_1:ReSortFleetShips()

	seriesAsync({
		function (slot0)
			slot0_1:InitMainFleetShips(slot0)
		end,
		function (slot0)
			slot0_1:DisplayMainFleet(slot0)
		end,
		function (slot0)
			slot0_1:MoveMainFleetShips(slot0)
		end,
		function (slot0)
			slot0_1:InitSubFleetShips(slot0)
		end,
		function (slot0)
			slot0_1:DisplaySubFleet(slot0)
		end,
		function (slot0)
			onDelayTick(slot0, 0.5)
		end
	}, function ()
		slot1_1()
	end)
end

slot0_0.ReSortFleetShips = function(slot0)
	local slot1, slot8, slot10
	slot1 = slot0.contextData.oldMainShips
	slot4, slot5, slot6, slot7 = NewBattleResultUtil.SeparateMvpShip(slot1, slot0.contextData.statistics.mvpShipID, slot0.contextData.statistics._flagShipID)
	slot8 = {}

	if slot7 ~= nil then
		slot10 = ShipType.GetTeamFromShipType(ys.Battle.BattleDataFunction.GetPlayerShipTmpDataFromID(slot7.configId).type)

		if slot10 == TeamType.Vanguard then
			NewBattleResultUtil.SpecialInsertItem(slot8, slot6, slot5, slot4, slot7)
		elseif slot10 == TeamType.Main then
			NewBattleResultUtil.SpecialInsertItem(slot8, slot6, slot4, slot5, slot7)
		elseif slot10 == TeamType.Submarine then
			NewBattleResultUtil.SpecialInsertItem(slot8, slot4, slot5, slot6, slot7)
		end
	else
		slot8 = slot1
	end

	return slot8
end

slot0_0.InitSubFleetShips = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot8
	if slot0_1.exited then
		return
	end

	slot2 = slot0_1.displayShips

	if #slot2 <= slot1_0 then
		slot1_1()

		return
	end

	slot3 = #slot2 - slot1_0

	for slot7 = 1, slot3 do
		if slot0_1.slots[slot7] then
			slot0_1:RevertPainting(slot0_1.slots[slot7])
			retPaintingPrefab(slot0_1.slots[slot7]:Find("mask/painting"), slot2[slot7]:getPainting())
		end
	end

	slot4 = {}
	slot8 = #slot2

	for slot8 = slot1_0 + 1, math.max(slot1_0, slot8) do
		local slot9_1, slot10_1
		slot9_1 = Object.Instantiate(slot0_1.slots[1], slot0_1.slots[1].parent)

		table.insert(slot0_1.slots, slot9_1)

		slot10_1 = slot2[slot8]
		slot9_1.localPosition = slot0_1:GetExpandPosition(#slot2, slot8)

		table.insert(slot4, function (slot0)
			setPaintingPrefabAsync(slot9_1:Find("mask/painting"), slot10_1:getPainting(), "biandui", slot0)
			slot0_1:AdjustPainting(slot9_1, slot10_1)
		end)
	end

	parallelAsync(slot4, function ()
		onDelayTick(slot1_1, 0.05)
	end)
end

slot0_0.DisplaySubFleet = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot8
	if slot0_1.exited then
		return
	end

	slot0_1:EffectSlots(false)

	slot2 = slot0_1.displayShips

	if #slot2 <= slot1_0 then
		slot1_1()

		return
	end

	slot3 = {}
	slot4 = #slot2 - slot1_0
	slot8 = #slot2

	for slot8 = slot1_0 + 1, math.max(slot1_0, slot8) do
		local slot9_1, slot10_1, slot11_1
		slot9_1 = slot0_1.slots[slot8]
		slot10_1 = slot0_1:GetExpandPosition(#slot2, slot8).x
		slot11_1 = slot10_1 - slot4 * slot2_0

		table.insert(slot3, function (slot0)
			local slot1
			if slot0_1.exited then
				return
			end

			slot1 = LeanTween.value(slot9_1.gameObject, slot10_1, slot11_1, 0.3)
			slot1 = slot1:setOnUpdate(System.Action_float(function (slot0)
				slot9_1.localPosition = Vector3(slot0, slot9_1.localPosition.y, 0)
			end))

			slot1:setEase(LeanTweenType.easeOutQuad)
			onDelayTick(function ()
				if slot0_1.exited then
					return
				end

				setActive(slot9_1:Find("mask/blink"), true)
			end, 0.15)
			onDelayTick(function ()
				if slot0_1.exited then
					return
				end

				setActive(slot9_1:Find("mask/blink"), false)
			end, 0.2)
			onDelayTick(slot0, 0.1)
		end)
	end

	seriesAsync(slot3, function ()
		slot0_1:EffectSlots(true)
		slot1_1()
	end)
end

slot0_0.EffectSlots = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.slots) do
		if not IsNil(slot6) then
			setActive(slot6:Find("effect"), slot1)
		end
	end
end

slot0_0.MoveMainFleetShips = function(slot0_1, slot1_1)
	local slot3, slot2_1, slot4_1
	if slot0_1.exited then
		return
	end

	slot2_1 = #slot0_1.displayShips

	if slot2_1 <= slot1_0 then
		slot1_1()

		return
	end

	slot3 = {}
	slot4_1 = slot2_1 - slot1_0

	for slot8_1, slot9_1 in ipairs(slot0_1.slots) do
		table.insert(slot3, function (slot0)
			local slot1
			slot1 = slot0_1:GetExpandPosition(slot2_1, slot8_1).x

			LeanTween.value(slot9_1.gameObject, slot1, slot1 - slot4_1 * slot2_0, 0.3):setOnUpdate(System.Action_float(function (slot0)
				slot9_1.localPosition = Vector3(slot0, slot9_1.localPosition.y, 0)
			end)):setEase(LeanTweenType.easeOutQuad):setOnComplete(System.Action(slot0))
		end)
	end

	parallelAsync(slot3, function ()
	end)
	onDelayTick(function ()
		if slot0_1.exited then
			return
		end

		slot1_1()

		for slot3 = 1, slot4_1 do
			if slot0_1.slots[slot3] then
				setActive(slot0_1.slots[slot3], false)
			end
		end
	end, 0.05)
end

slot0_0.DisplayMainFleet = function(slot0_1, slot1_1)
	local slot2, slot6, slot3_1, slot4_1, slot5_1
	if slot0_1.exited then
		return
	end

	slot2 = {}
	slot3_1 = slot1_0 - #slot0_1.slots
	slot4_1 = #slot0_1.displayShips

	for slot8_1, slot9_1 in ipairs(slot0_1.slots) do
		table.insert(slot2, function (slot0)
			local slot1, slot2, slot3, slot4
			if slot0_1.exited then
				return
			end

			slot1 = slot3_1 + slot8_1
			slot2 = slot0_1
			slot3 = slot0_1
			slot4 = LeanTween.value(slot9_1.gameObject, slot3:GetShrinkPosition(slot4_1, slot1), slot2:GetExpandPosition(slot4_1, slot1), 0.29)

			slot4:setOnUpdate(System.Action_UnityEngine_Vector2(function (slot0)
				slot9_1.localPosition = slot0
			end))
			onNextTick(slot0)
		end)
	end

	slot5_1 = 0
	slot6 = Timer.New(function ()
		if slot0_1.exited then
			return
		end

		for slot3, slot4 in ipairs(slot0_1.slots) do
			setActive(slot4:Find("mask/blink"), slot5_1 % 2 ~= 0 == (slot3 % 2 ~= 0))
		end

		slot5_1 = slot5_1 + 1
	end, 0.059, 5)

	slot6:Start()

	slot6 = Timer.New(function ()
		if slot0_1.exited then
			return
		end

		for slot3, slot4 in ipairs(slot0_1.slots) do
			setActive(slot4:Find("mask/blink"), false)
		end
	end, 0.3, 1)

	slot6:Start()
	seriesAsync(slot2, function ()
		slot0_1:EffectSlots(true)
		onDelayTick(slot1_1, 0.5)
	end)
end

slot0_0.InitMainFleetShips = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot0_1.displayShips
	slot3 = math.min(slot1_0, #slot2)

	for slot7 = 2, slot3 do
		table.insert(slot0_1.slots, Object.Instantiate(slot0_1.slots[1], slot0_1.slots[1].parent))
	end

	slot4 = {}
	slot5 = slot1_0 - slot3

	for slot9 = 1, slot3 do
		local slot10_1, slot11_1
		slot10_1 = slot2[slot9]
		slot11_1 = slot0_1.slots[slot9]
		slot11_1.localPosition = slot0_1:GetShrinkPosition(#slot2, slot5 + slot9)

		table.insert(slot4, function (slot0)
			if slot0_1.exited then
				return
			end

			setPaintingPrefabAsync(slot11_1:Find("mask/painting"), slot10_1:getPainting(), "biandui", slot0)
			slot0_1:AdjustPainting(slot11_1, slot10_1)
		end)
	end

	parallelAsync(slot4, slot1)
end

slot0_0.AdjustPainting = function(slot0, slot1, slot2)
	local slot4, slot5, slot6
	slot3 = slot1:Find("mask/painting")
	slot4 = pg.ship_skin_newmainui_shift[slot2:getSkinId()]

	if slot4 then
		slot5 = slot4.battle_result_display_shift
		slot6 = slot3:GetComponent(typeof(RectTransform))
		slot6.anchoredPosition = Vector2(slot5[1] + slot0.defaultPaintingPosition.x, slot5[2] + slot0.defaultPaintingPosition.y)
		slot7 = slot5[4]
		slot6.localScale = Vector3(slot7, slot7, 1)
		slot8 = slot6.localEulerAngles
		slot6.localEulerAngles = Vector3(slot8.x, slot8.y, slot5[5] and slot5[5] or 0)
	end
end

slot0_0.RevertPainting = function(slot0, slot1)
	slot3 = slot1:Find("mask/painting"):GetComponent(typeof(RectTransform))
	slot3.anchoredPosition = slot0.defaultPaintingPosition
	slot3.localScale = Vector3(1, 1, 1)
	slot3.localEulerAngles = Vector3(0, 0, 0)
end

slot0_0.OnDestroy = function(slot0)
	local slot1, slot7
	slot0.exited = true

	if slot0:isShowing() then
		slot0:Hide()
	end

	slot1 = slot0.displayShips
	slot1 = slot1 or {}
	slot2 = ipairs
	slot3 = slot0.slots or {}

	for slot5, slot6 in slot2(slot3) do
		if slot6 then
			slot7 = slot6:Find("mask/painting")

			if slot7 and slot1[slot5] and slot7:Find("fitter").childCount > 0 then
				slot0:RevertPainting(slot6)
				retPaintingPrefab(slot7, slot1[slot5]:getPainting())
			end
		end

		if slot6 and LeanTween.isTweening(slot6.gameObject) then
			LeanTween.cancel(slot6.gameObject)
		end
	end
end

return slot0_0
