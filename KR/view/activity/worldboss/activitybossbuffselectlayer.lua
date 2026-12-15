slot0 = class("ActivityBossBuffSelectLayer", import("view.base.BaseUI"))

slot0.getUIName = function(slot0)
	return "ActivityBossBuffSelectUI"
end

slot0.init = function(slot0)
	slot0.buffList = slot0._tf:Find("BuffList")
	slot0.buffScrollComp = slot0.buffList:Find("ScrollView"):GetComponent("LScrollRect")
	slot0.activeBuffRect = slot0._tf:Find("Active")
	slot0.activeBuffScrollComp = slot0.activeBuffRect:Find("ScrollView"):GetComponent("LScrollRect")
	slot0.startBtn = slot0._tf:Find("Start")
	slot0.top = slot0._tf:Find("top")

	setText(slot0._tf:Find("BuffList/Title/Text"), i18n("activityboss_sp_all_buff"))
	setText(slot0._tf:Find("Rewards/Desc"), i18n("activityboss_sp_best_score"))
	setText(slot0._tf:Find("Rewards/Reward/Text"), i18n("activityboss_sp_display_reward"))
	setText(slot0._tf:Find("Active/Title/Text"), i18n("activityboss_sp_active_buff"))
	setText(slot0._tf:Find("Active/PT/Title"), i18n("activityboss_sp_score_bonus"))
end

slot0.didEnter = function(slot0_1)
	local slot1_1
	slot0_1.buffDatas = {}
	slot0_1.buffs = _.map(slot0_1.contextData.spEnemyInfo:GetSelectableBuffs(), function (slot0)
		local slot1
		slot1 = ActivityBossBuff.New({
			configId = slot0
		})
		slot0_1.buffDatas[slot1] = {}

		return slot1
	end)
	slot1_1 = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_BOSS_BATTLE_MARK_2)

	_.each(slot1_1:GetHistoryBuffs(), function (slot0_2)
		slot0_1.buffDatas[_.detect(slot0_1.buffs, function (slot0)
			return slot0:GetConfigID() == slot0_2
		end)].selected = true
	end)

	slot0_1.rewards = slot0_1.contextData.spEnemyInfo:GetRewards()
	slot0_1.targets = slot0_1.contextData.spEnemyInfo:GetScoreTargets()
	slot0_1.score = slot0_1.contextData.score

	slot0_1.buffScrollComp.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateBuffItem(slot0 + 1, slot1)
	end

	slot0_1.activeBuffScrollComp.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateActiveBuffItem(slot0 + 1, slot1)
	end

	onButton(slot0_1, slot0_1.top:Find("back_btn"), function ()
		slot0_1:closeView()
	end, SOUND_BACK)
	onButton(slot0_1, slot0_1.top:Find("option"), function ()
		slot0_1:quickExitFunc()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Rewards/Reward"), function ()
		slot0_1:emit(ActivityBossBuffSelectMediator.SHOW_REWARDS, slot0_1.rewards, slot0_1.targets, slot1_1:GetHighestScore())
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.startBtn, function ()
		slot0_1:emit(ActivityBossBuffSelectMediator.ON_START, slot0_1.activeBuffs)
	end, SFX_PANEL)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	setText(slot0_1._tf:Find("Rewards/Score"), slot1_1:GetHighestScore())
	slot0_1:UpdateView()
end

slot0.UpdateView = function(slot0)
	slot0.buffScrollComp:SetTotalCount(#slot0.buffs)
	slot0:UpdateActiveBuffs()
end

slot0.UpdateBuffItem = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot5_1
	slot3 = tf(slot2)
	slot4 = slot0_1.buffs[slot1]
	slot5_1 = slot0_1.buffDatas[slot4]

	setActive(slot3:Find("Selected"), slot5_1.selected)
	setText(slot3:Find("Name/Text"), slot4:GetDesc())
	setText(slot3:Find("PT/Text"), "+" .. slot4:GetBonusText())
	GetImageSpriteFromAtlasAsync(slot4:GetIconPath(), "", slot3:Find("Item/Icon"))
	onButton(slot0_1, slot3, function ()
		slot5_1.selected = not slot5_1.selected

		slot0_1:UpdateView()
	end, SFX_PANEL)
end

slot0.UpdateActiveBuffs = function(slot0_1)
	local slot2, slot4
	slot0_1.activeBuffs = _.select(slot0_1.buffs, function (slot0)
		return slot0_1.buffDatas[slot0].selected
	end)
	slot2 = slot0_1.activeBuffScrollComp

	slot2:SetTotalCount(math.max(math.floor((#slot0_1.activeBuffs - 1) / 5) + 1, 4) * 5)

	slot4 = slot0_1.activeBuffRect

	setText(slot4:Find("PT/Text"), "+" .. Mathf.Round(_.reduce(slot0_1.activeBuffs, 0, function (slot0, slot1)
		return slot0 + slot1:GetBonus()
	end) * 100) .. "%")
end

slot0.UpdateActiveBuffItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = tf(slot2)
	slot4 = slot0.activeBuffs[slot1]

	setActive(slot3:Find("Icon"), tobool(slot4))

	if not slot4 then
		return
	end

	GetImageSpriteFromAtlasAsync(slot4:GetIconPath(), "", slot3:Find("Icon"))
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
