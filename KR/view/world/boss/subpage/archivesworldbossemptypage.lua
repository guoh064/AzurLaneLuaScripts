local slot0_0
slot0_0 = class("ArchivesWorldBossEmptyPage", import(".BaseWorldBossEmptyPage"))

slot0_0.getUIName = function(slot0)
	return "ArchivesWorldBossEmptyUI"
end

slot0_0.OnInit = function(slot0_1)
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_archives_boss_help.tip
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("list_btn"), function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_ARCHIVES_CHALLENGE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.activeBtn, function ()
		local slot0
		slot0 = WorldBossConst.GetAchieveState()

		if slot0 == WorldBossConst.ACHIEVE_STATE_NOSTART then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_no_select_archives"))
		elseif slot0 == WorldBossConst.ACHIEVE_STATE_STARTING then
			if WorldBossConst.CanUnlockArchivesBoss() then
				slot0_1:emit(WorldBossMediator.ON_ACTIVE_ARCHIVES_BOSS)
			else
				pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_archives_item_count_noenough"))
			end
		elseif slot0 == WorldBossConst.ACHIEVE_STATE_CLEAR then
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_archives_are_clear"))
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.progressTr, function ()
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

	if not pg.NewStoryMgr.GetInstance():IsPlayed("WorldG193") then
		WorldGuider.GetInstance():PlayGuide("WorldG193")
	end
end

slot0_0.OnUpdate = function(slot0)
	local slot1, slot2, slot4
	slot0.archivesWorldbossBtn = slot0.archivesWorldbossBtn or ArchivesWorldbossBtn.New(slot0._tf:Find("archives_btn"), slot0.event)
	slot1 = WorldBossConst.GetAchieveState()
	slot2 = nil

	if slot1 == WorldBossConst.ACHIEVE_STATE_NOSTART then
		slot2 = "text04"
	elseif slot1 == WorldBossConst.ACHIEVE_STATE_CLEAR then
		slot2 = "text05"
	end

	if slot2 then
		local slot3_1
		slot3_1 = slot0.noItem:GetComponent(typeof(Image))

		GetSpriteFromAtlasAsync("ui/WorldBossUI_atlas", slot2, function (slot0)
			slot3_1.sprite = slot0
		end)
		slot3_1:SetNativeSize()
	end

	slot4 = WorldBossConst.GetAchieveState() == WorldBossConst.ACHIEVE_STATE_STARTING

	if slot4 then
		slot0:UpdateUseItemStyle(WorldBossConst.BossId2MetaId(WorldBossConst.GetArchivesId()))
	end

	setActive(slot0.useItem, slot4)
	setActive(slot0.noItem, not slot4)
	slot0.archivesWorldbossBtn:Flush()
end

slot0_0.OnUpdateRes = function(slot0)
	if not slot0.progressTxt then
		return
	end

	slot1, slot2, slot3 = WorldBossConst.GetAchieveBossConsume()
	slot0.progressTxt.text = WorldBossConst.GetAchieveBossItemProgress() .. "/" .. slot3
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.archivesWorldbossBtn then
		slot0.archivesWorldbossBtn:Dispose()

		slot0.archivesWorldbossBtn = nil
	end
end

return slot0_0
