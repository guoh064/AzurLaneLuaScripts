local slot0, slot1_0, slot2_0, slot3_0, slot4_0
slot0 = class("GuideUIFinder")

slot0.Ctor = function(slot0, slot1)
	slot0.queue = {}
end

slot0.Search = function(slot0, slot1)
	table.insert(slot0.queue, slot1)

	if #slot0.queue == 1 then
		slot0:Start()
	end
end

slot0.Start = function(slot0_1)
	local slot1_1, slot2_1
	if #slot0_1.queue <= 0 then
		return
	end

	slot1_1 = slot0_1.queue[1]

	slot0_1:Clear()

	slot2_1 = function()
		table.remove(slot0_1.queue, 1)
		slot0_1:Start()
	end

	if (slot1_1.delay or 0) > 0 then
		slot0_1.delayTimer = Timer.New(function ()
			slot0_1:AddSearchTimer(slot1_1, slot2_1)
		end, slot1_1.delay)

		slot0_1.delayTimer:Start()
	else
		slot0_1:AddSearchTimer(slot1_1, slot2_1)
	end
end

slot1_0 = function(slot0, slot1)
	local slot2, slot7, slot8
	slot2 = {}

	for slot6 = 0, slot0.childCount - 1 do
		slot7 = slot0:GetChild(slot6)
		slot8 = slot7:GetComponent(typeof(LayoutElement))

		if not IsNil(slot7) and go(slot7).activeInHierarchy and (not slot8 or not slot8.ignoreLayout) then
			table.insert(slot2, slot7)
		end
	end

	return slot1 and slot2[slot1 + 1] or slot2[#slot2]
end

slot2_0 = function(slot0)
	local slot1, slot2
	slot1 = slot0.path

	if string.match(slot1, "/CombatUI%(Clone%)/") then
		slot2 = slot1
		slot1 = string.gsub(slot1, "CombatUI%(Clone%)", "CombatUI" .. ys.Battle.BattleState.GetCombatSkinKey() .. "(Clone)")
	end

	slot2 = GameObject.Find(slot1)

	if slot2 and slot0.childIndex and slot0.childIndex == "#" then
		return slot1_0(slot2.transform)
	elseif slot2 and slot0.childIndex and slot0.childIndex == -999 then
		return slot1_0(slot2.transform, 0)
	elseif slot2 and slot0.childIndex and slot0.childIndex >= 0 then
		return slot1_0(slot2.transform, slot0.childIndex)
	elseif slot2 then
		return slot2.transform
	end

	return nil
end

slot3_0 = function(slot0)
	local slot1, slot7
	slot1 = slot2_0(slot0)

	if slot1 ~= nil then
		for slot5, slot6 in ipairs(slot0.conditionData) do
			slot7 = slot1:Find(slot6)

			if slot7 then
				return slot7
			end
		end
	end

	return nil
end

slot4_0 = function(slot0)
	local slot1
	slot1 = nil
	slot1 = (not slot0.conditionData or slot3_0(slot0)) and slot2_0(slot0)

	if slot1 then
		return slot1
	end

	return nil
end

slot0.AddSearchTimer = function(slot0_1, slot1_1, slot2_1)
	local slot3_1
	slot3_1 = 20
	slot0_1.timer = Timer.New(function ()
		local slot0
		slot3_1 = slot3_1 - 1

		if slot3_1 <= 0 then
			slot0_1:Clear()
			slot2_1()
			print("should exist ui node : " .. slot1_1.path)
			slot1_1.callback(nil)

			return
		end

		slot0 = slot4_0(slot1_1)

		if slot0 then
			slot0_1:Clear()
			slot2_1()
			slot1_1.callback(slot0)
		end
	end, 0.5, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0.SearchWithoutDelay = function(slot0, slot1)
	local slot2
	slot2 = slot2_0(slot1)

	slot0:Clear()
	slot1.callback(slot2)
end

slot0.Clear = function(slot0)
	if slot0.delayTimer then
		slot0.delayTimer:Stop()

		slot0.delayTimer = nil
	end

	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

return slot0
