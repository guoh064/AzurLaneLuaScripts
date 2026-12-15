slot0 = class("GhostSkinStoryActPage", import(".TemplatePage.PreviewTemplatePage"))

slot0.OnFirstFlush = function(slot0_1)
	local slot3
	slot0_1.super.OnFirstFlush(slot0_1)

	slot3 = slot0_1.btnList

	onButton(slot0_1, slot3:Find("activity"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.GHOSTSKINPAGE)
	end)
end

slot0.OnUpdateFlush = function(slot0)
	setActive(slot0._tf:Find("AD/redDot"), GhostSkinPageLayer.IsShowRed())
end

return slot0
