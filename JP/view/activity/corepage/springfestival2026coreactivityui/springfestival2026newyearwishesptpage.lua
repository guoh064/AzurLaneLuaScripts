local slot0_0
slot0_0 = class("SpringFestival2026NewYearWishesPtPage", import("view.activity.CorePage.CorePtTemplatePage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0.awardGotTag = slot0.bg:Find("award_got")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK, {
			page = "activity"
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0_0.super.OnUpdateFlush(slot0)
	setActive(slot0.awardGotTag, not slot0.ptData:CanGetNextAward())
end

return slot0_0
