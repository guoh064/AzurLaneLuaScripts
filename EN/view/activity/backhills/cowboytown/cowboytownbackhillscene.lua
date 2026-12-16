local slot0_0
slot0_0 = class("CowboyTownBackHillScene", import("..TemplateMV.BackHillTemplate"))
slot0_0.STORY_ACT_ID = 5535

slot0_0.getUIName = function(slot0)
	return "CowboyTownBackHillUI"
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("top/btn_back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/btn_home"), function ()
		slot0_1:emit(slot0_0.ON_HOME)
	end)
	onButton(slot0_1, slot0_1._tf:Find("top/info/btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip["0815_main_help"].tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("btn/btn_game"), function ()
		slot0_1:emit(CowboyTownMediator.MINI_GAME)
	end)
	onButton(slot0_1, slot0_1._tf:Find("btn/btn_skin"), function ()
		slot0_1:emit(CowboyTownMediator.SKIN)
	end)
	onButton(slot0_1, slot0_1._tf:Find("btn/btn_expansion"), function ()
		slot0_1:emit(CowboyTownMediator.EXPANSION)
	end)
	onButton(slot0_1, slot0_1._tf:Find("btn/btn_task"), function ()
		slot0_1:emit(CowboyTownMediator.TASK)
	end)
	onButton(slot0_1, slot0_1._tf:Find("btn/btn_story"), function ()
		slot0_1:emit(CowboyTownMediator.STORY)
	end)
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0._tf:Find("btn/btn_game/tip"), slot0_0.MiniGameTip())
	setActive(slot0._tf:Find("btn/btn_expansion/tip"), slot0_0.ExpansionTips())
	slot0:UpdateTaskTips()
	slot0:UpdateStoryView()
end

slot0_0.IsShowMainTip = function(slot0)
	return slot0_0.MiniGameTip() or slot0_0.ExpansionTips() or SixYearUsTaskMediator.GetTaskRedTip() or slot0_0.StoryTips()
end

slot0_0.UpdateStoryView = function(slot0)
	local slot1, slot2
	slot1 = slot0._tf:Find("btn/btn_story")
	slot2 = getProxy(ActivityProxy):IsActivityLevelLimited(slot0_0.STORY_ACT_ID)

	setActive(slot1, not slot2)
	setActive(slot1:Find("tip"), not slot2 and slot0_0.StoryTips())
end

slot0_0.UpdateActivity = function(slot0, slot1)
end

slot0_0.MiniGameTip = function()
	return getProxy(MiniGameProxy):GetHubByGameId(CowboyTownMediator.MINI_GAME_ID).count > 0
end

slot0_0.ExpansionTips = function()
	return TownScene.ShowEntranceTip()
end

slot0_0.UpdateTaskTips = function(slot0)
	setActive(slot0._tf:Find("btn/btn_task/tip"), SixYearUsTaskMediator.GetTaskRedTip())
end

slot0_0.StoryTips = function()
	local slot0
	slot0 = getProxy(ActivityProxy):getActivityById(slot0_0.STORY_ACT_ID)

	if slot0 and slot0.data1 > 0 and not slot0:isLevelLimited() then
		return true
	end

	return false
end

return slot0_0
