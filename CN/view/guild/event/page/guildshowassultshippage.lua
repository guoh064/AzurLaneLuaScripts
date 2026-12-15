local slot0_0
slot0_0 = class("GuildShowAssultShipPage", import(".GuildEventBasePage"))

slot0_0.getUIName = function(slot0)
	return "GuildShowAssultShipPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.scrollrect = slot0._tf:Find("frame/scrollrect"):GetComponent("LScrollRect")
	slot0.closeBtn = slot0._tf:Find("frame/close")
	slot0.progress = slot0._tf:Find("frame/progress"):GetComponent(typeof(Text))
end

slot0_0.OnAssultShipBeRecommanded = function(slot0, slot1)
	slot0:InitList()
end

slot0_0.OnRefreshAll = function(slot0)
	local slot1, slot7
	slot0:InitData()

	slot1 = {}

	for slot5, slot6 in ipairs(slot0.displays) do
		slot1[slot6.ship.id] = slot6
	end

	for slot5, slot6 in pairs(slot0.cards) do
		slot7 = slot1[slot6.ship.id]

		if slot7 then
			slot6:Flush(slot7.member, slot7.ship)
		end
	end
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.cards = {}

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0_0.GetRecommandShipCnt = function(slot0)
	local slot1
	slot1 = 0

	for slot5, slot6 in ipairs(slot0.displays) do
		if slot6.ship.guildRecommand then
			slot1 = slot1 + 1
		end
	end

	return slot1
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1, slot3_1, slot4_1
	slot2_1 = GuildBossAssultCard.New(slot1)

	onButton(slot0_1, slot2_1.recommendBtn, function ()
		local slot2, slot0_2, slot1_2
		slot0_2 = slot2_1.ship

		if slot0_2.guildRecommand then
			slot1_2 = GuildConst.CANCEL_RECOMMAND_SHIP

			if not slot1_2 then
				slot1_2 = GuildConst.RECOMMAND_SHIP
			end
		end

		slot2 = slot0_1

		slot2:emit(GuildEventMediator.REFRESH_RECOMMAND_SHIPS, function ()
			if slot1_2 == GuildConst.RECOMMAND_SHIP and slot0_1:GetRecommandShipCnt() >= 9 then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_recommend_limit"))

				return
			end

			if slot1_2 ~= (slot0_2.guildRecommand and GuildConst.RECOMMAND_SHIP or GuildConst.CANCEL_RECOMMAND_SHIP) then
				slot0_1:emit(GuildEventMediator.ON_RECOMM_ASSULT_SHIP, slot0_2.id, slot1_2)
			elseif slot1_2 == GuildConst.RECOMMAND_SHIP then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_assult_ship_recommend_conflict"))
			elseif slot1_2 == GuildConst.CANCEL_RECOMMAND_SHIP then
				pg.TipsMgr.GetInstance():ShowTips(i18n("guild_cancel_assult_ship_recommend_conflict"))
			end
		end)
	end, SFX_PANEL)

	slot3_1 = function()
		if IsNil(slot0_1._tf) then
			return
		end

		pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	end

	slot4_1 = function()
		if IsNil(slot0_1._tf) then
			return
		end

		pg.UIMgr.GetInstance():UnOverlayPanel(slot0_1._tf, slot0_1._parentTf)
	end

	onButton(slot0_1, slot2_1.viewEquipmentBtn, function ()
		slot0_1:emit(GuildEventLayer.SHOW_SHIP_EQUIPMENTS, slot2_1.ship, slot2_1.member, slot3_1, slot4_1)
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

	slot4 = slot0.displays[slot1 + 1]

	slot3:Flush(slot4.member, slot4.ship)

	slot5 = slot0.totalPageCnt
	slot0.progress.text = math.ceil((slot0.scrollrect.value + 0.001) * slot5) .. "/" .. slot5
end

slot0_0.OnShow = function(slot0_1)
	slot0_1:emit(GuildEventMediator.ON_GET_ALL_ASSULT_FLEET, function ()
		slot0_1:InitList()
	end)
end

slot0_0.InitData = function(slot0)
	slot2 = slot0.player
	slot0.displays = {}

	for slot7, slot8 in pairs(slot0.guild:GetMembers()) do
		for slot14, slot15 in pairs(slot8:GetAssaultFleet():GetShipList()) do
			table.insert(slot0.displays, {
				ship = slot15,
				member = slot8
			})
		end
	end

	table.sort(slot0.displays, function (slot0, slot1)
		return (slot0.ship.guildRecommand and 1 or 0) > (slot1.ship.guildRecommand and 1 or 0)
	end)
end

slot0_0.InitList = function(slot0)
	slot0:InitData()

	slot0.totalPageCnt = math.ceil(#slot0.displays / 9)

	slot0.scrollrect:SetTotalCount(#slot0.displays)
end

slot0_0.OnDestroy = function(slot0)
	slot0_0.super.OnDestroy(slot0)

	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end
end

return slot0_0
