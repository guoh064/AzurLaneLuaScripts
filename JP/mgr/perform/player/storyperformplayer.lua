local slot0_0
slot0_0 = class("StoryPerformPlayer", import(".BasePerformPlayer"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.noDrawGraphicCom = slot0._tf.parent:GetComponent("NoDrawingGraphic")
end

slot0_0.Play = function(slot0_1, slot1, slot2_1)
	local slot3
	slot0_1:Show()

	slot0_1.noDrawGraphicCom.enabled = false
	slot3 = pg.NewStoryMgr.GetInstance()

	slot3:Play(slot1.param or "", function ()
		slot0_1.noDrawGraphicCom.enabled = true

		if slot2_1 then
			slot2_1()
		end
	end, true)
end

slot0_0.Clear = function(slot0)
	slot0:Hide()
end

return slot0_0
