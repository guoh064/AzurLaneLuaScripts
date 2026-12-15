local slot0_0, slot1_0, slot2_0
slot0_0 = class("GuildRankPage", import("...base.GuildBasePage"))

slot0_0.getTargetUI = function(slot0)
	return "GuildRankBluePage", "GuildRankRedPage"
end

slot1_0 = {
	"commit",
	"task",
	"battle"
}
slot2_0 = {
	i18n("guild_member_rank_title_donate"),
	i18n("guild_member_rank_title_finish_cnt"),
	i18n("guild_member_rank_title_join_cnt")
}

slot0_0.PageId2RankLabel = function(slot0)
	return slot2_0[slot0]
end

slot0_0.GetRank = function(slot0, slot1)
	return slot0.ranks[slot1]
end

slot0_0.OnUpdateRankList = function(slot0, slot1, slot2)
	if slot2 and table.getCount(slot2) > 0 then
		slot0.ranks[slot1] = slot2

		if slot0.pageId == slot1 then
			slot0:SwitchPage(slot1)
		end
	end
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.tabContainer = slot0_1._tf:Find("frame/bg/tab")
	slot0_1.ranTypeTF = slot0_1._tf:Find("frame/bg/week")
	slot0_1.closeBtn = slot0_1._tf:Find("frame/close")
	slot0_1.rankLabel = slot0_1._tf:Find("frame/bg/title/Text"):GetComponent(typeof(Text))
	slot0_1.scrollrect = slot0_1._tf:Find("frame/bg/scrollrect"):GetComponent("LScrollRect")

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	setActive(slot0_1.ranTypeTF:Find("month"), true)
	setActive(slot0_1.ranTypeTF:Find("total"), true)
end

slot0_0.OnInit = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1_1 = function()
		if slot0_1.pageId then
			slot0_1:SwitchPage(slot0_1.pageId)
		end

		slot0_1.ranTypeTF:Find("month"):GetComponent(typeof(Image)).enabled = slot0_1.ranType == 0
		slot0_1.ranTypeTF:Find("total"):GetComponent(typeof(Image)).enabled = slot0_1.ranType == 2
		slot0_1.ranTypeTF:GetComponent(typeof(Image)).enabled = slot0_1.ranType == 1
	end

	slot0_1.ranType = 0

	onButton(slot0_1, slot0_1.ranTypeTF, function ()
		slot0_1.ranType = (slot0_1.ranType + 1) % 3

		slot1_1()
	end, SFX_PANEL)
	slot0_1:InitTags()
	slot1_1()
end

slot0_0.InitTags = function(slot0_1)
	local slot6
	for slot4_1, slot5 in ipairs(slot1_0) do
		slot6 = slot0_1.tabContainer

		onToggle(slot0_1, slot6:Find(slot5), function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end
		end, SFX_PANEL)
	end
end

slot0_0.Flush = function(slot0, slot1)
	slot0.ranks = slot1

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:Show()
	slot0._tf:SetAsLastSibling()
	triggerToggle(slot0.tabContainer:Find("commit"), true)
end

slot0_0.SwitchPage = function(slot0, slot1)
	local slot2
	slot0.pageId = slot1

	slot0.scrollrect:SetTotalCount(0)

	slot2 = slot0:GetRank(slot1)

	if not slot2 or getProxy(GuildProxy):ShouldRefreshRank(slot1) then
		slot0:emit(GuildMemberMediator.GET_RANK, slot1)
	else
		assert(slot2)
		slot0:InitRank(slot2)
	end

	slot0.rankLabel.text = slot0_0.PageId2RankLabel(slot1)
end

slot0_0.InitRank = function(slot0_1, slot1)
	slot0_1.displays = {}

	for slot5, slot6 in pairs(slot1) do
		table.insert(slot0_1.displays, slot6)
	end

	table.sort(slot0_1.displays, function (slot0, slot1)
		return slot1:GetScore(slot0_1.ranType) < slot0:GetScore(slot0_1.ranType)
	end)
	slot0_1.scrollrect:SetTotalCount(#slot0_1.displays)
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	slot3 = slot0.displays[slot1 + 1]

	setText(tf(slot2):Find("number"), slot1 + 1)
	setText(tf(slot2):Find("name"), slot3:GetName())
	setText(tf(slot2):Find("score"), slot3:GetScore(slot0.ranType))
end

slot0_0.Hide = function(slot0)
	if slot0:isShowing() then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	end

	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
