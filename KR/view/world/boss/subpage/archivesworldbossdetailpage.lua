local slot0_0
slot0_0 = class("ArchivesWorldBossDetailPage", import(".BaseWorldBossDetailPage"))

slot0_0.getUIName = function(slot0)
	return "ArchivesWorldBossDetailUI"
end

slot0_0.OnAutoBattleResult = function(slot0, slot1)
	slot0.autoBattleResultMsg:ExecuteAction("Show", {
		battleCnt = slot1.cnt,
		damage = slot1.damage,
		oil = slot1.oil
	})
	slot0:Flush()
	slot0:UpdatePainting(slot0.groupId)
end

slot0_0.OnAutoBattleStart = function(slot0)
	slot0:Flush()
	slot0:UpdatePainting(slot0.groupId)
end

slot0_0.GetResSuffix = function(slot0)
	return "_archives"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.currProgressTr = slot0._tf:Find("progress")
	slot0.currProgressTxt = slot0._tf:Find("progress/value"):GetComponent(typeof(Text))
	slot0.listBtn = slot0._tf:Find("list_btn")
	slot0.archivesWorldbossBtn = ArchivesWorldbossBtn.New(slot0._tf:Find("archives_btn"), slot0.event)
	slot0.autoBattleBtn = slot0._tf:Find("btns/auto_btn")
	slot0.autoBattleTimeTxt = slot0.autoBattleBtn:Find("Text"):GetComponent(typeof(Text))
	slot0.battleMask = slot0._tf:Find("battle_mask")
	slot0.helpWindow = ArchivesWorldBossHelpPage.New(slot0._parentTf.parent, slot0.event)
	slot0.autoBattleTip = ArchivesWorldBossAutoBattleTipPage.New(slot0._parentTf.parent, slot0.event)
	slot0.autoBattleMsg = ArchivesWorldBossAutoBattleMsgbox.New(slot0._parentTf.parent, slot0.event)
	slot0.autoBattleResultMsg = ArchivesWorldBossAutoBattleResultMsg.New(slot0._parentTf.parent, slot0.event)
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.listBtn, function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_ARCHIVES_CHALLENGE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.currProgressTr, function ()
		local slot1
		slot0 = WorldBossConst.GetAchieveBossItemInfo()
		slot1 = pg.MsgboxMgr.GetInstance()

		slot1:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_DROP_ITEM,
			name = slot0.name,
			content = slot0.display,
			iconPath = slot0.icon,
			frame = slot0.rarity
		})
	end, SFX_PANEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_archives_boss_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleMask, function ()
		triggerButton(slot0_1.autoBattleBtn)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.autoBattleBtn, function ()
		local slot1, slot3, slot4, slot5
		if slot0_1.boss:GetExpiredTime() < pg.TimeMgr.GetInstance():GetServerTime() + WorldBossConst.GetArchivesBossAutoBattleSecond() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_no_time_to_auto_battle"))

			return
		end

		slot1 = WorldBossConst.GetAutoBattleState(slot0_1.boss)

		if slot1 == WorldBossConst.AUTO_BATTLE_STATE_STARTING then
			slot0_1.autoBattleMsg:ExecuteAction("Show", {
				onContent = function ()
					local slot0
					slot0 = WorldBossConst.GetAutoBattleLeftTime()

					if slot0 <= 0 then
						return nil
					end

					return pg.TimeMgr.GetInstance():DescCDTime(slot0)
				end,
				title = i18n("world_boss_archives_stop_auto_battle_title"),
				yesText = i18n("world_boss_archives_continue_auto_battle"),
				noText = i18n("world_boss_archives_stop_auto_battle"),
				onNo = function ()
					slot0_1:emit(WorldBossMediator.ON_ARCHIVES_BOSS_STOP_AUTO_BATTLE, slot0_1.boss.id)
				end
			})
		elseif slot1 == WorldBossConst.AUTO_BATTLE_STATE_HIDE then
			pg.TipsMgr.GetInstance():ShowTip(i18n("world_word_expired"))
		elseif slot1 == WorldBossConst.AUTO_BATTLE_STATE_LOCK then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_archives_auto_battle_unopen"))
		else
			slot3 = WorldBossConst.GetAutoBattleCnt()
			slot4 = WorldBossConst.GetAutoBattleOilConsume()
			slot5 = WorldBossConst.GetArchivesBossAutoBattleMinute()

			slot0_1.autoBattleTip:ExecuteAction("Show", {
				highestDamage = WorldBossConst.GetHighestDamage(),
				autoBattleCnt = slot3,
				oil = slot4,
				time = slot5,
				onYes = function ()
					slot0_1:emit(WorldBossMediator.ON_ARCHIVES_BOSS_AUTO_BATTLE, slot0_1.boss.id)
				end
			})
		end
	end, SFX_PANEL)
end

slot0_0.OnStart = function(slot0)
	if nowWorld():GetBossProxy():InAutoBattle() then
		pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_archives_need_stop_auto_battle"))

		return
	end

	slot0_0.super.OnStart(slot0)
end

slot0_0.OnRescue = function(slot0)
	if slot0.helpWindow then
		slot0.helpWindow:ExecuteAction("Update", slot0.boss)
	end
end

slot0_0.OnUpdateRes = function(slot0)
	if not slot0.currProgressTxt then
		return
	end

	slot1, slot2, slot3 = WorldBossConst.GetAchieveBossConsume()
	slot0.currProgressTxt.text = WorldBossConst.GetAchieveBossItemProgress() .. "/" .. slot3
end

slot0_0.UpdateMainInfo = function(slot0)
	local slot1, slot2, slot3
	slot0_0.super.UpdateMainInfo(slot0)

	slot1 = slot0.boss
	slot2 = slot1:GetHP()
	slot3 = slot1:GetMaxHp()
	slot0.levelTxt.text = slot1:GetLevel()
	slot0.hpTxt.text = slot2 .. "/<color=#CF4E24>" .. slot3 .. "</color>"
end

slot0_0.OnPaintingLoad = function(slot0)
	local slot1, slot5
	slot1 = slot0.painting:Find("fitter")

	if slot1.childCount > 0 then
		slot4 = WorldBossConst.GetAutoBattleState(slot0.boss) == WorldBossConst.AUTO_BATTLE_STATE_STARTING
		slot5 = GetOrAddComponent(slot1:GetChild(0), typeof(Gradient))

		if slot5 then
			slot5.enabled = slot4
		end
	end
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:Flush()
end

slot0_0.OnBossExpired = function(slot0)
	if WorldBossConst.GetAutoBattleState(slot0.boss) == WorldBossConst.AUTO_BATTLE_STATE_STARTING then
		if WorldBossConst.GetAutoBattleLeftTime() <= 0 then
			slot0:emit(WorldBossMediator.ON_ARCHIVES_BOSS_AUTO_BATTLE_TIMEOVER, slot0.boss.id)
		end

		return
	end

	slot0:emit(WorldBossMediator.ON_SELF_BOSS_OVERTIME)
end

slot0_0.Flush = function(slot0)
	local slot1, slot3, slot2_1
	slot0.archivesWorldbossBtn:Flush()

	slot1 = WorldBossConst.GetAutoBattleState(slot0.boss)
	slot2_1 = slot0.autoBattleBtn:GetComponent(typeof(Image))

	slot0:RemoveBattleTimer()
	setActive(slot0.battleMask, false)

	slot0.autoBattleTimeTxt.text = ""
	slot3 = nil

	if slot1 == WorldBossConst.AUTO_BATTLE_STATE_LOCK then
		slot3 = "auto_03"
	elseif slot1 == WorldBossConst.AUTO_BATTLE_STATE_STARTING then
		slot3 = "auto_02"

		slot0:AddBattleTimer()
		setActive(slot0.battleMask, true)
	else
		slot3 = "auto_01"
	end

	LoadSpriteAsync("ui/WorldBossUI_atlas", slot3, function (slot0)
		slot2_1.sprite = slot0
	end)
	setActive(slot0.autoBattleBtn, slot1 ~= WorldBossConst.AUTO_BATTLE_STATE_HIDE)
	setGray(slot0.startBtn, WorldBossConst.AUTO_BATTLE_STATE_STARTING == slot1, true)
end

slot0_0.AddBattleTimer = function(slot0_1)
	if slot0_1.boss:IsExpired() then
		return
	end

	if WorldBossConst.GetAutoBattleLeftTime() <= 0 then
		slot0_1:emit(WorldBossMediator.ON_ARCHIVES_BOSS_AUTO_BATTLE_TIMEOVER, slot0_1.boss.id)

		return
	end

	slot0_1.timer = Timer.New(function ()
		local slot0
		slot0 = WorldBossConst.GetAutoBattleLeftTime()

		if slot0 < 0 then
			slot0_1:RemoveBattleTimer()

			slot0_1.autoBattleTimeTxt.text = ""
		end

		if slot0 < 0 and slot0_1.boss then
			slot0_1:emit(WorldBossMediator.ON_ARCHIVES_BOSS_AUTO_BATTLE_TIMEOVER, slot0_1.boss.id)
		else
			slot0_1.autoBattleTimeTxt.text = pg.TimeMgr.GetInstance():DescCDTime(slot0)
		end
	end, 1, -1)

	slot0_1.timer.func()
	slot0_1.timer:Start()
end

slot0_0.RemoveBattleTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:RemoveBattleTimer()
end

slot0_0.OnDestroy = function(slot0)
	local slot1
	if slot0.painting:Find("fitter").childCount > 0 then
		slot1 = slot0.painting:Find("fitter"):GetChild(0)

		if slot1 and slot1:GetComponent(typeof(Gradient)) then
			slot1:GetComponent(typeof(Gradient)).enabled = false
		end
	end

	if slot0.helpWindow then
		slot0.helpWindow:Destroy()

		slot0.helpWindow = nil
	end

	if slot0.autoBattleTip then
		slot0.autoBattleTip:Destroy()

		slot0.autoBattleTip = nil
	end

	if slot0.autoBattleMsg then
		slot0.autoBattleMsg:Destroy()

		slot0.autoBattleMsg = nil
	end

	if slot0.archivesWorldbossBtn then
		slot0.archivesWorldbossBtn:Dispose()

		slot0.archivesWorldbossBtn = nil
	end

	if slot0.autoBattleResultMsg then
		slot0.autoBattleResultMsg:Destroy()

		slot0.autoBattleResultMsg = nil
	end

	slot0_0.super.OnDestroy(slot0)
end

return slot0_0
