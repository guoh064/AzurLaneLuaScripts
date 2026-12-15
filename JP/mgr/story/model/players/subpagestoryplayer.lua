local slot0_0
slot0_0 = class("SubPageStoryPlayer", import(".StoryPlayer"))

slot0_0.OnEnter = function(slot0_1, slot1_1, slot2, slot3)
	seriesAsync({
		function (slot0)
			slot0_1:OpenPage(slot1_1, slot0)
		end
	}, slot3)
end

slot0_0.OpenPage = function(slot0, slot1, slot2)
	slot0.page = slot1:GetSubPageCls().New(pg.NewStoryMgr.GetInstance()._tf)

	slot0.page:ExecuteAction("Show", slot2)
end

slot0_0.RegisetEvent = function(slot0, slot1, slot2)
	slot0_0.super.RegisetEvent(slot0, slot1, slot2)

	if slot0.page then
		slot0.page:Destroy()
	end

	slot0.page = nil

	triggerButton(slot0._go)
end

return slot0_0
