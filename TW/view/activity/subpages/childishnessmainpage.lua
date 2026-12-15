slot0 = class("ChildishnessMainPage", import(".TemplatePage.PreviewTemplatePage"))

slot0.OnFirstFlush = function(slot0_1)
	local slot3
	slot0_1.super.OnFirstFlush(slot0_1)

	slot3 = slot0_1.btnList

	onButton(slot0_1, slot3:Find("fight"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.KINDERGARTEN)
	end)

	slot3 = slot0_1.btnList

	onButton(slot0_1, slot3:Find("shop"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.SKINSHOP)
	end)
end

return slot0
