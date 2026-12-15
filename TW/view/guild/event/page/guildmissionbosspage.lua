local slot0_0
slot0_0 = class("GuildMissionBossPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "GuildMissionBossPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.hp = slot0._tf:Find("hp/bar")
	slot0.hpProgress = slot0._tf:Find("hp/bar/Text"):GetComponent(typeof(Text))
	slot0.hpL = slot0.hp.rect.width
	slot0.titleTxt = slot0._tf:Find("title"):GetComponent(typeof(Text))
	slot0.assaultBtn = slot0.rtAdapt:Find("btn_a_formation")
	slot0.battleBtn = slot0.rtAdapt:Find("btn_go")
	slot0.reportBtn = slot0.rtAdapt:Find("btn_report")
	slot0.reportTip = slot0.rtAdapt:Find("btn_report/tip")
	slot0.reportTipTxt = slot0.rtAdapt:Find("btn_report/tip/Text"):GetComponent(typeof(Text))
	slot0.cntTxt = slot0.rtAdapt:Find("btn_go/cnt/Text"):GetComponent(typeof(Text))
	slot0.rankList = UIItemList.New(slot0._tf:Find("rank/content"), slot0._tf:Find("rank/content/tpl"))
	slot0.paintingTF = slot0._tf:Find("painting")
	slot0.prefabTF = slot0._tf:Find("prefab")
	slot0.viewAllBtn = slot0._tf:Find("rank/view_all")
	slot0.allRankPage = GuildBossRankPage.New(slot0._parentTf, slot0.event)

	setActive(slot0.viewAllBtn, PLATFORM_CODE ~= PLATFORM_JP)

	slot0.eventTimerTxt = slot0._tf:Find("timer/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("timer/label"), i18n("guild_time_remaining_tip"))

	slot0.timeView = GuildEventTimerView.New()
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.assaultBtn, function ()
		slot0_1:emit(GuildEventLayer.OPEN_BOSS_ASSULT)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.battleBtn, function ()
		if not slot0_1:ExistActiveEvent() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_battle_is_end"))

			return
		end

		if slot0_1.bossMission:IsReachDailyCnt() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_boss_cnt_no_enough"))

			return
		end

		if slot0_1.bossMission:IsDeath() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_battle_is_end"))

			return
		end

		slot0_1:emit(GuildEventLayer.ON_OPEN_BOSS_FORMATION, slot0_1.bossMission)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.reportBtn, function ()
		slot0_1:emit(GuildEventMediator.ON_OPEN_REPORT)
	end, SFX_PANEL)
end

slot0_0.UpdateMission = function(slot0, slot1)
	slot0.bossMission = slot1
end

slot0_0.OnReportUpdated = function(slot0)
	local slot2
	slot2 = _.select(_.values(getProxy(GuildProxy):GetReports()), function (slot0)
		return slot0:CanSubmit()
	end)

	setActive(slot0.reportTip, #slot2 > 0)

	if #slot2 > 0 then
		slot0.reportTipTxt.text = #slot2
	end
end

slot0_0.Show = function(slot0, slot1)
	slot0:UpdateMission(slot1)
	slot0:InitRanks()
	slot0:UpdateView()
	slot0:UpdatePainting()

	if slot0.contextData.editBossFleet then
		triggerButton(slot0.battleBtn)
	end

	setActive(slot0.battleBtn:Find("selected"), slot1:IsReachDailyCnt())
	slot0:OnReportUpdated()

	slot0.titleTxt.text = slot1:getConfig("name")

	slot0:CheckFleetShipState()
	slot0.timeView:Flush(slot0.eventTimerTxt, getProxy(GuildProxy):getRawData():GetActiveEvent())
end

slot0_0.CheckFleetShipState = function(slot0)
	local slot3, slot4
	slot1 = slot0.bossMission
	slot3 = {}

	for slot7, slot8 in ipairs({
		slot1:GetMainFleet(),
		slot1:GetSubFleet()
	}) do
		if slot8:ExistInvailShips() or slot8:ExistInvalidCommanders() then
			table.insert(slot3, slot8)
		end
	end

	if #slot3 > 0 then
		slot4 = pg.MsgboxMgr.GetInstance()
		slot8 = "guild_boss_formation_exist_invaild_ship"
		slot7 = i18n(slot8)

		slot4:ShowMsgBox({
			hideNo = true,
			content = slot7
		})

		slot0.contextData.editBossFleet = {}

		for slot7, slot8 in ipairs(slot3) do
			slot0.contextData.editBossFleet[slot8.id] = slot8
		end

		slot0:emit(GuildEventMediator.ON_CLEAR_BOSS_FLEET_INVAILD_SHIP)
	end
end

slot0_0.UpdateView = function(slot0)
	if getProxy(GuildProxy):ShouldRefreshBoss() then
		slot0:emit(GuildEventMediator.ON_GET_BOSS_INFO)
	else
		slot0:UpdateBossInfo()
		slot0:AddBossTimer()
		slot0_0.super.Show(slot0)
	end
end

slot0_0.UpdatePainting = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0_1.bossMission
	slot3 = slot1
	slot2 = slot1.GetPainting(slot3)
	slot3 = slot2 and slot2 ~= ""

	if slot3 then
		slot0_1._loader:GetPaintingPrefab({
			slot0_1.paintingTF,
			slot2,
			"chuanwu",
			nil,
			"guildpainting/"
		}, true, nil)
	else
		slot4 = slot1:GetEmenyId()

		LoadSpriteAsync("guildboss/" .. slot4, "", function (slot0)
			local slot1
			if slot0_1:CheckState(BaseSubView.STATES.DESTROY) then
				return
			end

			if slot0 then
				slot1 = GetOrAddComponent(slot0_1.prefabTF:Find("frame/model"), "Image")
				slot1.sprite = slot0

				slot1:SetNativeSize()
			end
		end)

		slot5 = slot0_1.prefabTF:Find("name/Image"):GetComponent(typeof(Image))
		slot5.sprite = LoadSprite("guildboss/name_" .. slot4, "")

		slot5:SetNativeSize()
	end

	setActive(slot0_1.paintingTF, slot3)
	setActive(slot0_1.prefabTF, not slot3)
end

slot0_0.UpdateBossInfo = function(slot0)
	local slot7
	slot1 = slot0.bossMission
	slot4 = slot1:GetHp() / math.max(slot1:GetTotalHp(), 1)
	slot6 = tf(slot0.hp)
	slot6.sizeDelta = Vector2(slot0.hpL * slot4, slot6.sizeDelta.y)
	slot4 = slot4 * 100
	slot0.hpProgress.text = math.max(slot4 - slot4 % 0.1, 1) .. "%"
	slot7 = slot1:GetCanUsageCnt()
	slot0.cntTxt.text = "<color=" .. (slot7 > 0 and COLOR_GREEN or COLOR_RED) .. ">" .. slot7 .. "</color>/" .. GuildConst.MISSION_BOSS_MAX_CNT()
end

slot0_0.InitRanks = function(slot0)
	if getProxy(GuildProxy):ShouldRefreshBossRank() then
		slot0:emit(GuildEventMediator.ON_REFRESH_BOSS_RANK)
	else
		slot0:UpdateRank()
		slot0:AddRankTimer()
	end
end

slot0_0.UpdateRank = function(slot0_1)
	local slot2, slot1_1
	slot1_1 = getProxy(GuildProxy)
	slot1_1 = slot1_1:GetBossRank()

	table.sort(slot1_1, function (slot0, slot1)
		return slot1.damage < slot0.damage
	end)

	slot2 = slot0_1.rankList

	slot2:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1_1[slot1 + 1]

			setText(slot2:Find("no"), slot1 + 1)
			setText(slot2:Find("name"), slot3.name)
			setText(slot2:Find("Text"), slot3.damage)
		end
	end)

	slot2 = slot0_1.rankList

	slot2:align(math.min(3, #slot1_1))
	onButton(slot0_1, slot0_1.viewAllBtn, function ()
		slot0_1.allRankPage:ExecuteAction("Show", slot1_1)
	end, SFX_PANEL)
end

slot0_0.ExistActiveEvent = function(slot0)
	local slot1, slot2
	slot1 = getProxy(GuildProxy):getRawData()
	slot2 = slot1
	slot1 = slot1.GetActiveEvent(slot2)

	return slot1 and not slot1:IsExpired()
end

slot0_0.AddRankTimer = function(slot0_1)
	local slot1
	if not slot0_1:ExistActiveEvent() then
		return
	end

	if slot0_1.rankTimer then
		slot0_1.rankTimer:Stop()

		slot0_1.rankTimer = nil
	end

	slot1 = slot0_1.bossMission
	slot0_1.rankTimer = Timer.New(function ()
		slot0_1:emit(GuildEventMediator.ON_REFRESH_BOSS_RANK)
	end, GuildConst.FORCE_REFRESH_MISSION_BOSS_RANK_TIME, 1)

	slot0_1.rankTimer:Start()
end

slot0_0.AddBossTimer = function(slot0_1)
	if not slot0_1:ExistActiveEvent() then
		return
	end

	if slot0_1.bossTimer then
		slot0_1.bossTimer:Stop()

		slot0_1.bossTimer = nil
	end

	slot0_1.bossTimer = Timer.New(function ()
		slot0_1:emit(GuildEventMediator.ON_GET_BOSS_INFO)
	end, GuildConst.FORCE_REFRESH_BOSS_TIME, 1)

	slot0_1.bossTimer:Start()
end

slot0_0.OnDestroy = function(slot0)
	if slot0.rankTimer then
		slot0.rankTimer:Stop()

		slot0.rankTimer = nil
	end

	if slot0.bossTimer then
		slot0.bossTimer:Stop()

		slot0.bossTimer = nil
	end

	slot0.allRankPage:Destroy()
	slot0.timeView:Dispose()
end

return slot0_0
