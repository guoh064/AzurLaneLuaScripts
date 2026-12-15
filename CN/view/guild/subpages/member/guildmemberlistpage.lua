slot0 = class("GuildMemberListPage", import("...base.GuildBasePage"))

slot0.getTargetUI = function(slot0)
	return "GuildMemberListBlueUI", "GuildMemberListRedUI"
end

slot0.OnLoaded = function(slot0)
	slot0.rectView = slot0._tf:Find("scroll")
	slot0.rectRect = slot0.rectView:GetComponent("LScrollRect")
	slot0.rankBtn = slot0._tf:Find("rank")
	slot0.blurBg = slot0._tf:Find("blur_bg")
end

slot0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.rankBtn, function ()
		slot0_1.contextData.rankPage:ExecuteAction("Flush", slot0_1.ranks)
	end, SFX_PANEL)

	slot1 = pg.UIMgr.GetInstance()

	slot1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot0_1.blurBg
		},
		overlayType = LayerWeightConst.OVERLAY_UI_ADAPT
	})

	slot0_1.items = {}

	slot0_1.rectRect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.rectRect.onUpdateItem = function(slot0, slot1)
		slot0_1:OnUpdateItem(slot0, slot1)
	end
end

slot0.SetUp = function(slot0, slot1, slot2, slot3)
	slot0:Show()
	slot0:Flush(slot1, slot2, slot3)
end

slot0.Flush = function(slot0, slot1, slot2, slot3)
	slot0.ranks = slot3
	slot0.memberVOs = slot2
	slot0.guildVO = slot1

	slot0:SetTotalCount()
end

slot0.SetTotalCount = function(slot0)
	table.sort(slot0.memberVOs, function (slot0, slot1)
		if slot0.duty ~= slot1.duty then
			return slot0.duty < slot1.duty
		else
			return slot1.liveness < slot0.liveness
		end
	end)
	slot0.rectRect:SetTotalCount(#slot0.memberVOs, 0)
end

slot0.OnInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = GuildMemberCard.New(slot1)

	onButton(slot0_1, slot2_1.tf, function ()
		if slot0_1.selected == slot2_1 then
			return
		end

		if slot0_1.selected then
			slot0_1.selected:SetSelected(false)
		end

		slot0_1.selected = slot2_1

		slot0_1.selected:SetSelected(true)

		slot0_1.selectedId = slot2_1.memberVO.id

		if slot0_1.OnClickMember then
			slot0_1.OnClickMember(slot2_1.memberVO)
		end
	end, SFX_PANEL)

	slot0_1.items[slot1] = slot2_1
end

slot0.OnUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.items[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.items[slot2]
	end

	slot4 = slot0.memberVOs[slot1 + 1]

	slot3:Update(slot4, slot0.guildVO)
	slot3:SetSelected(slot0.selectedId and slot0.selectedId == slot4.id)

	if not slot0.selected and slot1 == 0 then
		triggerButton(slot3.tf)
	end
end

slot0.TriggerFirstCard = function(slot0)
	for slot4, slot5 in pairs(slot0.items) do
		if slot5.memberVO.id == slot0.memberVOs[1].id then
			triggerButton(slot5.tf)

			break
		end
	end
end

slot0.OnDestroy = function(slot0)
	slot4 = slot0._parentTf

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot4)

	for slot4, slot5 in pairs(slot0.items) do
		slot5:Dispose()
	end
end

return slot0
