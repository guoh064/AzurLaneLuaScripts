local slot0_0
slot0_0 = class("LinerBackHillScene", import("..TemplateMV.BackHillTemplate"))
slot0_0.optionsPath = {
	"top/btn_home"
}
slot0_0.ACT_ID = ActivityConst.LINER_ID
slot0_0.MINIGAME_ID = 65
slot0_0.TASK_ACT_ID = ActivityConst.LINER_SIGN_ID
slot0_0.NAME_ID = ActivityConst.LINER_NAMED_ID

slot0_0.getUIName = function(slot0)
	return "LinerBackHillUI"
end

slot0_0.getBGM = function(slot0)
	return slot0.activity:getConfig("config_client").backHillBgm[slot0_0.IsDay() and "day" or "night"]
end

slot0_0.IsDay = function()
	local slot0, slot1, slot2
	slot0 = pg.TimeMgr.GetInstance():GetServerHour()
	slot1 = getProxy(ActivityProxy):getActivityById(slot0_0.ACT_ID)

	assert(slot1 and not slot1:isEnd(), "not exist liner act, type: " .. slot0_0.ACT_ID)

	slot2 = slot1:getConfig("config_client").time

	return slot2[1] <= slot0 and slot0 < slot2[2]
end

slot0_0.init = function(slot0)
	local slot5
	slot0._dayTF = slot0._tf:Find("day")
	slot0._nightTF = slot0._tf:Find("night")

	for slot4 = 0, slot0._dayTF.childCount - 1 do
		slot5 = slot0._dayTF:GetChild(slot4)
		slot0["day_" .. go(slot5).name] = slot5
	end

	for slot4 = 0, slot0._nightTF.childCount - 1 do
		slot5 = slot0._nightTF:GetChild(slot4)
		slot0["night_" .. go(slot5).name] = slot5
	end

	slot0._map = slot0._dayTF
	slot0._upper = slot0._nightTF
	slot0._log_tip = slot0._tf:Find("top/btn_log/tip")
	slot0._unlock = slot0._tf:Find("top/unlock_info")
	slot0.activity = getProxy(ActivityProxy):getActivityById(slot0_0.ACT_ID)
	slot0.timeMgr = pg.TimeMgr.GetInstance()
end

slot0_0.didEnter = function(slot0_1)
	local slot3_1
	onButton(slot0_1, slot0_1._tf:Find("top/btn_back"), function ()
		slot0_1:emit(slot0_0.ON_BACK)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/btn_help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip["7th_main_tip"].tip
		})
	end, SFX_PANEL)
	slot0_1:BindItemSkinShop()
	slot0_1:BindItemBuildShip()
	slot0_1:InitFacilityCross(slot0_1._dayTF, slot0_1._nightTF, "btn_game", function ()
		slot0_1:emit(LinerBackHillMediator.GO_MINIGAME, slot0_0.MINIGAME_ID)
	end)
	slot0_1:InitFacilityCross(slot0_1._dayTF, slot0_1._nightTF, "btn_cruise", function ()
		slot0_1:emit(LinerBackHillMediator.GO_SCENE, SCENE.LINER)
		PlayerPrefs.SetString("LinerBackHillScene", slot0_0.GetDate())
	end)
	slot0_1:InitFacilityCross(slot0_1._dayTF, slot0_1._nightTF, "btn_task", function ()
		slot0_1:emit(LinerBackHillMediator.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0_0.TASK_ACT_ID
		})
	end)

	slot3_1 = not pg.NewStoryMgr.GetInstance():IsPlayed(getProxy(ActivityProxy):getActivityById(slot0_0.TASK_ACT_ID):getConfig("config_client").preStory)

	onButton(slot0_1, slot0_1._tf:Find("top/btn_log"), function ()
		if slot3_1 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("liner_activity_lock"))
		else
			slot0_1:emit(LinerBackHillMediator.GO_SUBLAYER, Context.New({
				mediator = LinerLogBookMediator,
				viewComponent = LinerLogBookLayer
			}))
		end
	end, SFX_PANEL)
	setActive(slot0_1.day_btn_task, slot3_1)
	setActive(slot0_1.night_btn_task, slot3_1)
	setActive(slot0_1._unlock, slot3_1)
	setActive(slot0_1.day_btn_cruise, not slot3_1)
	setActive(slot0_1.night_btn_cruise, not slot3_1)
	setActive(slot0_1._dayTF, slot0_0.IsDay())
	setActive(slot0_1._nightTF, not slot0_0.IsDay())
	slot0_1:UpdateView()
end

slot0_0.UpdateView = function(slot0)
	setActive(slot0._log_tip, slot0_0.LogTip())
	setActive(slot0.day_btn_game:Find("tip"), slot0_0.MiniGameTip())
	setActive(slot0.night_btn_game:Find("tip"), slot0_0.MiniGameTip())
	setActive(slot0.day_btn_cruise:Find("tip"), slot0_0.CruiseTip())
	setActive(slot0.night_btn_cruise:Find("tip"), slot0_0.CruiseTip())
end

slot0_0.GetDate = function()
	return pg.TimeMgr.GetInstance():STimeDescC(pg.TimeMgr.GetInstance():GetServerTime(), "%Y/%m/%d")
end

slot0_0.LogTip = function()
	return LinerLogBookLayer.IsTip()
end

slot0_0.MiniGameTip = function()
	return getProxy(MiniGameProxy):GetHubByGameId(slot0_0.MINIGAME_ID).count > 0
end

slot0_0.CruiseTip = function()
	local slot1
	slot1 = PlayerPrefs.GetString("LinerBackHillScene") == slot0_0.GetDate()

	return not getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_LINER):IsFinishAllTime() and not slot1
end

slot0_0.IsShowMainTip = function(slot0)
	if slot0 and not slot0:isEnd() then
		return slot0_0.LogTip() or slot0_0.MiniGameTip() or slot0_0.CruiseTip()
	end
end

slot0_0.willExit = function(slot0)
end

return slot0_0
