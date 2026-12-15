local slot0_0
slot0_0 = class("VedioStep", import(".StoryStep"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.cpkPath = slot1.cpkPath
	slot0.skippable = defaultValue(slot1.skippable, true)
	slot0.blackFg = 1
end

slot0_0.GetMode = function(slot0)
	return Story.MODE_VEDIO
end

slot0_0.GetVedioPath = function(slot0)
	return slot0.cpkPath
end

slot0_0.GetSkipFlag = function(slot0)
	return slot0.skippable
end

return slot0_0
