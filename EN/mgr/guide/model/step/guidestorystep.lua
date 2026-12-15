local slot0_0
slot0_0 = class("GuideStoryStep", import(".GuideStep"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.stories = {}

	for slot5, slot6 in ipairs(slot1.stories) do
		table.insert(slot0.stories, slot6)
	end
end

slot0_0.GetType = function(slot0)
	return GuideStep.TYPE_STORY
end

slot0_0.GetStories = function(slot0)
	return slot0.stories
end

return slot0_0
