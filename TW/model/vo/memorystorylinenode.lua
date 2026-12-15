local slot0_0
slot0_0 = class("MemoryStoryLineNode", import("model.vo.BaseVO"))

slot0_0.bindConfigTable = function(slot0)
	return pg.memory_storyline
end

slot0_0.GetColumn = function(slot0)
	return slot0:getConfig("column")
end

slot0_0.GetRow = function(slot0)
	return slot0:getConfig("row")
end

slot0_0.GetIcon = function(slot0)
	return slot0:getConfig("icon")
end

slot0_0.GetLinkEvent = function(slot0)
	return slot0:getConfig("link_event")
end

slot0_0.GetName = function(slot0)
	return slot0:getConfig("name")
end

slot0_0.GetNations = function(slot0)
	return slot0:getConfig("shipnation")
end

slot0_0.GetDesc = function(slot0)
	return slot0:getConfig("description")
end

slot0_0.GetChapter = function(slot0)
	return slot0:getConfig("chapter")
end

slot0_0.GetBGM = function(slot0)
	return slot0:getConfig("bgm")
end

slot0_0.GetMemoryID = function(slot0)
	return slot0:getConfig("memory_id")
end

slot0_0.GetWorldID = function(slot0)
	return slot0:getConfig("world_id")
end

slot0_0.IsMemoryBlock = function(slot0)
	return slot0:getConfig("memory_lock") == 1
end

slot0_0.MARK_NAME = {
	"mark_blue",
	"mark_red",
	"mark_golden"
}

slot0_0.GetMark = function(slot0)
	return slot0_0.MARK_NAME[slot0:getConfig("sort")]
end

return slot0_0
