local slot0_0
slot0_0 = class("NcClickObject", import("..base.NodeCanvasBaseTask"))

slot0_0.OnExecute = function(slot0_1)
	slot0_0.Click = function(slot0)
		slot0_1:EndAction()
	end

	slot0_1:GetRouter().onMouseDown = slot0_1:GetRouter().onMouseDown + slot0_0.Click
end

slot0_0.OnStop = function(slot0)
	if slot0_0.Click then
		slot0:GetRouter().onMouseDown = slot0:GetRouter().onMouseDown - slot0_0.Click
		slot0_0.Click = nil
	end
end

return slot0_0
