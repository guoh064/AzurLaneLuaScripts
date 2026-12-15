local slot0_0
slot0_0 = class("GuildEventLayer", import("...base.BaseUI"))
slot0_0.OPEN_EVENT_INFO = "GuildEventLayer:OPEN_EVENT_INFO"
slot0_0.ON_OPEN_FORMATION = "GuildEventLayer:ON_OPEN_FORMATION"
slot0_0.ON_OPEN_MISSION = "GuildEventLayer:ON_OPEN_MISSION"
slot0_0.OPEN_MISSION_FORAMTION = "GuildEventLayer:OPEN_MISSION_FORAMTION"
slot0_0.ON_OPEN_BOSS = "GuildEventLayer:ON_OPEN_BOSS"
slot0_0.ON_OPEN_BOSS_FORMATION = "GuildEventLayer:ON_OPEN_BOSS_FORMATION"
slot0_0.OPEN_BOSS_ASSULT = "GuildEventLayer:OPEN_BOSS_ASSULT"
slot0_0.SHOW_SHIP_EQUIPMENTS = "GuildEventLayer:SHOW_SHIP_EQUIPMENTS"

slot0_0.getUIName = function(slot0)
	return "GuildEmptyUI"
end

slot0_0.SetPlayer = function(slot0, slot1)
	slot0.player = slot1
end

slot0_0.SetGuild = function(slot0, slot1)
	slot0.guildVO = slot1
	slot0.events = {}
	slot0.activeEvent = nil

	slot0:SetEvents(slot1:GetEvents())

	slot0.myAssaultFleet = slot1:getMemberById(slot0.player.id):GetExternalAssaultFleet()
end

slot0_0.SetEvents = function(slot0, slot1)
	slot0.events = slot1
	slot0.activeEvent = _.detect(slot0.events, function (slot0)
		return slot0:IsActive()
	end)
end

slot0_0.UpdateFleet = function(slot0)
	if slot0.formationPage:GetLoaded() then
		slot0.formationPage:ExecuteAction("OnFleetUpdated", slot0.myAssaultFleet)
	end
end

slot0_0.preload = function(slot0, slot1)
	seriesAsync({
		function (slot0)
			pg.m02:sendNotification(GAME.GET_GUILD_REPORT, {
				callback = slot0
			})
		end,
		function (slot0)
			local slot1
			slot1 = getProxy(GuildProxy):getRawData():GetActiveEvent()

			if not slot1 then
				pg.m02:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
					force = false,
					callback = slot0
				})
			elseif slot1 and slot1:IsExpired() then
				pg.m02:sendNotification(GAME.GUILD_GET_ACTIVATION_EVENT, {
					force = true,
					callback = slot0
				})
			else
				slot0()
			end
		end
	}, slot1)
end

slot0_0.getResource = function(slot0)
	local slot1, slot3, slot4, slot5, slot11, slot12, slot13, slot14, slot2_1
	slot1 = slot0_0.super.getResource(slot0)
	slot2_1 = {
		"ui/GuildEventPage",
		"ui/GuildMissionBossPage",
		"ui/GuildEventUI_atlas",
		"ui/GuildMissionUI_atlas",
		"ui/guildmissionui_atlas",
		"commonbg/guild_event_bg",
		"guildevent/0",
		"guildevent/0_0"
	}

	slot3 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot2_1, slot0) then
			table.insert(slot2_1, slot0)
		end
	end

	slot4 = getProxy(GuildProxy):getRawData()
	slot5 = slot4 and slot4:GetEvents() or {}

	for slot9, slot10 in ipairs(slot5) do
		slot3("guildevent/" .. slot10.id)

		if slot10:IsActive() then
			slot3("GuildMission/" .. slot10:GetTheme())

			slot11 = slot10:GetMissions() or {}

			for slot15, slot16 in pairs(slot11) do
				for slot20, slot21 in ipairs(slot16) do
					slot3("GuildMission/" .. slot21:GetIcon())
				end
			end

			slot12 = slot10:GetBossMission()

			if slot12 then
				slot3("GuildMission/boss_" .. slot12:GetIcon())

				if slot12:IsActive() then
					slot13 = slot12:GetPainting()

					if noEmptyStr(slot13) then
						slot3("guildpainting/" .. slot13)
					else
						slot14 = slot12:GetEmenyId()

						slot3("guildboss/" .. slot14)
						slot3("guildboss/name_" .. slot14)
					end
				end
			end
		end
	end

	for slot9, slot10 in ipairs(slot2_1) do
		if not table.contains(slot1, slot10) then
			table.insert(slot1, slot10)
		end
	end

	return slot1
end

slot0_0.getResource = function(slot0)
	local slot2
	slot2 = {}

	return slot0_0.super.getResource(slot0)
end

slot0_0.UpdateGuild = function(slot0, slot1)
	slot0:SetGuild(slot1)

	if slot0.formationPage and slot0.formationPage:GetLoaded() then
		slot0.formationPage:UpdateData(slot0.guildVO, slot0.player, {
			fleet = slot0.myAssaultFleet
		})
	end

	if slot0.eventPage and slot0.eventPage:GetLoaded() then
		slot0.eventPage:UpdateData(slot0.guildVO, slot0.player, slot0.events)
	end

	if slot0.eventInfoPage and slot0.eventInfoPage:GetLoaded() and slot0.eventInfoPage:isShowing() then
		slot0.eventInfoPage:Refresh(slot1, slot0.player)
	end

	if slot0.showAssultShipPage and slot0.showAssultShipPage:GetLoaded() and slot0.showAssultShipPage:isShowing() then
		slot0:OnMemberAssultFleetUpdate()
	end
end

slot0_0.RefreshMission = function(slot0, slot1)
	local slot2
	slot2 = slot0.activeEvent:GetMissionById(slot1)

	if slot0.eventPage and slot0.eventPage:GetLoaded() then
		slot0.eventPage:OnRefreshNode(slot0.activeEvent, slot2)
	end

	if slot0.missionInfoPage and slot0.missionInfoPage:GetLoaded() then
		slot0.missionInfoPage:OnRefreshMission(slot2)
	end

	if slot0.missionFormationPage and slot0.missionFormationPage:GetLoaded() then
		slot0.missionFormationPage:OnRefreshMission(slot2)
	end
end

slot0_0.RefreshBossMission = function(slot0, slot1)
	local slot2
	slot2 = slot0.activeEvent:GetBossMission()

	if slot0.eventPage and slot0.eventPage:GetLoaded() then
		slot0.eventPage:OnRefreshNode(slot0.activeEvent, slot2)
	end

	if slot0.missionBossPage and slot0.missionBossPage:GetLoaded() then
		slot0.missionBossPage:UpdateMission(slot2)
		slot0.missionBossPage:UpdateView()
	end
end

slot0_0.OnBossRankUpdate = function(slot0)
	slot1 = slot0.activeEvent:GetBossMission()

	if slot0.missionBossPage and slot0.missionBossPage:GetLoaded() then
		slot0.missionBossPage:UpdateMission(slot1)
		slot0.missionBossPage:UpdateRank()
	end
end

slot0_0.OnBossMissionFormationChanged = function(slot0)
	local slot1
	slot1 = slot0.activeEvent:GetBossMission()

	if slot0.missionBossPage and slot0.missionBossPage:GetLoaded() then
		slot0.missionBossPage:UpdateMission(slot1)
	end

	if slot0.missBossForamtionPage and slot0.missBossForamtionPage:GetLoaded() then
		slot0.missBossForamtionPage:UpdateMission(slot1, false)
	end
end

slot0_0.OnMemberAssultFleetUpdate = function(slot0)
	if slot0.showAssultShipPage and slot0.showAssultShipPage:GetLoaded() then
		slot0.showAssultShipPage:UpdateData(slot0.guildVO, slot0.player)
	end
end

slot0_0.OnMyAssultFleetUpdate = function(slot0)
	if slot0.formationPage and slot0.formationPage:GetLoaded() then
		slot0.formationPage:OnFleetUpdated(slot0.myAssaultFleet)
	end
end

slot0_0.OnMyAssultFleetFormationDone = function(slot0)
	if slot0.formationPage and slot0.formationPage:GetLoaded() then
		slot0.formationPage:OnFleetFormationDone()
	end
end

slot0_0.OnReportUpdated = function(slot0)
	if slot0.eventPage and slot0.eventPage:GetLoaded() then
		slot0.eventPage:OnReportUpdated()
	end

	if slot0.missionBossPage and slot0.missionBossPage:GetLoaded() then
		slot0.missionBossPage:OnReportUpdated()
	end
end

slot0_0.OnMissionFormationDone = function(slot0)
	if slot0.missionFormationPage and slot0.missionFormationPage:GetLoaded() and slot0.missionFormationPage:isShowing() then
		slot0.missionFormationPage:OnFormationDone()
	end
end

slot0_0.OnMemberDeleted = function(slot0)
	if slot0.missionBossPage and slot0.missionBossPage:GetLoaded() then
		slot0.missionBossPage:CheckFleetShipState()
	end
end

slot0_0.OnAssultShipBeRecommanded = function(slot0, slot1)
	if slot0.showAssultShipPage and slot0.showAssultShipPage:GetLoaded() then
		slot0.showAssultShipPage:OnAssultShipBeRecommanded(slot1)
	end
end

slot0_0.OnRefreshAllAssultShipRecommandState = function(slot0)
	if slot0.showAssultShipPage and slot0.showAssultShipPage:GetLoaded() then
		slot0.showAssultShipPage:OnRefreshAll()
	end
end

slot0_0.OnBossCommanderFormationChange = function(slot0)
	if slot0.missBossForamtionPage and slot0.missBossForamtionPage:GetLoaded() then
		slot0.missBossForamtionPage:OnBossCommanderFormationChange()
	end
end

slot0_0.OnBossCommanderPrefabFormationChange = function(slot0)
	if slot0.missBossForamtionPage and slot0.missBossForamtionPage:GetLoaded() then
		slot0.missBossForamtionPage:OnBossCommanderPrefabFormationChange()
	end
end

slot0_0.init = function(slot0_1)
	slot0_1:bind(slot0_0.OPEN_EVENT_INFO, function (slot0, slot1)
		slot0_1.eventInfoPage:ExecuteAction("Show", slot0_1.guildVO, slot0_1.player, {
			gevent = slot1
		})
	end)
	slot0_1:bind(slot0_0.ON_OPEN_FORMATION, function (slot0)
		slot0_1.formationPage:ExecuteAction("Show", slot0_1.guildVO, slot0_1.player, {
			fleet = slot0_1.myAssaultFleet
		})
	end)
	slot0_1:bind(slot0_0.ON_OPEN_MISSION, function (slot0, slot1)
		slot0_1.missionInfoPage:ExecuteAction("Show", slot0_1.guildVO, slot0_1.player, {
			mission = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_MISSION_FORAMTION, function (slot0, slot1)
		slot0_1.missionFormationPage:ExecuteAction("Show", slot0_1.guildVO, slot0_1.player, {
			mission = slot1,
			shipCnt = GuildConst.MISSION_MAX_SHIP_CNT
		})
	end)
	slot0_1:bind(slot0_0.ON_OPEN_BOSS, function (slot0, slot1)
		slot0_1.missionBossPage:ExecuteAction("Show", slot1)
	end)
	slot0_1:bind(slot0_0.ON_OPEN_BOSS_FORMATION, function (slot0, slot1)
		slot0_1.missBossForamtionPage:ExecuteAction("Show", slot0_1.guildVO, slot0_1.player, {
			mission = slot1
		})
	end)
	slot0_1:bind(slot0_0.OPEN_BOSS_ASSULT, function ()
		slot0_1.showAssultShipPage:ExecuteAction("Show", slot0_1.guildVO, slot0_1.player)
	end)
	slot0_1:bind(slot0_0.SHOW_SHIP_EQUIPMENTS, function (slot0, slot1, slot2, slot3)
		slot0_1.shipEquipmentsPage:ExecuteAction("Show", slot1, slot2, slot3)
	end)

	slot0_1.eventPage = GuildEventPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.eventInfoPage = GuildEventInfoPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.formationPage = GuildEventFormationPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.missionInfoPage = GuildMissionInfoPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.missionFormationPage = GuildMissionFormationPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.missionBossPage = GuildMissionBossPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.missBossForamtionPage = GuildMissionBossFormationPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.showAssultShipPage = GuildShowAssultShipPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.shipEquipmentsPage = GuildShipEquipmentsPage.New(slot0_1._tf, slot0_1.event, slot0_1.contextData)
	slot0_1.helpBtn = slot0_1._tf:Find("frame/help")
end

slot0_0.didEnter = function(slot0)
	getProxy(GuildProxy):SetBattleBtnRecord()
	onButton(slot0, slot0.helpBtn, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.guild_event_help_tip.tip
		})
	end, SFX_PANEL)
	slot0:EnterEvent()
	slot0:TryPlayGuide()
end

slot0_0.TryPlayGuide = function(slot0)
	pg.SystemGuideMgr.GetInstance():PlayGuildAssaultFleet()
end

slot0_0.EnterEvent = function(slot0)
	local slot1
	if not slot0:isLoaded() then
		return
	end

	slot1 = slot0.activeEvent
	slot1 = slot1 and slot0.activeEvent:GetBossMission()

	if slot0.activeEvent and slot1 and slot1:IsActive() and not slot1:IsDeath() and slot0.activeEvent:IsParticipant() then
		slot0.missionBossPage:ExecuteAction("Show", slot1)
	else
		slot0.eventPage:ExecuteAction("Show", slot0.guildVO, slot0.player, slot0.events)
	end

	if slot0.missionBossPage and slot0.missionBossPage:GetLoaded() and not slot0.activeEvent then
		slot0.missionBossPage:Destroy()

		slot0.missionBossPage = nil
	end

	if slot0.activeEvent and slot0.eventInfoPage and slot0.eventInfoPage:GetLoaded() and slot0.activeEvent:IsParticipant() then
		slot0.eventInfoPage:Destroy()

		slot0.eventInfoPage = nil
	end
end

slot0_0.OnEventEnd = function(slot0)
	slot0:EnterEvent()
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	if slot0.eventInfoPage then
		slot0.eventInfoPage:Destroy()
	end

	slot0.missBossForamtionPage:Destroy()
	slot0.formationPage:Destroy()
	slot0.missionFormationPage:Destroy()
	slot0.missionInfoPage:Destroy()
	slot0.showAssultShipPage:Destroy()
	slot0.eventPage:Destroy()
	slot0.shipEquipmentsPage:Destroy()

	if slot0.missionBossPage then
		slot0.missionBossPage:Destroy()
	end

	if isActive(pg.MsgboxMgr.GetInstance()._go) then
		triggerButton(pg.MsgboxMgr.GetInstance()._closeBtn)
	end
end

return slot0_0
