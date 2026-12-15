local slot0, slot1, slot2_0
ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleDataFunction
slot2_0 = class("BattleKizunaJammingView")
slot0.Battle.BattleKizunaJammingView = slot2_0
slot2_0.__name = "BattleKizunaJammingView"
slot2_0.COUNT = 3
slot2_0.EXPAND_DURATION = 5

slot2_0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0._hitCount = 0
end

slot2_0.ConfigCallback = function(slot0, slot1)
	slot0._callback = slot1

	slot0:init()
end

slot2_0.init = function(slot0_1)
	local slot1
	slot0_1.eventTriggers = {}
	slot0_1._blocker = slot0_1._tf:Find("KizunaAiBlocker")
	slot1 = GetOrAddComponent(slot0_1._blocker, "EventTriggerListener")
	slot0_1.eventTriggers[slot1] = true

	slot1:AddPointDownFunc(function ()
		slot0_1._hitCount = slot0_1._hitCount + 1

		if slot2_0.COUNT <= slot0_1._hitCount then
			slot0_1:Eliminate(true)
		else
			setActive(slot0_1._blocker:Find("normal"), false)
			setActive(slot0_1._blocker:Find("hitted"), true)
			LeanTween.cancel(go(slot0_1._blocker))
			slot0_1:ClickEase()
		end
	end)
	slot1:AddPointUpFunc(function ()
		if slot0_1._hitCount < slot2_0.COUNT then
			setActive(slot0_1._blocker:Find("normal"), true)
			setActive(slot0_1._blocker:Find("hitted"), false)
		end
	end)
end

slot2_0.Active = function(slot0)
	LeanTween.scale(slot0._blocker, Vector3(1, 1, 0), (1 - slot0._blocker.localScale.x) * slot2_0.EXPAND_DURATION)
end

slot2_0.Pause = function(slot0)
	LeanTween.cancel(go(slot0._blocker))
end

slot2_0.ClickEase = function(slot0_1)
	local slot2
	slot2 = slot0_1._blocker.localScale.x - 0.05

	LeanTween.scale(slot0_1._blocker, Vector3(slot2, slot2, 0), 0.03):setOnComplete(System.Action(function ()
		slot0_1:Active()
	end))
end

slot2_0.Eliminate = function(slot0_1, slot1)
	LeanTween.cancel(go(slot0_1._blocker))
	setActive(slot0_1._blocker:Find("normal"), not slot1)
	setActive(slot0_1._blocker:Find("hitted"), slot1)
	LeanTween.scale(slot0_1._blocker, Vector3(0, 0, 0), 0.1):setOnComplete(System.Action(function ()
		slot0_1._callback()
	end))
end

slot2_0.Dispose = function(slot0)
	if slot0.eventTriggers then
		for slot4, slot5 in pairs(slot0.eventTriggers) do
			ClearEventTrigger(slot4)
		end

		slot0.eventTriggers = nil
	end

	LeanTween.cancel(go(slot0._blocker))
end
