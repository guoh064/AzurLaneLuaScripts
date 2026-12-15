slot0 = class("NcPlayGuide", import("..base.NodeCanvasBaseTask"))

slot0.OnExecute = function(slot0_1)
	local slot2
	slot2 = pg.NewGuideMgr.GetInstance()

	slot2:Play(slot0_1:GetStringArg("guide"), {}, function ()
		slot0_1:EndAction()
	end, nil)
end

return slot0
