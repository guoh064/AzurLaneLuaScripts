slot0 = class("Transition", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	local slot1
	if not slot0.UIName then
		slot1 = slot0.contextData.loadUI
		slot0.UIName = slot1
	end

	return slot1
end

slot0.init = function(slot0)
end

slot0.didEnter = function(slot0)
end

slot0.onBackPressed = function(slot0)
end

return slot0
