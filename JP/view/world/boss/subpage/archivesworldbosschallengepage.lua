local slot0_0
slot0_0 = class("ArchivesWorldBossChallengePage", import(".BaseWorldBossChallengePage"))

slot0_0.getUIName = function(slot0)
	return "ArchivesWorldBossChallengeUI"
end

slot0_0.OnFilterBoss = function(slot0, slot1)
	return not WorldBossConst._IsCurrBoss(slot1)
end

slot0_0.GetResSuffix = function(slot0)
	return "_archives"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.switchBtn = slot0._tf:Find("detail_btn")
	slot0.currentChallengeBtn = slot0._tf:Find("current_list_btn")
	slot0.tipTr = slot0._tf:Find("tip")

	setText(slot0.tipTr, i18n("world_boss_archives_boss_tip"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.switchBtn, function ()
		local slot0
		slot0 = nowWorld():GetBossProxy():GetSelfBoss()

		if slot0 and WorldBossConst._IsCurrBoss(slot0) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("current_boss_was_opened"))
		else
			slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_ARCHIVES)
		end
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.currentChallengeBtn, function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_CHALLENGE)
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
end

slot0_0.UpdateEmptyCard = function(slot0)
	local slot2
	slot2 = slot0._tf:Find("list_panel/mask/tpl"):Find("empty"):GetComponent(typeof(Image))

	if WorldBossConst.GetAchieveState() == WorldBossConst.ACHIEVE_STATE_STARTING then
		slot2.sprite = GetSpriteFromAtlas("MetaWorldboss/" .. WorldBossConst.BossId2MetaId(WorldBossConst.GetArchivesId()), "item_04")
	else
		slot2.sprite = GetSpriteFromAtlas("MetaWorldboss/extra_empty", "")
	end

	slot2:SetNativeSize()
end

return slot0_0
