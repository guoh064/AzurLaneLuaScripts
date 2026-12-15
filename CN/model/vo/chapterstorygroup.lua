local slot0_0
slot0_0 = class("ChapterStoryGroup", import("model.vo.BaseVO"))

slot0_0.bindConfigTable = function(slot0)
	return pg.story_group
end

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.id = slot0.configId
end

slot0_0.GetConfigID = function(slot0)
	return slot0.configId
end

slot0_0.GetStoryIds = function(slot0)
	return slot0:getConfig("list")
end

slot0_0.isUnlock = function(slot0)
	return slot0:IsCleanPrevChapter() and slot0:IsCleanPrevStory()
end

slot0_0.IsCleanPrevChapter = function(slot0)
	local slot1
	slot1 = slot0:getConfig("pre_chapter")

	if slot1 == 0 then
		return true
	end

	return getProxy(ChapterProxy):GetChapterItemById(slot1):isClear()
end

slot0_0.IsCleanPrevStory = function(slot0)
	local slot1
	slot1 = slot0:getConfig("pre_story")

	if slot1 == 0 then
		return true
	end

	return getProxy(ChapterProxy):GetChapterItemById(slot1):isClear()
end

slot0_0.isClear = function(slot0)
	return _.all(slot0:GetChapterStories(), function (slot0)
		return slot0:IsClear()
	end) and slot0:IsCleanPrevChapter()
end

slot0_0.GetChapterStories = function(slot0)
	return _.map(slot0:GetStoryIds(), function (slot0)
		return ChapterStoryItem.New({
			configId = slot0
		})
	end)
end

slot0_0.isAllAchieve = function(slot0)
	return true
end

slot0_0.activeAlways = function(slot0)
	return true
end

slot0_0.ifNeedHide = function(slot0)
	return false
end

slot0_0.inActTime = function(slot0)
	return true
end

return slot0_0
