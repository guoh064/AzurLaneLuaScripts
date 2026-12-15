local slot0_0
slot0_0 = class("DoaMainPage", import(".TemplatePage.PreviewTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.charactorTf = slot0.bg:Find("charactor")
end

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3
	slot0_0.super.OnFirstFlush(slot0_1)

	slot3 = slot0_1.bg

	onButton(slot0_1, slot3:Find("btnMiniGame"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.DOALINK_ISLAND)
	end)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot1 = math.random(1, 9)

	for slot5 = 1, 9 do
		setActive(findTF(slot0.charactorTf, "charactor" .. slot5), slot1 == slot5)
	end
end

return slot0_0
