local slot0_0
slot0_0 = class("KindergartenScene", import("view.base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "KindergartenUI"
end

slot0_0.init = function(slot0)
	local slot2
	slot0.mainAnim = slot0._tf:GetComponent(typeof(Animation))
	slot0.topUI = slot0._tf:Find("ui/top")
	slot1 = slot0.topUI:Find("title/title_kinder")

	slot1:GetComponent(typeof(Image)):SetNativeSize()

	slot2 = slot1:Find("FX/textmask")
	slot2.localScale = {
		x = slot1.rect.width,
		y = slot1.rect.height
	}
	slot0.bottomUI = slot0._tf:Find("ui/bottom")
	slot0.paradiseBtn = slot0.bottomUI:Find("paradise")
	slot0.paradiseValue = slot0.paradiseBtn:Find("value/Text")
	slot0.adventureBtn = slot0.bottomUI:Find("adventure")
	slot0.rightUI = slot0._tf:Find("ui/right")
	slot0.ptBtn = slot0.rightUI:Find("pt")
	slot0.ptValue = slot0.ptBtn:Find("value/Text")
	slot0.ptTip = slot0.ptBtn:Find("tip")
	slot0.rankBtn = slot0.rightUI:Find("rank")
	slot0.taskBtn = slot0.rightUI:Find("task")
	slot0.taskTip = slot0.taskBtn:Find("tip")
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.topUI:Find("back"), function ()
		slot0_1:onBackPressed()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topUI:Find("home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.topUI:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip["202406_main_help"].tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.paradiseBtn, function ()
		slot0_1:emit(KindergartenMediator.GO_SUBLAYER, Context.New({
			mediator = TongXinSpringMediator,
			viewComponent = TongXinSpringLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.adventureBtn, function ()
		slot0_1:emit(KindergartenMediator.GO_SCENE, SCENE.BOSSRUSH_MAIN)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.ptBtn, function ()
		slot0_1:emit(KindergartenMediator.GO_SUBLAYER, Context.New({
			mediator = ChildishnessSchoolPtMediator,
			viewComponent = ChildishnessSchoolPtPage
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1:emit(KindergartenMediator.ON_EXTRA_RANK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.taskBtn, function ()
		slot0_1:emit(KindergartenMediator.GO_SUBLAYER, Context.New({
			mediator = ChildishnessSchoolTaskMediator,
			viewComponent = ChildishnessSchoolTaskPage
		}))
	end, SFX_PANEL)
	slot0_1.mainAnim:Play(slot0_1.contextData.isBack and "anim_kinder_main_show" or "anim_kinder_main_in")
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdatePt()
	slot0:UpdateTask()
end

slot0_0.UpdatePt = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.ALVIT_PT_ACT_ID)

	if slot1 and not slot1:isEnd() then
		setActive(slot0.ptBtn, true)
		setActive(slot0.ptTip, slot0_0.ShowPtTip(slot1))
		setText(slot0.ptValue, slot1.data1)
	else
		setActive(slot0.ptBtn, false)
	end
end

slot0_0.UpdateTask = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityById(ActivityConst.ALVIT_TASK_ACT_ID)

	if slot1 and not slot1:isEnd() then
		setActive(slot0.taskBtn, true)
		setActive(slot0.taskTip, slot0_0.ShowTaskTip(slot1))
	else
		setActive(slot0.taskBtn, false)
	end
end

slot0_0.UpdateParadise = function(slot0)
	local slot1
	slot1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_HOTSPRING)

	if slot1 and not slot1:isEnd() then
		setActive(slot0.paradiseBtn, true)
		setText(slot0.paradiseValue, string.format("(%d/%d)", #slot1:GetAvaliableShipIds(), slot1:GetTotalSlotCount()))
	else
		setActive(slot0.paradiseBtn, false)
	end
end

slot0_0.onBackPressed = function(slot0)
	slot0:quickExitFunc()
end

slot0_0.ShowPtTip = function(slot0)
	return Activity.IsActivityReady(slot0 or getProxy(ActivityProxy):getActivityById(ActivityConst.ALVIT_PT_ACT_ID))
end

slot0_0.ShowTaskTip = function(slot0)
	return Activity.IsActivityReady(slot0 or getProxy(ActivityProxy):getActivityById(ActivityConst.ALVIT_TASK_ACT_ID))
end

slot0_0.IsShowMainTip = function()
	return slot0_0.ShowPtTip() or slot0_0.ShowTaskTip()
end

return slot0_0
