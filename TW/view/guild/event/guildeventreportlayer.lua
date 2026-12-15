local slot0_0
slot0_0 = class("GuildEventReportLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "GuildEventReportUI"
end

slot0_0.SetReports = function(slot0, slot1)
	slot0.reports = slot1
end

slot0_0.OnGetReportRankList = function(slot0, slot1)
	slot0.rankPage:ExecuteAction("Show", slot1)
end

slot0_0.init = function(slot0)
	slot0.scrollrect = slot0._tf:Find("frame/scrollrect"):GetComponent("LScrollRect")
	slot0.getAll = slot0._tf:Find("frame/get_all")
	slot0.gotAll = slot0._tf:Find("frame/get_all/gray")
	slot0.descTxt = slot0._tf:Find("frame/desc"):GetComponent(typeof(Text))
	slot0.cntTxt = slot0._tf:Find("frame/cnt"):GetComponent(typeof(Text))
	slot0.closeBtn = slot0._tf:Find("frame/close")

	setText(slot0.getAll:Find("Text"), i18n("guild_report_get_all"))

	slot0._parentTf = slot0._tf.parent

	setText(slot0._tf:Find("frame/desc"), i18n("guild_report_tooltip"))

	slot0.rankPage = GuildBossRankPage.New(slot0._tf, slot0.event)
end

slot0_0.didEnter = function(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.getAll, function ()
		local slot0
		slot0 = {}

		for slot4, slot5 in pairs(slot0_1.reports) do
			if slot5:CanSubmit() then
				table.insert(slot0, slot5.id)
			end
		end

		if #slot0 == 0 then
			return
		end

		slot0_1:emit(GuildEventReportMediator.ON_SUBMIT_REPORTS, slot0)
	end, SFX_PANEL)

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1:SetTotalCount()
	slot0_1:UpdateGetAllBtn()
end

slot0_0.preload = function(slot0_1, slot1_1)
	pg.m02:sendNotification(GAME.GET_GUILD_REPORT, {
		callback = function (slot0)
			slot0_1:SetReports(slot0)
			slot1_1()
		end
	})
end

slot0_0.getResource = function(slot0)
	local slot1
	slot1 = slot0_0.super.getResource(slot0)

	for slot6, slot7 in ipairs({
		"ui/GuildEventReportUI_atlas",
		"ui/GuildBossRankPage"
	}) do
		if noEmptyStr(slot7) and not table.contains(slot1, slot7) then
			table.insert(slot1, slot7)
		end
	end

	return slot1
end

slot0_0.UpdateReports = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		for slot10, slot11 in pairs(slot0.cards) do
			if slot11.report.id == slot6 then
				slot11:Update(slot0.reports[slot6])
			end
		end
	end

	slot0:UpdateGetAllBtn()
end

slot0_0.UpdateGetAllBtn = function(slot0)
	setActive(slot0.gotAll, #slot0.displays == 0 or _.all(slot0.displays, function (slot0)
		return not slot0:CanSubmit()
	end))
end

slot0_0.SetTotalCount = function(slot0)
	local slot1_1
	slot0.displays = {}

	for slot4, slot5 in pairs(slot0.reports) do
		table.insert(slot0.displays, slot5)
	end

	slot1_1 = function(slot0)
		if slot0.state == 0 then
			return 1
		elseif slot0.state == 1 then
			return 2
		elseif slot0.state == 2 then
			return 0
		end
	end

	table.sort(slot0.displays, function (slot0, slot1)
		return slot1_1(slot1) < slot1_1(slot0)
	end)
	slot0.scrollrect:SetTotalCount(#slot0.displays)

	slot0.cntTxt.text = #slot0.displays .. "/" .. GuildConst.MAX_REPORT_CNT()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = GuildReportCard.New(slot1, slot0_1)

	if not slot0_1.cards then
		slot0_1.cards = {}
	end

	onButton(slot0_1, slot2_1.getBtn, function ()
		if slot2_1.report:IsLock() then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_can_not_get_tip"))

			return
		end

		slot0_1:emit(GuildEventReportMediator.ON_SUBMIT_REPORTS, {
			slot2_1.report.id
		})
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0_0.ShowReportRank = function(slot0, slot1)
	slot0:emit(GuildEventReportMediator.GET_REPORT_RANK, slot1)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)

	if slot0.cards then
		for slot4, slot5 in pairs(slot0.cards) do
			slot5:Dispose()
		end

		slot0.cards = nil
	end

	if slot0.rankPage then
		slot0.rankPage:Destroy()

		slot0.rankPage = nil
	end
end

return slot0_0
