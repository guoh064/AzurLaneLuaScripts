local slot0_0
slot0_0 = class("HelenaFrameRePage", import("view.activity.CorePage.CoreNewFrameTemplatePage"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
	ActivityRemasterUtil.AdapterCoreScene(slot0, slot1, slot2, slot3)
end

slot0_0.OnInit = function(slot0)
	slot0.super.OnInit(slot0)

	slot0.battleBtn = slot0.bg:Find("switcher/phase2/task_bg_2/battle_btn")
	slot0.getBtn = slot0.bg:Find("switcher/phase2/task_bg_2/get_btn")
	slot0.gotBtn = slot0.bg:Find("switcher/phase2/task_bg_2/got_btn")
	slot0.switchBtn = slot0._tf:Find("AD/switcher/switch_btn")
	slot0.gotTag = slot0._tf:Find("AD/switcher/phase2/task_bg_2/Image/got")
	slot0.bar = slot0._tf:Find("AD/switcher/phase2/task_bg_2/Image/barContent/bar")
	slot0.cur = slot0._tf:Find("AD/switcher/phase2/task_bg_2/Image/step")
	slot0.target = slot0._tf:Find("AD/switcher/phase2/task_bg_2/Image/progress")
	slot0.phase1 = slot0._tf:Find("AD/switcher/phase1")
	slot0.phase2 = slot0._tf:Find("AD/switcher/phase2")

	setText(slot0._tf:Find("AD/switcher/phase2/task_bg_2/battle_btn/Text"), i18n("other_world_task_go"))
	setText(slot0._tf:Find("AD/switcher/phase2/task_bg_2/get_btn/Text"), i18n("other_world_task_get"))
	setText(slot0._tf:Find("AD/switcher/phase2/task_bg_2/got_btn/Text"), i18n("other_world_task_got"))
end

slot0_0.OnFirstFlush = function(slot0_1)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_GO_SCENE, SCENE.TASK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getBtn, function ()
		slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
			cmd = 1,
			activity_id = slot0_1.activity.id
		})
	end, SFX_PANEL)
	slot0_1:UpdateTime()

	slot0_1.inPhase2 = slot0_1.timeStamp and pg.TimeMgr.GetInstance():GetServerTime() - slot0_1.timeStamp > 0
end

slot0_0.OnUpdateFlush = function(slot0)
	local slot1, slot2
	slot0_0.super.OnUpdateFlush(slot0)

	slot1 = slot0.activity.data1
	slot2 = slot0.avatarConfig.target

	if slot2 < slot1 then
		slot1 = slot2 or slot1
	end

	setText(slot0.cur, (slot1 / slot2 >= 1 and setColorStr(slot1, "#FCE87A") or setColorStr(slot1, "#FCE87A")) .. setColorStr("/" .. slot2, "#FFFFFF"))
	setActive(slot0.target, false)
	setActive(slot0.phase1, false)
	setActive(slot0.phase2, true)
end

slot0_0.Switch = function(slot0, slot1)
	slot0.isSwitching = true

	if slot1 then
		quickPlayAnimation(slot0.bg:Find("switcher"), "anim_HelenaFramePage_switcher")
	else
		quickPlayAnimation(slot0.bg:Find("switcher"), "anim_HelenaFramePage_switcher2")
	end

	slot0.isSwitching = nil

	setToggleEnabled(slot0.switchBtn, true)
end

slot0_0.UpdateTime = function(slot0)
	ActivityRemasterUtil.UpdateTime(slot0)
end

return slot0_0
