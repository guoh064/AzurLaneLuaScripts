local slot0_0
slot0_0 = class("CurrentWorldBossChallengePage", import(".BaseWorldBossChallengePage"))
slot0_0.Listeners = {
	onPtUpdated = "OnPtUpdated",
	onRankListUpdated = "OnRankListUpdated",
	onCacheBossUpdated = "OnCacheBossUpdated"
}

slot0_0.getUIName = function(slot0)
	return "CurrentWorldBossChallengeUI"
end

slot0_0.OnFilterBoss = function(slot0, slot1)
	return WorldBossConst._IsCurrBoss(slot1)
end

slot0_0.Setup = function(slot0_1, slot1)
	for slot5, slot6_1 in pairs(slot0_0.Listeners) do
		slot0_1[slot5] = function (...)
			slot0_0[slot6_1](slot0_1, ...)
		end
	end

	slot0_1.proxy = slot1
end

slot0_0.AddListeners = function(slot0, slot1)
	slot0_0.super.AddListeners(slot0, slot1)
	slot1:AddListener(WorldBossProxy.EventPtUpdated, slot0.onPtUpdated)
end

slot0_0.RemoveListeners = function(slot0, slot1)
	slot0_0.super.RemoveListeners(slot0, slot1)
	slot1:RemoveListener(WorldBossProxy.EventPtUpdated, slot0.onPtUpdated)
end

slot0_0.OnPtUpdated = function(slot0, slot1)
	if slot0.ptBtn then
		slot0.ptBtn:Update()
	end
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.awardPage = WorldBossAwardPage.New(slot0._tf.parent.parent, slot0.event)
	slot0.switchBtn = slot0._tf:Find("detail_btn")
	slot0.archivesChallengeBtn = slot0._tf:Find("archives_list_btn")
	slot0.awardBtn = slot0._tf:Find("main/award_btn")

	setActive(slot0.archivesChallengeBtn, not LOCK_WORLDBOSS_ARCHIVES)
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		local slot0
		slot0 = nowWorld():GetBossProxy():GetSelfBoss()

		if slot0 and not WorldBossConst._IsCurrBoss(slot0) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("archives_boss_was_opened"))
		else
			slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_CURRENT)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.archivesChallengeBtn, function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_ARCHIVES_CHALLENGE)
	end, SFX_PANEL)
	onToggle(slot0_1, slot0_1._tf:Find("list_panel/frame/filter/toggles/world"), function (slot0)
		slot0_1.filterFlags[1] = slot0 and WorldBoss.BOSS_TYPE_WORLD or -1

		slot0_1:CheckToggle()
		slot0_1:UpdateNonProcessList()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("point/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_boss_help_meta.tip
		})
	end, SFX_PANEL)

	slot0_1.ptBtn = WorldbossPtBtn.New(slot0_1._tf:Find("point"))
end

slot0_0.CheckToggle = function(slot0)
	slot0_0.super.CheckToggle(slot0)

	if _.all(slot0.filterFlags, function (slot0)
		return slot0 == -1
	end) then
		triggerToggle(slot0._tf:Find("list_panel/frame/filter/toggles/world"), true)
	end
end

slot0_0.UpdateMainView = function(slot0_1, slot1_1, slot2)
	slot0_0.super.UpdateMainView(slot0_1, slot1_1, slot2)
	setActive(slot0_1.awardBtn, not slot1_1:isDeath())
	onButton(slot0_1, slot0_1.awardBtn, function ()
		slot0_1.awardPage:ExecuteAction("Update", slot1_1)
	end, SFX_PANEL)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.awardPage then
		slot0.awardPage:Destroy()

		slot0.awardPage = nil
	end

	if slot0.ptBtn then
		slot0.ptBtn:Dispose()

		slot0.ptBtn = nil
	end
end

return slot0_0
