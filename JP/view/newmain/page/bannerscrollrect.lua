slot0 = class("BannerScrollRect")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.container = slot1
	slot0.dotContainer = slot2
	slot3 = slot1:Find("item")
	slot0.items = {
		slot3
	}
	slot4 = slot2:Find("dot")
	slot0.dots = {
		slot4
	}
	slot0.itemWidth = slot3.sizeDelta.x
	slot0.dotStartPosX = slot4.localPosition.x
	slot0.dotWidth = slot4.sizeDelta.x
	slot0.total = 0
	slot0.index = 1
	slot0.dragEvent = slot0.container:GetComponent("EventTriggerListener")
end

slot0.GetItem = function(slot0, slot1)
	local slot2
	if not slot0.items[slot1] then
		slot3 = slot0.items[1]
		slot2 = Object.Instantiate(slot3, slot3.transform.parent)
		slot0.items[slot1] = slot2
	end

	return slot2
end

slot0.GetDot = function(slot0, slot1)
	local slot2
	if not slot0.dots[slot1] then
		slot3 = slot0.dots[1]
		slot2 = Object.Instantiate(slot3, slot3.transform.parent)
		slot0.dots[slot1] = slot2
	end

	return slot2
end

slot0.AddChild = function(slot0)
	slot0.total = slot0.total + 1
	slot1 = slot0:GetDot(slot0.total)
	slot2 = slot0:GetItem(slot0.total)

	setActive(slot2, true)
	setActive(slot1, true)
	slot0:UpdateItemPosition(slot0.total, slot2)
	slot0:UpdateDotPosition(slot0.total, slot1)

	return slot2
end

slot0.UpdateItemPosition = function(slot0, slot1, slot2)
	slot2.localPosition = Vector3((slot1 - 1) * slot0.itemWidth, slot2.localPosition.y, 0)
end

slot0.UpdateDotPosition = function(slot0, slot1, slot2)
	slot2.localPosition = Vector3(slot0.dotStartPosX + (slot1 - 1) * (slot0.dotWidth + 15), slot2.localPosition.y, 0)
end

slot0.SetUp = function(slot0)
	if slot0.total == 0 then
		slot0:Disable()

		return
	end

	slot0.container.localPosition = Vector3(0, 0, 0)

	slot0:ScrollTo(1)
	slot0:AutoScroll()
	slot0:AddDrag()
end

slot0.AutoScroll = function(slot0_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = (slot0_1.index + 1) % slot0_1.total

		if slot0 == 0 then
			slot0 = slot0_1.total
		end

		slot0_1:ScrollTo(slot0)
	end, 5, -1, true)

	slot0_1.timer:Start()
end

slot0.ScrollTo = function(slot0_1, slot1)
	slot0_1.animating = true

	LeanTween.moveLocalX(go(slot0_1.container), -1 * (slot1 - 1) * slot0_1.itemWidth, 0.2):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(function ()
		slot0_1.animating = false
	end))

	slot0_1.index = slot1

	slot0_1:TriggerDot(slot0_1.dots[slot0_1.index or 1], false)
	slot0_1:TriggerDot(slot0_1.dots[slot1], true)
end

slot0.TriggerDot = function(slot0, slot1, slot2)
	slot1:GetComponent(typeof(Image)).color = slot2 and Color.New(1, 1, 1, 1) or Color.New(0.4, 0.45, 0.55)
end

slot0.AddDrag = function(slot0_1)
	local slot3, slot1_1, slot2_1
	slot1_1 = 0
	slot2_1 = nil
	slot3 = slot0_1.dragEvent

	slot3:AddBeginDragFunc(function (slot0, slot1)
		if slot0_1.animating then
			return
		end

		slot0_1:Pause()

		slot1_1 = slot1.position.x
		slot2_1 = slot0_1.container.localPosition
	end)

	slot3 = slot0_1.dragEvent

	slot3:AddDragFunc(function (slot0, slot1)
		if slot0_1.animating or not slot2_1 then
			return
		end

		slot0_1.container.localPosition = Vector3(slot2_1.x + (slot1.position.x - slot1_1) * 0.5, slot2_1.y, 0)
	end)

	slot3 = slot0_1.dragEvent

	slot3:AddDragEndFunc(function (slot0, slot1)
		local slot2, slot3, slot4
		if slot0_1.animating or not slot2_1 then
			return
		end

		slot2 = slot1.position.x - slot1_1
		slot3 = math.floor(math.abs(slot2 / slot0_1.itemWidth) + 0.5)
		slot4 = slot2 < 0 and slot0_1.index + slot3

		slot0_1:ScrollTo(math.clamp(slot4 or slot0_1.index - slot3, 1, slot0_1.total))
		slot0_1:Resume()
	end)
end

slot0.Reset = function(slot0)
	slot0:RemoveTimer()
	ClearEventTrigger(slot0.dragEvent)
	LeanTween.cancel(go(slot0.container))

	slot0.total = 0
	slot0.index = 1
	slot0.animating = false

	slot0:Disable()
end

slot0.Disable = function(slot0)
	for slot4, slot5 in ipairs(slot0.items) do
		setActive(slot5, false)
	end

	for slot4, slot5 in ipairs(slot0.dots) do
		slot0:TriggerDot(slot5, false)
		setActive(slot5, false)
	end
end

slot0.Pause = function(slot0)
	slot0:RemoveTimer()
end

slot0.Resume = function(slot0)
	if slot0.total == 0 then
		return
	end

	slot0:AutoScroll()
end

slot0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0.Dispose = function(slot0)
	slot0:Reset()

	for slot4, slot5 in ipairs(slot0.items) do
		Object.Destroy(slot5.gameObject)
	end

	for slot4, slot5 in ipairs(slot0.dots) do
		Object.Destroy(slot5.gameObject)
	end

	slot0.items = nil
	slot0.dots = nil
end

return slot0
