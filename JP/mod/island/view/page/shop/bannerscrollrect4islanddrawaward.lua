local slot0_0
slot0_0 = class("BannerScrollRect4IslandDrawAward", import("view.newMain.page.BannerScrollRect"))

slot0_0.UpdateDotPosition = function(slot0, slot1, slot2)
end

slot0_0.TriggerDot = function(slot0, slot1, slot2)
	slot1:GetComponent(typeof(LayoutElement)).preferredWidth = slot2 and 26 or 8

	setActive(slot1:Find("dot"), not slot2)
	setActive(slot1:Find("line"), slot2)

	if slot2 then
		existCall(slot0.triggerDotCall, slot0.index)
	end
end

slot0_0.SetUp = function(slot0_1, slot1)
	slot0_0.super.SetUp(slot0_1)

	if slot1 and slot1 > 0 then
		slot0_1:Pause()

		slot0_1.uniqueLT = LeanTween.delayedCall(slot1, System.Action(function ()
			slot0_1:Resume()
		end))
	end
end

slot0_0.SetTriggerDotCall = function(slot0, slot1)
	slot0.triggerDotCall = slot1
end

slot0_0.Reset = function(slot0)
	slot0_0.super.Reset(slot0)

	slot0.triggerDotCall = nil
end

slot0_0.Dispose = function(slot0)
	slot0_0.super.Dispose(slot0)
end

return slot0_0
