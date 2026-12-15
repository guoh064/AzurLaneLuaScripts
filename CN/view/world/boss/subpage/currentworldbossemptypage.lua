local slot0_0
slot0_0 = class("CurrentWorldBossEmptyPage", import(".BaseWorldBossEmptyPage"))

slot0_0.getUIName = function(slot0)
	return "CurrentWorldBossEmptyUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0_0.super.OnLoaded(slot0)

	slot0.timeTxt = slot0._tf:Find("time/Text"):GetComponent(typeof(Text))

	slot0:UpdateUseItemStyle(WorldBossConst.GetCurrBossGroup() or "")

	slot0.simulateBtn = slot0._tf:Find("simulate_btn")
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot0_0.super.OnInit(slot0_1)
	onButton(slot0_1, slot0_1.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.world_boss_help_meta.tip
		})
	end, SFX_PANEL)
	setActive(slot0_1.simulateBtn, true)
	onButton(slot0_1, slot0_1.simulateBtn, function ()
		local slot0
		slot0 = slot0_1

		slot0:emit(WorldBossMediator.ON_UPDATE_BOSS_INFO, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				content = i18n("meta_simulated_btn", nowWorld():GetBossProxy().currentBossLV),
				onYes = function ()
					slot0_1:emit(WorldBossMediator.ON_BATTLE, WorldBossConst.GetCurrBossID(), nil, 1, true)
				end
			})
		end)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.progressTr, function ()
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

	onButton(slot0_1, slot3:Find("list_btn"), function ()
		slot0_1:emit(WorldBossScene.ON_SWITCH, WorldBossScene.PAGE_CHALLENGE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.activeBtn, function ()
		if WorldBossConst.CanUnlockCurrBoss() then
			slot0_1:emit(WorldBossMediator.ON_ACTIVE_BOSS, WorldBossConst.GetCurrBossID())
		else
			pg.TipsMgr.GetInstance():ShowTips(i18n("world_boss_item_count_noenough"))
		end
	end, SFX_PANEL)
end

slot0_0.OnUpdate = function(slot0)
	local slot1, slot2, slot3
	slot1 = WorldBossConst.GetCurrBossStartTimeAndEndTime()
	slot2 = pg.TimeMgr.GetInstance()
	slot3 = slot2
	slot2 = slot2.inTime(slot3, slot1)
	slot3 = slot2 and WorldBossConst.CanUnlockCurrBoss()

	setActive(slot0.useItem, slot3)
	setActive(slot0.noItem, not slot3)

	if slot2 then
		slot0.timeTxt.text = pg.TimeMgr.GetInstance():DescDateFromConfig(slot1[1]) .. "~" .. pg.TimeMgr.GetInstance():DescDateFromConfig(slot1[2])
	else
		slot0.timeTxt.text = ""
	end

	slot0.metaWorldbossBtn = slot0.metaWorldbossBtn or MetaWorldbossBtn.New(slot0._tf:Find("archives_btn"), slot0.event)
	slot0.ptBtn = slot0.ptBtn or WorldbossPtBtn.New(slot0._tf:Find("point"))
end

slot0_0.OnUpdateRes = function(slot0)
	if not slot0.progressTxt then
		return
	end

	slot1, slot2, slot3 = WorldBossConst.GetCurrBossConsume()
	slot0.progressTxt.text = WorldBossConst.GetCurrBossItemProgress() .. "/" .. slot3
end

slot0_0.OnUpdatePt = function(slot0, slot1)
	if slot0.ptBtn then
		slot0.ptBtn:Update()
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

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
