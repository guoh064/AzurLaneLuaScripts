local slot0_0
slot0_0 = class("SixthAnniversaryJPDarkScene", import("view.base.BaseUI"))
slot0_0.STATUS_LOCK = 1
slot0_0.STATUS_FOG = 2
slot0_0.STATUS_STORY = 3
slot0_0.STATUS_NOROMAL = 4
slot0_0.ARROW_ANIM_DELTA = 20
slot0_0.ARROW_ANIM_TIME = 0.5

slot0_0.getUIName = function(slot0)
	return "SixthAnniversaryJPDarkUI"
end

slot0_0.init = function(slot0)
	local slot4
	slot0_0.super.init(slot0)

	slot0.top = slot0._tf:Find("top")
	slot0._bg = slot0._tf:Find("BG")
	slot0.countText = slot0._tf:Find("top/Count/Text")
	slot4 = "jp6th_lihoushan_pt1"

	setText(slot0._tf:Find("top/Count/explain"), i18n(slot4))

	slot0.levelcontainer = slot0._tf:Find("upper")
	slot0.player = getProxy(PlayerProxy):getRawData()
	slot0.activityID = ActivityConst.MINIGAME_ZUMA
	slot0.config = pg.activity_template[slot0.activityID]
	slot0.arrowPosYList = {}

	for slot4 = 1, 7 do
		slot0.arrowPosYList[slot4] = slot0._tf:Find(tostring(slot4), slot0.levelcontainer):Find("arrow").localPosition.y
	end
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("top/Back"), function ()
		slot0_1:onBackPressed()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Home"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.jp6th_lihoushan_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Shop"), function ()
		slot0_1:emit(SixthAnniversaryJPDarkMediator.GO_SCENE, SCENE.ZUMA_PT_SHOP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("top/Task"), function ()
		slot0_1:emit(SixthAnniversaryJPDarkMediator.GO_SCENE, SCENE.LAUNCH_BALL_TASK)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("BG/door"), function ()
		pg.SceneAnimMgr.GetInstance():SixthAnniversaryJPCoverGoScene(SCENE.SIXTH_ANNIVERSARY_JP)
	end, SFX_PANEL)
	slot0_1:UpdateView()
	pg.NewStoryMgr.GetInstance():Play(slot0_1.config.config_client.lihoushanstory)
end

slot0_0.UpdateView = function(slot0)
	slot0:UpdateLevels()
	slot0:UpdateCount()
	slot0:UpdateTaskTip()
end

slot0_0.UpdateLevels = function(slot0_1)
	local slot1, slot5, slot7
	slot0_1.unlockCnt = LaunchBallActivityMgr.GetActivityDay(slot0_1.activityID)
	slot0_1.finishCnt = LaunchBallActivityMgr.GetRoundCount(slot0_1.activityID)
	slot0_1.maxCnt = LaunchBallActivityMgr.GetRoundCountMax(slot0_1.activityID)
	slot1 = slot0_1.finishCnt < slot0_1.maxCnt and slot0_1.finishCnt + 1
	slot0_1.curIndex = slot1 or -1

	for slot4_1 = 1, 7 do
		slot0_1:UpdateLevelByStatus(slot0_1._tf:Find(tostring(slot4_1), slot0_1.levelcontainer), slot0_1:GetLevelStatus(slot4_1))
	end

	for slot4_1 = 1, 3 do
		slot5 = slot0_1.levelcontainer:Find("role" .. slot4_1)
		slot7 = LaunchBallActivityMgr.IsFinishZhuanShu(slot0_1.activityID, slot4_1)

		setActive(slot5, LaunchBallActivityMgr.CheckZhuanShuAble(slot0_1.activityID, slot4_1) and not slot7)
		onButton(slot0_1, slot5, function ()
			pg.NewStoryMgr.GetInstance():Play(slot0_1.config.config_client.roleStory[slot4_1], function ()
				LaunchBallActivityMgr.OpenGame(LaunchBallGameConst.round_type_zhuanshu, slot4_1)
			end)
		end, SFX_PANEL)
	end

	slot1 = slot0_1.levelcontainer:Find("endless")

	setActive(slot1, slot0_1.maxCnt <= slot0_1.finishCnt)
	onButton(slot0_1, slot1, function ()
		LaunchBallActivityMgr.OpenGame(LaunchBallGameConst.round_type_wuxian, 1)
	end, SFX_PANEL)
end

slot0_0.GetLevelStatus = function(slot0, slot1)
	local slot2
	slot2 = slot0_0.STATUS_NOROMAL

	return (slot1 > slot0.finishCnt or slot0_0.STATUS_NOROMAL) and (slot1 ~= slot0.curIndex or (slot1 > slot0.unlockCnt or (not pg.NewStoryMgr.GetInstance():IsPlayed(slot0.config.config_client.zumaStory[slot1]) or slot0_0.STATUS_NOROMAL) and slot0_0.STATUS_STORY) and slot0_0.STATUS_LOCK) and slot0_0.STATUS_FOG
end

slot0_0.UpdateLevelByStatus = function(slot0_1, slot1_1, slot2)
	local slot3, slot4
	if slot2 == slot0_0.STATUS_LOCK then
		setActive(slot1_1:Find("lock"), true)
		setActive(slot1_1:Find("title/lock"), true)
		setActive(slot1_1:Find("fog"), false)
		setActive(slot1_1:Find("tag"), false)
		onButton(slot0_1, slot1_1, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("jp6th_lihoushan_time"))
		end, SFX_PANEL)
	elseif slot2 == slot0_0.STATUS_FOG then
		setActive(slot1_1:Find("lock"), false)
		setActive(slot1_1:Find("title/lock"), false)
		setActive(slot1_1:Find("fog"), true)
		setActive(slot1_1:Find("tag"), false)
		onButton(slot0_1, slot1_1, function ()
			pg.TipsMgr.GetInstance():ShowTips(i18n("jp6th_lihoushan_order"))
		end, SFX_PANEL)
	elseif slot2 == slot0_0.STATUS_STORY then
		setActive(slot1_1:Find("lock"), false)
		setActive(slot1_1:Find("title/lock"), false)
		setActive(slot1_1:Find("fog"), false)
		setActive(slot1_1:Find("tag"), false)
		onButton(slot0_1, slot1_1, function ()
			local slot1
			slot1 = pg.NewStoryMgr.GetInstance()

			slot1:Play(slot0_1.config.config_client.zumaStory[tonumber(slot1_1.name)], function ()
				slot0_1:UpdateLevels()
			end)
		end, SFX_PANEL)
	elseif slot2 == slot0_0.STATUS_NOROMAL then
		setActive(slot1_1:Find("lock"), false)
		setActive(slot1_1:Find("title/lock"), false)
		setActive(slot1_1:Find("fog"), false)
		setActive(slot1_1:Find("tag"), true)
		onButton(slot0_1, slot1_1, function ()
			LaunchBallActivityMgr.OpenGame(LaunchBallGameConst.round_type_juqing, tonumber(slot1_1.name))
		end, SFX_PANEL)
	end

	slot3 = slot1_1:Find("arrow")

	LeanTween.cancel(slot3.gameObject)

	slot4 = tonumber(slot1_1.name)

	if slot4 == slot0_1.curIndex then
		setLocalPosition(slot3, {
			y = slot0_1.arrowPosYList[slot4]
		})
		setActive(slot3, true)
		LeanTween.moveY(slot3, slot0_1.arrowPosYList[slot4] + slot0_0.ARROW_ANIM_DELTA, slot0_0.ARROW_ANIM_TIME):setLoopPingPong()
	else
		setActive(slot3, false)
	end
end

slot0_0.UpdateCount = function(slot0)
	setText(slot0.countText, LaunchBallActivityMgr.GetRemainCount(slot0.activityID))
end

slot0_0.UpdateTaskTip = function(slot0)
	setActive(slot0.top:Find("Task/Tip"), LaunchBallTaskMgr.GetRedTip())
end

slot0_0.onBackPressed = function(slot0)
	slot0:emit(SixthAnniversaryJPDarkMediator.GO_SCENE, SCENE.SIXTH_ANNIVERSARY_JP)
end

return slot0_0
