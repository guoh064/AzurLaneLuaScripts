slot0 = class("NcPlayStory", import("..base.NodeCanvasBaseTask"))

slot0.OnExecute = function(slot0_1)
	slot0_1:DoAction(slot0_1:GetStringArg("storyName"), true, function ()
		slot0_1:EndAction()
	end)
end

slot0.DoAction = function(slot0, slot1, slot2, slot3)
	local slot4
	if not _IslandCore then
		return
	end

	slot4 = _IslandCore:GetController()

	slot4:NotifiyIsland(ISLAND_EX_EVT.PLAY_STORY, {
		name = slot1,
		refreshNpc = slot2,
		callback = slot3
	})
end

return slot0
