local slot0_0, slot1_0
slot0_0 = class("GuildEventPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "GuildEventPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.eventList = UIItemList.New(slot0._tf:Find("eventlist/content"), slot0._tf:Find("eventlist/content/tpl"))
	slot0.reportBtn = slot0._tf:Find("report_btn")
	slot0.reportTip = slot0.reportBtn:Find("tip")
	slot0.reportTipTxt = slot0.reportBtn:Find("tip/Text"):GetComponent(typeof(Text))
	slot0.formationBtn = slot0._tf:Find("formation_btn")
	slot0.missionList = slot0._tf:Find("missionlist")
	slot0.pathContains = slot0._tf:Find("missionlist/path")
	slot0.tpl = slot0:getTpl("tpl", slot0.pathContains)
	slot0.line = slot0._tf:Find("resource/line")
	slot0.lineHead = slot0._tf:Find("resource/head")
	slot0.adapter = slot0._tf:Find("resource/adapter")
	slot0.bg = slot0._tf:Find("bg"):GetComponent(typeof(Image))
	slot0.titleTF = slot0._tf:Find("title")
	slot0.nameTxt = slot0._tf:Find("title/Text"):GetComponent(typeof(Text))
	slot0.descPanel = slot0._tf:Find("missionlist/path/desc_panel")
	slot0.descPanelTag = slot0.descPanel:Find("Image"):GetComponent(typeof(Image))

	setText(slot0._tf:Find("title/timer/label"), i18n("guild_time_remaining_tip"))

	slot0.endEventTimerTxt = slot0._tf:Find("title/timer/Text"):GetComponent(typeof(Text))
	slot0.timeView = GuildEventTimerView.New()
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.reportBtn, function ()
		slot0_1:emit(GuildEventMediator.ON_OPEN_REPORT)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.formationBtn, function ()
		slot0_1:emit(GuildEventLayer.ON_OPEN_FORMATION)
	end, SFX_PANEL)
end

slot0_0.OnReportUpdated = function(slot0)
	slot0.reports = getProxy(GuildProxy):GetReports()

	slot0:UpdateReportBtn()
end

slot0_0.Show = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Show(slot0)
	slot0:UpdateData(slot1, slot2, slot3)
	slot0:SwitchPage()
	slot0:OnReportUpdated()
	slot0._tf:SetAsFirstSibling()
end

slot0_0.UpdateData = function(slot0, slot1, slot2, slot3)
	slot0.guildVO = slot1
	slot0.player = slot2
	slot0.events = slot3
	slot0.activeEvent = _.detect(slot0.events, function (slot0)
		return slot0:IsActive()
	end)
end

slot0_0.SwitchPage = function(slot0)
	local slot1, slot2
	if slot0.contextData.editFleet then
		slot2 = slot0.formationBtn

		triggerButton(slot2)
	end

	slot1 = slot0.activeEvent
	slot2 = not slot1 or slot1 and not slot1:IsParticipant()

	if slot2 then
		slot0:InitEvents()
	else
		slot0:BuildTree(slot1)
		slot0:InitView()
		slot0:GenTree()
		slot0:InitTree()
		slot0:EnterActiveNode()
		slot0:CheckBossNode()
		slot0:RefreshLatelyNode()
		slot0:AddRefreshTime()
		slot0.timeView:Flush(slot0.endEventTimerTxt, slot1)
	end

	setActive(slot0.eventList.container, slot2)
	setActive(slot0.missionList, not slot2)
	setActive(slot0.titleTF, not slot2)
end

slot0_0.UpdateReportBtn = function(slot0)
	local slot1, slot2
	slot1 = _.select(_.values(slot0.reports), function (slot0)
		return slot0:CanSubmit()
	end)
	slot2 = slot0.guildVO:getMemberById(slot0.player.id)
	slot3 = #slot1 > 0 and not slot2:IsRecruit()

	setActive(slot0.reportTip, slot3)

	if slot3 then
		slot0.reportTipTxt.text = #slot1
	end
end

slot0_0.InitEvents = function(slot0_1)
	local slot1_1
	slot0_1.bg.sprite = GetSpriteFromAtlas("commonbg/guild_event_bg", "")
	slot0_1.displays = {}
	slot1_1 = {}

	for slot5, slot6 in ipairs(slot0_1.events) do
		table.insert(slot0_1.displays, slot6)
	end

	table.insert(slot0_1.displays, false)
	slot0_1.eventList:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot0_1.events[slot1 + 1]

			slot0_1:UpdateEvent(slot2, slot3)

			if slot3 then
				slot1_1[slot3.id] = slot2
			end
		end
	end)
	slot0_1.eventList:align(#slot0_1.displays)

	if slot0_1.activeEvent and not slot0_1.contextData.editFleet then
		triggerButton(slot1_1[slot0_1.activeEvent.id])
	end
end

slot1_0 = {
	"easy",
	"normal",
	"hard"
}

slot0_0.UpdateEvent = function(slot0_1, slot1, slot2_1)
	local slot5, slot6, slot7, slot8, slot9, slot3_1
	slot3_1 = slot0_1.activeEvent
	slot1:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("guildevent/" .. (slot2_1 and slot2_1.id or 0), "")
	slot5 = slot1:Find("tag")

	if slot2_1 then
		slot8 = slot5:GetComponent(typeof(Image))
		slot8.sprite = GetSpriteFromAtlas("ui/GuildEventUI_atlas", "tag_" .. slot1_0[slot2_1:getConfig("difficulty")])

		slot8:SetNativeSize()
	end

	setActive(slot5, slot2_1)

	slot6 = slot3_1 and slot2_1 and slot3_1.id == slot2_1.id

	setActive(slot1:Find("state"), slot6)

	slot9 = slot1

	setActive(slot1.Find(slot9, "consume"), slot2_1 and not slot6)
	setActive(slot1:Find("timer"), slot6)

	if slot6 then
		slot0_1.timeView:Flush(slot1:Find("timer/Text"):GetComponent(typeof(Text)), slot3_1)
	end

	setText(slot1:Find("timer/label"), slot6 and i18n("guild_time_remaining_tip") or "")

	if not slot2_1 then
		removeOnButton(slot1)

		return
	end

	setText(slot1:Find("consume/label"), i18n("guild_word_consume_for_battle"))
	setText(slot1:Find("consume/Text"), slot2_1:GetConsume())

	slot7 = slot2_1:IsUnlock(slot0_1.guildVO.level)

	if not slot7 then
		slot1:Find("mask"):GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("guildevent/" .. "0_0", "")
	end

	setActive(slot1:Find("mask"), not slot7)
	onButton(slot0_1, slot1, function ()
		if not slot2_1 then
			return
		end

		if not slot2_1:IsUnlock(slot0_1.guildVO.level) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_level_no_enough"))

			return
		end

		if slot3_1 and slot3_1.id ~= slot2_1.id then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_open_event_info_when_exist_active", slot3_1:getConfig("name")))

			return
		end

		slot0_1:emit(GuildEventLayer.OPEN_EVENT_INFO, slot2_1)
	end, SFX_PANEL)
end

slot0_0.OnRefreshNode = function(slot0, slot1, slot2)
	if not slot0.nodes then
		return
	end

	slot0:BuildTree(slot1)

	for slot6, slot7 in ipairs(slot0.nodes) do
		if slot7.data.id == slot2.id or slot7.data:IsBoss() and slot2:IsBoss() then
			slot7:UpdateData(slot2)
		end
	end

	if not slot2:IsBoss() then
		slot0:CheckBossNode()
	end
end

slot0_0.EnterActiveNode = function(slot0)
	if slot0.contextData.mission then
		slot0:emit(GuildEventLayer.ON_OPEN_MISSION, slot0.contextData.mission)
	end
end

slot0_0.CheckBossNode = function(slot0)
	local slot1
	slot1 = slot0.nodes[#slot0.nodes]

	if slot1:ParentIsFinishByServer() and not slot1:IsActive() then
		slot0:emit(GuildEventMediator.ON_GET_BOSS_INFO)
	elseif slot1:ParentIFinish() and not slot1:IsActive() then
		slot0:emit(GuildEventMediator.REFRESH_MISSION, slot1:GetParentId())
	end
end

slot0_0.InitView = function(slot0)
	slot0.bg.sprite = GetSpriteFromAtlas("GuildMission/" .. slot0.gevent:GetTheme(), "")
	slot0.nameTxt.text = slot0.gevent:GetName()
end

slot0_0.BuildTree = function(slot0, slot1)
	local slot2, slot3
	slot0.gevent = slot1
	slot0.missions = {}
	slot2 = slot0.gevent:GetMissions()
	slot3 = slot0.gevent:GetBossMission()
	slot0.bossPosition = slot3:GetPosition()
	slot0.lastPosition = -1

	for slot7, slot8 in pairs(slot2) do
		slot0.missions[slot7] = slot8

		if _.any(slot8, function (slot0)
			return slot0:IsMain() and slot0:IsFinish()
		end) then
			slot0.lastPosition = slot7
		end
	end

	slot0.lastPosition = slot0.lastPosition + 1
	slot0.missions[slot0.bossPosition] = {
		slot3
	}
end

slot0_0.RefreshLatelyNode = function(slot0_1)
	local slot3, slot4, slot1_1
	if slot0_1.lastPosition <= 0 or slot0_1.lastPosition == slot0_1.bossPosition then
		return
	end

	slot1_1 = slot0_1.lastPosition
	slot3 = {}
	slot4 = slot0_1.gevent:GetMissions()[slot1_1] or {}

	for slot8, slot9_1 in ipairs(slot4) do
		if not slot9_1:IsBoss() then
			table.insert(slot3, function (slot0)
				slot0_1:emit(GuildEventMediator.REFRESH_MISSION, slot9_1.id, slot0)
			end)
		end
	end

	seriesAsync(slot3, function ()
		if slot1_1 ~= slot0_1.lastPosition then
			slot0_1:RefreshLatelyNode()
		end
	end)
end

slot0_0.AddRefreshTime = function(slot0_1)
	if slot0_1.timer then
		slot0_1.timer:Stop()

		slot0_1.timer = nil
	end

	slot0_1.timer = Timer.New(function ()
		slot0_1:RefreshLatelyNode()
		slot0_1:AddRefreshTime()
	end, GuildConst.FORCE_REFRESH_MISSION_TREE_TIME, 1)

	slot0_1.timer:Start()
end

slot0_0.GenTree = function(slot0)
	slot0.nodes = {}

	for slot4, slot5 in pairs(slot0.missions) do
		table.sort(slot5, function (slot0, slot1)
			return slot1:GetSubType() < slot0:GetSubType()
		end)

		for slot9, slot10 in ipairs(slot5) do
			table.insert(slot0.nodes, slot0:CreateNode(cloneTplTo(slot0.tpl, slot0.pathContains, slot4 .. "-" .. slot9), slot4, slot10))
		end
	end
end

slot0_0.CreateNode = function(slot0_1, slot1, slot2, slot3)
	local slot4_1
	slot4_1 = GuildViewMissionNode.New({
		go = slot1.gameObject,
		slot = slot2,
		data = slot3,
		parent = slot0_1.last
	})

	if slot0_1.last then
		slot0_1.last:AddChild(slot4_1)
	end

	if slot4_1:IsMain() then
		slot0_1.last = slot4_1
	end

	onButton(slot0_1, slot1, function ()
		if slot0_1.prevSelected == slot4_1 then
			return
		end

		if not slot4_1:IsUnLock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_is_lock"))

			return
		end

		if slot4_1:IsFinish() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_is_finish"))

			return
		end

		if slot0_1.prevSelected then
			slot0_1:HideDesc(slot0_1.prevSelected)
		end

		slot0_1:ShowDesc(slot4_1)

		slot0_1.prevSelected = slot4_1
	end, SFX_PANEL)

	return slot4_1
end

slot0_0.InitTree = function(slot0)
	local slot1, slot2, slot9, slot10
	slot1 = {
		0,
		0
	}
	slot2 = nil

	for slot6, slot7 in ipairs(slot0.nodes) do
		slot7:Init()

		slot8 = slot7._tf.anchoredPosition
		slot9 = math.abs(slot8.x)
		slot10 = math.abs(slot8.y)

		if slot1[1] < slot9 then
			slot1[1] = slot9 + slot7._tf.sizeDelta.x
		end

		if slot1[2] < slot10 then
			slot1[2] = slot10 + slot7._tf.sizeDelta.y / 2
		end

		if slot7:IsMain() and slot7:IsUnLock() then
			slot2 = slot7
		end
	end

	for slot6, slot7 in ipairs(slot0.nodes) do
		slot0:CreateLinkLine(slot7)
		slot7:UpdateLineStyle()
	end

	slot0:SetScrollRect(slot1)

	if slot2 then
		setAnchoredPosition(slot0.pathContains, {
			x = math.max(-slot2._tf.localPosition.x, -slot0.pathContains.rect.width * 0.5)
		})
	end
end

slot0_0.CreateLinkLine = function(slot0, slot1)
	local slot2, slot9
	slot2 = function(slot0, slot1)
		slot2 = Instantiate(slot0)
		slot2.name = slot1

		return slot2
	end

	if slot1:HasChild() then
		slot1:AddLine(slot2(slot0.adapter, "adapter"), GuildViewMissionNode.LINE_RIGHT, slot1)
	end

	if slot1:HasParent() then
		slot1:AddLine(slot2(slot0.adapter, "adapter"), GuildViewMissionNode.LINE_LEFT, slot1)
	end

	for slot7, slot8 in ipairs(slot1:GetChilds()) do
		slot9 = slot8:GetOffset()

		if slot9 > 0 then
			slot1:AddLine(slot2(slot0.line, "line"), GuildViewMissionNode.TOP_LINK, slot8)
			slot1:AddLine(slot2(slot0.line, "line"), GuildViewMissionNode.TOP_HRZ_LINK, slot8)
		elseif slot9 < 0 then
			slot1:AddLine(slot2(slot0.line, "line"), GuildViewMissionNode.BOTTOM_LINK, slot8)
			slot1:AddLine(slot2(slot0.line, "line"), GuildViewMissionNode.BOTTOM_HRZ_LINK, slot8)
		elseif slot9 == 0 then
			slot1:AddLine(slot2(slot0.line, "line"), GuildViewMissionNode.CENTER_LINK, slot8)
		end
	end
end

slot0_0.SetScrollRect = function(slot0, slot1)
	slot0.pathContains.sizeDelta = Vector2(slot1[1] + 100, slot1[2] * 2 + 100)
end

slot0_0.ShowDesc = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot5, slot6_1
	slot1_1:Selected(true)
	setActive(slot0_1.descPanel, true)

	slot2 = slot1_1._tf.localPosition
	slot3 = slot2.y + 50 + slot1_1._tf.rect.height
	slot4 = slot0_1.pathContains.rect.height / 2

	if slot3 > slot4 then
		slot0_1.chcheSizeDelta = slot0_1.pathContains.sizeDelta
		slot0_1.pathContains.sizeDelta = Vector2(slot0_1.chcheSizeDelta.x, slot0_1.chcheSizeDelta.y + slot4 + (slot3 - slot4) * 2)

		scrollTo(slot0_1.missionList, false, 1)
	end

	slot0_1.descPanel.localPosition = Vector3(slot2.x, slot2.y + 50, 0)

	if not slot1_1.data:IsBoss() then
		slot0_1.descPanel:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("GuildMission/" .. slot1_1.data:GetIcon(), "")
	else
		slot0_1.descPanel:GetComponent(typeof(Image)).sprite = GetSpriteFromAtlas("GuildMission/boss_" .. slot1_1.data:GetIcon(), "")
	end

	slot5 = slot1_1.data
	slot0_1.descPanelTag.sprite = GetSpriteFromAtlas("ui/GuildMissionUI_atlas", "tag" .. slot5:GetTag())

	slot6_1 = function(slot0)
		if not slot0:IsUnLock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_is_lock"))

			return false
		end

		if slot0:IsFinish() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_event_is_finish"))

			return false
		end

		return true
	end

	onButton(slot0_1, slot0_1.descPanel, function ()
		local slot0
		if slot1_1.data:IsBoss() then
			if not slot6_1(slot1_1) then
				return
			end

			slot0_1:emit(GuildEventLayer.ON_OPEN_BOSS, slot1_1.data)
		else
			slot0 = slot0_1

			slot0:emit(GuildEventMediator.REFRESH_MISSION, slot1_1.data.id, function ()
				if not slot6_1(slot1_1) then
					return
				end

				slot0_1.contextData.mission = slot1_1.data

				slot0_1:emit(GuildEventLayer.ON_OPEN_MISSION, slot1_1.data)
			end)
		end
	end, SFX_PANEL)
end

slot0_0.HideDesc = function(slot0, slot1)
	slot1:Selected(false)

	if slot0.chcheSizeDelta then
		slot0.pathContains.sizeDelta = slot0.chcheSizeDelta
	end

	setActive(slot0.descPanel, false)
end

slot0_0.OnDestroy = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0.timeView:Dispose()
end

return slot0_0
