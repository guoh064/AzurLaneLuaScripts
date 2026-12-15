local slot0_0, slot1_0, slot2_0
slot0_0 = class("IslandVisitorPage", import("...base.IslandBasePage"))
slot1_0 = 1
slot2_0 = 2

slot0_0.getUIName = function(slot0)
	return "IslandVisitorUI"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot0_1.kickAllBtn = slot0_1._tf:Find("frame/public")
	slot0_1.closeAccessBtn = slot0_1._tf:Find("frame/onkey")
	slot0_1.closeBtn = slot0_1._tf:Find("frame/close")
	slot1 = slot0_1._tf:Find("frame/cnt/Text")
	slot0_1.peopleCntTxt = slot1:GetComponent(typeof(Text))
	slot0_1.toggles = {
		slot0_1._tf:Find("frame/toggles/1"),
		slot0_1._tf:Find("frame/toggles/2")
	}
	slot0_1.texts = {
		slot0_1._tf:Find("frame/toggles/1/Text"):GetComponent(typeof(Text)),
		slot0_1._tf:Find("frame/toggles/2/Text"):GetComponent(typeof(Text))
	}
	slot0_1.names = {
		i18n("island_curr_visitor"),
		i18n("island_visitor_log")
	}
	slot0_1._scrollrect = slot0_1._tf:Find("frame/scrollrect"):GetComponent("LScrollRect")
	slot1 = slot0_1._tf:Find("frame/scrollrect4Log")
	slot0_1._scrollrectLog = slot1:GetComponent("LScrollRect")
	slot0_1.scrollrects = {
		slot0_1._scrollrect,
		slot0_1._scrollrectLog
	}
	slot0_1.cards = {}
	slot0_1.logCards = {}
	slot0_1.cardList = {
		slot0_1.cards,
		slot0_1.logCards
	}

	slot0_1._scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1._scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end

	slot0_1._scrollrectLog.onInitItem = function(slot0)
		slot0_1:OnInitItem4Log(slot0)
	end

	slot0_1._scrollrectLog.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem4Log(slot0, slot1)
	end

	setText(slot0_1._tf:Find("frame/public/Text"), i18n("island_kick_all"))
	setText(slot0_1._tf:Find("frame/onkey/Text"), i18n("island_close_visit"))
	setText(slot0_1._tf:Find("frame/cnt/label"), i18n("island_curr_people_cnt"))
end

slot0_0.OnInit = function(slot0_1)
	local slot5, slot4_1
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.kickAllBtn, function ()
		local slot0
		slot0 = _.map(slot0_1.displays, function (slot0)
			return slot0.id
		end)

		if #slot0 <= 0 then
			return
		end

		slot0_1:emit(IslandMediator.KICK_ALL_VISITOR, slot0)
	end, SFX_PANEL)

	slot4_1 = function()
		if not slot0_1:GetIsland():GetAccessAgency():HasOpenFlag(IslandConst.OPEN_ALL) then
			pg.TipsMgr.GetInstance():ShowTips(i18n("island_close_access_state"))

			return
		end

		slot0_1:emit(IslandMediator.SET_ACCESS_FLAG, {}, {
			IslandConst.OPEN_ALL
		})
	end

	slot5 = SFX_PANEL

	onButton(slot0_1, slot0_1.closeAccessBtn, slot4_1, slot5)

	for slot4_1, slot5 in pairs(slot0_1.toggles) do
		local slot6_1, slot7_1
		slot6_1 = slot0_1.texts[slot4_1]
		slot7_1 = slot0_1.names[slot4_1]

		onToggle(slot0_1, slot5, function (slot0)
			if slot0 then
				slot0_1:SwitchPage(slot4_1)
			end

			slot6_1.text = slot0 and setColorStr(slot7_1, "#FEFEFE") or setColorStr(slot7_1, "#6B6E75")
		end, SFX_PANEL)

		slot6_1.text = setColorStr(slot7_1, "#6B6E75")
	end
end

slot0_0.AddListeners = function(slot0)
	slot0:AddListener(IslandVisitorAgency.PLAYER_ADD, slot0.OnFlush)
	slot0:AddListener(IslandVisitorAgency.PLAYER_EXIT, slot0.OnFlush)
end

slot0_0.RemoveListeners = function(slot0)
	slot0:RemoveListener(IslandVisitorAgency.PLAYER_ADD, slot0.OnFlush)
	slot0:RemoveListener(IslandVisitorAgency.PLAYER_EXIT, slot0.OnFlush)
end

slot0_0.OnFlush = function(slot0)
	slot0:FlushList()
end

slot0_0.GetDisplayData = function(slot0, slot1)
	local slot2, slot4, slot5, slot10
	slot2 = {}

	if slot1 == slot1_0 then
		for slot7, slot8 in pairs(slot0:GetIsland():GetVisitorAgency():GetPlayerList()) do
			if not slot8:IsSelf() then
				table.insert(slot2, slot8)
			end
		end
	elseif slot1 == slot2_0 then
		slot4 = {}

		for slot8, slot9 in ipairs(getProxy(IslandProxy):GetIsland():GetAccessAgency():GetVisitorLogList()) do
			if not slot9:IsSelf() then
				table.insert(slot4, slot9)
			end
		end

		table.sort(slot4, function (slot0, slot1)
			return slot1.time < slot0.time
		end)

		if #slot4 <= 1 then
			return {}
		end

		table.insert(slot2, slot4[1])

		slot5 = slot4[1].time

		for slot9 = 2, #slot4 do
			slot10 = slot4[slot9].time

			if not pg.TimeMgr.GetInstance():IsSameDay(slot5, slot10) then
				table.insert(slot2, IslandVisitorLog.New({
					id = -1,
					time = slot10
				}))
			end

			table.insert(slot2, slot4[slot9])

			slot5 = slot10
		end
	end

	return slot2
end

slot0_0.SwitchPage = function(slot0, slot1)
	slot0.pageIndex = slot1

	slot0:FlushList()
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = IslandVisitorCard.New(slot1)

	onButton(slot0_1, slot2_1.btn, function ()
		slot0_1:emit(IslandMediator.ON_KICK_PLAYER, IslandConst.ACCESS_OP_KICK, slot2_1.player.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.cardBtn, function ()
		slot0_1:emit(IslandMediator.OPEN_PAGE, "IslandOtherCardPage", {
			slot2_1.player.id
		})
	end, SFX_PANEL)

	slot0_1.cardList[slot0_1.pageIndex][slot1] = slot2_1
end

slot0_0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cardList[slot0.pageIndex][slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cardList[slot0.pageIndex][slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0_0.OnInitItem4Log = function(slot0, slot1)
	slot0.cardList[slot0.pageIndex][slot1] = IslandVisitorLogCard.New(slot1)
end

slot0_0.OnUpdateItem4Log = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.cardList[slot0.pageIndex][slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cardList[slot0.pageIndex][slot2]
	end

	slot3:Update(slot0.displays[slot1 + 1])
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	triggerToggle(slot0.toggles[slot1_0], true)
end

slot0_0.FlushList = function(slot0)
	slot0.displays = slot0:GetDisplayData(slot0.pageIndex)

	slot0.scrollrects[slot0.pageIndex]:SetTotalCount(#slot0.displays)
	slot0:FlushPeopleCnt()
end

slot0_0.FlushPeopleCnt = function(slot0)
	slot0.peopleCntTxt.text = #slot0.displays .. "/10"
end

slot0_0.OnDestroy = function(slot0)
	ClearLScrollrect(slot0._scrollrect)
	ClearLScrollrect(slot0._scrollrectLog)

	for slot4, slot5 in pairs(slot0.cardList) do
		for slot9, slot10 in pairs(slot5) do
			slot10:Dispose()
		end
	end

	slot0.cardList = nil
end

return slot0_0
