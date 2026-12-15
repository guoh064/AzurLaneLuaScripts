local slot0_0
slot0_0 = class("YidaliV4FrameRePage", import("view.activity.subPages.YidaliV4FramePage"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
	ActivityRemasterUtil.AdapterCoreScene(slot0, slot1, slot2, slot3)
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)

	slot0.inPhase2 = true

	slot0:UpdateTime()
end

slot0_0.UpdateTime = function(slot0)
	ActivityRemasterUtil.UpdateTime(slot0)
end

slot0_0.CheckSwitch2Phase2 = function(slot0)
	GetOrAddComponent(slot0.phases[1], typeof(CanvasGroup)).alpha = 0
	GetOrAddComponent(slot0.phases[2], typeof(CanvasGroup)).alpha = 1
end

slot0_0.Switch = function(slot0, slot1)
end

return slot0_0
