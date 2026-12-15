local slot0_0
slot0_0 = class("CastlePtPage", import(".TemplatePage.PtTemplatePage"))
slot0_0.MAIN_ID = ActivityConst.CASTLE_ACT_ID

slot0_0.OnFirstFlush = function(slot0_1)
	local slot3
	slot0_0.super.OnFirstFlush(slot0_1)

	slot3 = slot0_1.bg

	onButton(slot0_1, slot3:Find("main_btn"), function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.CASTLE_MAIN)
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot0_0.super.OnUpdateFlush(slot0)

	slot0.mainAct = getProxy(ActivityProxy):getActivityById(slot0_0.MAIN_ID)
	slot1 = slot0.mainAct.data2
	slot2 = slot0.mainAct.data1

	if table.contains({
		4565,
		4568,
		4571,
		4574,
		4577,
		4580,
		4583,
		4586
	}, slot2) and not pg.NewStoryMgr.GetInstance():IsPlayed(pg.NewStoryMgr.GetInstance():StoryId2StoryName(slot2)) then
		slot1 = slot1 - 1
	end

	setText(slot0.bg:Find("main_btn/Text"), i18n("roll_times_left", slot1))
	setText(slot0.bg:Find("description"), i18n("activity_kill"))
end

return slot0_0
