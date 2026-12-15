local slot0, slot1_0
slot0 = class("SummaryPageLoading", import(".SummaryPage"))
slot1_0 = 0.05

slot0.OnInit = function(slot0_1)
	slot0_1.textContainer = findTF(slot0_1._go, "texts")
	slot0_1.textTFs = {}

	eachChild(slot0_1.textContainer, function (slot0)
		setActive(slot0, false)
		table.insert(slot0_1.textTFs, 1, slot0)
	end)

	slot0_1.timers = {}

	setActive(slot0_1._go, false)
end

slot0.Show = function(slot0_1, slot1_1)
	local slot2
	slot0_1.inAniming = true

	setActive(slot0_1._tf, true)

	slot2 = {}

	for slot6_1, slot7_1 in ipairs(slot0_1.textTFs) do
		table.insert(slot2, function (slot0_2)
			slot0_1.timers[slot6_1] = Timer.New(function ()
				if slot0_1.timers[slot6_1] then
					slot0_1.timers[slot6_1]:Stop()

					slot0_1.timers[slot6_1] = nil
				end

				setActive(slot7_1, true)
				slot7_1:GetComponent(typeof(Typewriter)):setSpeed(0.015)
				slot0_2()
			end, slot1_0 * slot6_1, 1)

			slot0_1.timers[slot6_1]:Start()
		end)
	end

	table.insert(slot2, function (slot0)
		local slot1_2
		slot1_2 = slot0_1.textContainer:GetComponent(typeof(CanvasGroup))

		LeanTween.value(go(slot0_1.textContainer), 1, 0, 0.5):setOnUpdate(System.Action_float(function (slot0)
			slot1_2.alpha = slot0
		end)):setOnComplete(System.Action(slot0)):setDelay(0.6)
	end)
	seriesAsync(slot2, function ()
		slot0_1.inAniming = nil

		slot1_1()
	end)
end

slot0.Hide = function(slot0, slot1)
	slot0:Clear()
	setActive(slot0._tf, false)
	slot1()
end

slot0.inAnim = function(slot0)
	return slot0.inAniming
end

slot0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}
end

return slot0
