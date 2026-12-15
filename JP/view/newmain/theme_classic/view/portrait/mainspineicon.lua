slot0 = class("MainSpineIcon", import(".MainBaseIcon"))

slot0.Resume = function(slot0)
	if slot0.spineChar and slot0.spineChar:GetPauseStatue() ~= nil and not IsNil(slot0.spineChar:GetAnimationState()) then
		slot0.spineChar:Resume()
	end
end

slot0.Pause = function(slot0)
	if slot0.spineChar and slot0.spineChar:GetPauseStatue() ~= nil and not IsNil(slot0.spineChar:GetAnimationState()) then
		slot0.spineChar:Pause()
	end
end

slot0.Load = function(slot0_1, slot1_1)
	local slot2
	slot0_1.loading = true
	slot0_1.spineChar = SpineAnimChar.New()
	slot2 = slot0_1.spineChar

	slot2:SetPaint(slot1_1)

	slot2 = slot0_1.spineChar

	slot2:Load(true, function (slot0_2)
		local slot1
		if slot0_1.exited then
			slot0_1:Unload()

			return
		end

		slot0_1.loading = false
		slot0_1.shipModel = slot0_2:GetModel()

		LeanTween.cancel(slot0_1.shipModel)
		slot0_2:SetNormalAction("normal")
		slot0_2:SetAction("normal", 0)
		slot0_2:SetLocalScale(Vector3(0.75, 0.75, 1))

		slot1 = pg.ship_spine_shift[slot1_1]

		slot0_2:SetParent(slot0_1._tf)
		slot0_2:SetLocalPosition(Vector3(slot1 and slot1.mainui_shift[1] or 0, -130 + (slot1 and slot1.mainui_shift[2] or 0), 0))
		onNextTick(function ()
			slot0_2:Resume()
		end)
	end)

	slot0_1.name = slot1_1
end

slot0.Unload = function(slot0)
	if slot0.spineChar then
		slot0.spineChar:Resume()
		slot0.spineChar:Dispose()

		slot0.spineChar = nil
	end

	slot0.name = nil
	slot0.shipModel = nil
	slot0.spineAnim = nil
end

return slot0
