slot0 = class("EducateBottomPanel", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "EducateBottomPanel"
end

slot0.OnInit = function(slot0)
	slot0.contentTF = slot0._tf:Find("content")
	slot0.planBtn = slot0.contentTF:Find("btns/schedule")
	slot0.mapBtn = slot0.contentTF:Find("btns/map")

	setText(slot0.mapBtn:Find("tips/limit/Text"), i18n("child_option_limit"))

	slot0.schoolBtn = slot0.contentTF:Find("btns/enter_school")
	slot0.upgradeBtn = slot0.contentTF:Find("btns/system_upgrade")
	slot0.targetSetBtn = slot0.contentTF:Find("btns/target_set")
	slot0.endingBtn = slot0.contentTF:Find("btns/ending")
	slot0.resetBtn = slot0.contentTF:Find("btns/reset")

	slot0:addListener()

	slot0.targetSetDays = getProxy(EducateProxy):GetTaskProxy():GetTargetSetDays()

	slot0:Flush()
end

slot0.addListener = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.planBtn, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_GO_SCENE, SCENE.EDUCATE_SCHEDULE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.mapBtn, function ()
		if isActive(slot0_1.mapBtn:Find("lock")) then
			return
		end

		slot0_1:emit(EducateBaseUI.EDUCATE_GO_SCENE, SCENE.EDUCATE_MAP)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.schoolBtn, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
			content = i18n("child_school_sure_tip"),
			onYes = function ()
				local slot0
				setActive(slot0_1.schoolBtn, false)
				slot0_1:updateTargetSetBtn()

				slot0 = EducateConst.ENTER_NEW_STAGE_PERFORMS[2]

				if slot0 then
					pg.PerformMgr.GetInstance():PlayOne(slot0, function ()
						slot0_1:playGuide("tb_9_1")
						slot0_1:onEnterVirtualStage()
					end)
				else
					slot0_1:playGuide("tb_9_1")
					slot0_1:onEnterVirtualStage()
				end

				getProxy(EducateProxy):GetPlanProxy():ClearLocalPlansData()
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.upgradeBtn, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
			content = i18n("child_upgrade_sure_tip"),
			onYes = function ()
				local slot1
				setActive(slot0_1.upgradeBtn, false)
				slot0_1:updateTargetSetBtn()

				slot1 = EducateConst.ENTER_NEW_STAGE_PERFORMS[getProxy(EducateProxy):GetCharData():GetStage() + 1]

				if slot1 then
					pg.PerformMgr.GetInstance():PlayOne(slot1, function ()
						slot0_1:onEnterVirtualStage()
					end)
				else
					slot0_1:onEnterVirtualStage()
				end

				getProxy(EducateProxy):GetPlanProxy():ClearLocalPlansData()
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.targetSetBtn, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_GO_SUBLAYER, Context.New({
			mediator = EducateTargetSetMediator,
			viewComponent = EducateTargetSetLayer
		}))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.endingBtn, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
			content = i18n("child_end_sure_tip"),
			onYes = function ()
				pg.PerformMgr.GetInstance():PlayOne(EducateConst.FIRST_ENTER_END_PERFORM, function ()
					slot0_1:emit(EducateMediator.ON_ENDING_TRIGGER)
				end)
			end
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.resetBtn, function ()
		slot0_1:emit(EducateBaseUI.EDUCATE_ON_MSG_TIP, {
			content = i18n("child_reset_sure_tip"),
			onYes = function ()
				slot0_1:emit(EducateMediator.ON_GAME_RESET)
			end
		})
	end, SFX_PANEL)

	slot1 = "anim_educate_bottom_show"

	if slot0_1.contextData and slot0_1.contextData.isMainEnter then
		slot1 = "anim_educate_bottom_in"
	end

	slot0_1._tf:GetComponent(typeof(Animation)):Play(slot1)
end

slot0.playGuide = function(slot0, slot1)
	if not pg.NewStoryMgr.GetInstance():IsPlayed(slot1) then
		pg.NewGuideMgr.GetInstance():Play(slot1)
		pg.m02:sendNotification(GAME.STORY_UPDATE, {
			storyId = slot1
		})
	end
end

slot0.onEnterVirtualStage = function(slot0)
	getProxy(EducateProxy):SetVirtualStage(true)
	slot0:emit(EducateMediator.ENTER_VIRTUAL_STAGE)
end

slot0.Flush = function(slot0)
	local slot2
	if not slot0:GetLoaded() then
		return
	end

	slot0.curTime = getProxy(EducateProxy):GetCurTime()
	slot0.status = getProxy(EducateProxy):GetGameStatus()
	slot2 = getProxy(EducateProxy):InVirtualStage()

	setActive(slot0.mapBtn:Find("lock"), not EducateHelper.IsSystemUnlock(EducateConst.SYSTEM_GO_OUT) or slot2)
	setActive(slot0.planBtn, slot0.status ~= EducateConst.STATUES_ENDING and slot0.status ~= EducateConst.STATUES_RESET)
	setActive(slot0.mapBtn, slot0.status ~= EducateConst.STATUES_ENDING and slot0.status ~= EducateConst.STATUES_RESET)
	slot0:updateMapBtnTips()
	setActive(slot0.schoolBtn, slot0:isSchoolBtnShow() and not slot2)
	setActive(slot0.upgradeBtn, slot0:isUpgradeBtnShow() and not slot2)
	slot0:updateTargetSetBtn()
	setActive(slot0.endingBtn, slot0.status == EducateConst.STATUES_ENDING)
	setActive(slot0.resetBtn, slot0.status == EducateConst.STATUES_RESET)

	if isActive(slot0.schoolBtn) or isActive(slot0.upgradeBtn) or isActive(slot0.targetSetBtn) then
		setActive(slot0.planBtn, false)
	end
end

slot0.isSchoolBtnShow = function(slot0)
	return slot0.status == EducateConst.STATUES_PREPARE and EducateHelper.IsSameDay(slot0.curTime, slot0.targetSetDays[2])
end

slot0.isUpgradeBtnShow = function(slot0)
	return slot0.status == EducateConst.STATUES_PREPARE and (EducateHelper.IsSameDay(slot0.curTime, slot0.targetSetDays[3]) or EducateHelper.IsSameDay(slot0.curTime, slot0.targetSetDays[4]))
end

slot0.isTargetSetBtnShow = function(slot0)
	return slot0.status == EducateConst.STATUES_PREPARE and not isActive(slot0.schoolBtn) and not isActive(slot0.upgradeBtn)
end

slot0.updateTargetSetBtn = function(slot0)
	slot1 = slot0:isTargetSetBtnShow()

	setActive(slot0.targetSetBtn, slot1)

	if slot1 then
		setActive(slot0.mapBtn:Find("lock"), true)
	end
end

slot0.updateMapBtnTips = function(slot0)
	local slot3
	EducateTipHelper.GetSiteUnlockTipIds()

	slot1 = getProxy(EducateProxy):GetShowSiteIds()
	slot3 = underscore.any(slot1, function (slot0)
		return underscore.any(getProxy(EducateProxy):GetOptionsBySiteId(slot0), function (slot0)
			return slot0:IsShowLimit()
		end)
	end)

	setActive(slot0.mapBtn:Find("tips/new"), underscore.any(slot1, function (slot0)
		return EducateTipHelper.IsShowNewTip(EducateTipHelper.NEW_SITE, slot0)
	end))
	setActive(slot0.mapBtn:Find("tips/limit"), slot3)
end

slot0.OnDestroy = function(slot0)
end

return slot0
