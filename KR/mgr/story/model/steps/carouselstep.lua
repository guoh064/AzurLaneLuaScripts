local slot0_0
slot0_0 = class("CarouselStep", import(".StoryStep"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.bgs = slot1.bgs
end

slot0_0.GetMode = function(slot0)
	return Story.MODE_CAROUSE
end

slot0_0.GetBgs = function(slot0)
	return slot0.bgs
end

return slot0_0
