local slot0_0
slot0_0 = class("CurrentWorldBossDetailPage", import(".BaseWorldBossDetailPage"))

slot0_0.getUIName = function(slot0)
	return "CurrentWorldBossDetailUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.listBtn = slot0._tf:Find("list_btn")
	slot0.metaWorldbossBtn = MetaWorldbossBtn.New(slot0._tf:Find("archives_btn"), slot0.event)
	slot0.helpWindow = WorldBossHelpPage.New(slot0._tf, slot0.event)
	slot0.currProgressTr = slot0._tf:Find("progress")
	slot0.currProgressTxt = slot0._tf:Find("progress/value"):GetComponent(typeof(Text))
	slot0.ptBtn = WorldbossPtBtn.New(slot0._tf:Find("point"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.listBtn, function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_CHALLENGE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.currProgressTr, function ()
		local slot1
		slot0 = WorldBossConst.GetCurrBossItemInfo()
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

	onButton(slot0_1, slot3:Find("point/help"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_boss_help_meta.tip
		})
	end, SFX_PANEL)
end

slot0_0.OnUpdateRes = function(slot0)
	slot1, slot2, slot3 = WorldBossConst.GetCurrBossConsume()
	slot0.currProgressTxt.text = WorldBossConst.GetCurrBossItemProgress() .. "/" .. slot3
end

slot0_0.OnUpdatePt = function(slot0)
	if slot0.ptBtn then
		slot0.ptBtn:Update()
	end
end

slot0_0.OnRescue = function(slot0)
	if slot0.helpWindow then
		slot0.helpWindow:ExecuteAction("Update", slot0.boss)
	end
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	slot0:TryPlayGuide()
end

slot0_0.TryPlayGuide = function(slot0)
	if pg.NewStoryMgr.GetInstance():IsPlayed("WorldG191") then
		WorldGuider.GetInstance():PlayGuide("WorldG191_1")
	end

	if pg.NewStoryMgr.GetInstance():IsPlayed("WorldG191_1") and not CurrentWorldBossDetailPage.formDock then
		WorldGuider.GetInstance():PlayGuide("WorldG192")
	end

	CurrentWorldBossDetailPage.formDock = false
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	if slot0.helpWindow then
		slot0.helpWindow:Destroy()

		slot0.helpWindow = nil
	end

	if slot0.metaWorldbossBtn then
		slot0.metaWorldbossBtn:Dispose()

		slot0.metaWorldbossBtn = nil
	end

	if slot0.ptBtn then
		slot0.ptBtn:Dispose()

		slot0.ptBtn = nil
	end
end

return slot0_0
