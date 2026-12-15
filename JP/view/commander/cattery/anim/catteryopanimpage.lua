slot0 = class("CatteryOpAnimPage", import("....base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "CatteryOPAnimUI"
end

slot0.OnLoaded = function(slot0)
	slot0.homeExpAnim = CatteryAddHomeExpAnim.New(slot0._tf:Find("bg/single"))
	slot0.homeAndCommanderAnim = CattertAddHomeExpAndCommanderExpAnim.New(slot0._tf:Find("bg/both"))
end

slot0.OnInit = function(slot0)
end

slot0.AddPlan = function(slot0_1, slot1)
	local slot2, slot3, slot4, slot5, slot6_1
	slot0_1:RemoveTimer()
	slot0_1:Show()

	slot2, slot3, slot4, slot5 = slot0_1:ParseData(slot1)
	slot6_1 = nil
	slot6_1 = (#slot2 <= 0 or slot0_1.homeAndCommanderAnim) and slot0_1.homeExpAnim

	if slot0_1.player then
		slot0_1.player:Clear()

		if slot0_1.player ~= slot6_1 then
			slot0_1.player:Hide()
		end
	end

	slot0_1.doAnim = true

	slot6_1:Action(slot2, slot3, slot4, slot5, function ()
		slot0_1.doAnim = false

		if slot0_1.exited then
			return
		end

		slot0_1.timer = Timer.New(function ()
			if slot0_1.exited then
				return
			end

			slot6_1:Hide()
			slot0_1:Hide()
		end, 0.5, 1)

		slot0_1.timer:Start()
	end)

	slot0_1.player = slot6_1
end

slot0.ParseData = function(slot0, slot1)
	slot2 = false
	slot3 = false

	for slot7, slot8 in ipairs(slot1.awards) do
		if slot8.id == Item.COMMANDER_QUICKLY_TOOL_ID then
			slot2 = true
		end

		if slot8.id == PlayerConst.ResDormMoney then
			slot3 = true
		end
	end

	return slot1.commanderExps, slot1.homeExp, slot2, slot3
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.OnDestroy = function(slot0)
	slot0:RemoveTimer()

	slot0.doAnim = nil

	slot0.homeExpAnim:Dispose()
	slot0.homeAndCommanderAnim:Dispose()

	slot0.exited = true
end

return slot0
