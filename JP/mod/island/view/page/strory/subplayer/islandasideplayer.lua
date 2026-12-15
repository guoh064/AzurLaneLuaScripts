local slot0_0
slot0_0 = class("IslandAsidePlayer", import("Mgr.Story.model.animation.StoryAnimtion"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0)

	slot0.asideUIlist = UIItemList.New(slot1:Find("list"), slot1:Find("list/tpl"))
end

slot0_0.Play = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot3_1
	slot3_1 = slot0_1.asideUIlist

	slot3_1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			setText(slot2, slot1_1[slot1 + 1].text)

			GetOrAddComponent(slot2, typeof(CanvasGroup)).alpha = 0
		end
	end)

	slot3_1 = slot0_1.asideUIlist

	slot3_1:align(#slot1_1)

	slot3_1 = {}
	slot4 = slot0_1.asideUIlist

	slot4:eachActive(function (slot0_2, slot1_2)
		table.insert(slot3_1, function (slot0)
			slot0_1:TweenValueForcanvasGroup(GetOrAddComponent(slot1_2, typeof(CanvasGroup)), 0, 1, 0.2, slot1_1[slot0_2 + 1].delay, slot0)
		end)
	end)
	parallelAsync(slot3_1, function ()
		slot0_1:Clear()
		slot0_1:DelayCall(1, slot2_1)
	end)
end

slot0_0.Clear = function(slot0)
	slot0:ClearAnimation()
end

slot0_0.Dispose = function(slot0)
	slot0:Clear()
end

return slot0_0
