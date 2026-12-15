slot0 = class("SummaryAnimationPage", import(".SummaryPage"))

slot0.OnInit = function(slot0)
	assert(false, "must be overwrite")
end

slot0.Show = function(slot0_1, slot1_1, slot2)
	setActive(slot0_1._tf, true)

	slot0_1.inAniming = true

	(slot2 or slot0_1._tf):GetComponent(typeof(DftAniEvent)):SetEndEvent(function (slot0)
		slot0_1.inAniming = nil

		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.inAnim = function(slot0)
	return slot0.inAniming
end

return slot0
