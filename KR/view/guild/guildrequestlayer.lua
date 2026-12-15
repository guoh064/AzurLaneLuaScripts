local slot0_0
slot0_0 = class("GuildRequestLayer", import("..base.BaseUI"))

slot0_0.getUIName = function(slot0)
	return "GuildRequestUI"
end

slot0_0.setRequest = function(slot0, slot1)
	slot0.requestVOs = slot1
end

slot0_0.init = function(slot0)
	slot0.viewRect = slot0._tf:Find("request_panel/view")
	slot0.listEmptyTF = slot0._tf:Find("main/frame/empty")
	slot0.listEmptyTF = slot0._tf:Find("empty")

	setActive(slot0.listEmptyTF, false)

	slot0.listEmptyTxt = slot0.listEmptyTF:Find("Text")

	setText(slot0.listEmptyTxt, i18n("list_empty_tip_guildrequestui"))

	slot0.scrollRect = slot0.viewRect:GetComponent("LScrollRect")
end

slot0_0.didEnter = function(slot0)
	pg.GuildPaintingMgr.GetInstance():Hide()
end

slot0_0.initRequests = function(slot0_1)
	slot0_1.requestCards = {}

	slot0_1.scrollRect.onInitItem = function(slot0)
		slot0_1:onInitItem(slot0)
	end

	slot0_1.scrollRect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end

	slot0_1:SetTotalCount()
end

slot0_0.onInitItem = function(slot0_1, slot1)
	local slot2_1
	slot2_1 = GuildRequestCard.New(slot1)

	onButton(slot0_1, slot2_1.accpetBtn, function ()
		slot0_1:emit(GuildRequestMediator.ACCPET, slot2_1.requestVO.player.id)
	end, SFX_PANEL)
	onButton(slot0_1, slot2_1.rejectBtn, function ()
		slot0_1:emit(GuildRequestMediator.REJECT, slot2_1.requestVO.player.id)
	end, SFX_PANEL)

	slot0_1.requestCards[slot1] = slot2_1
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot0.requestCards[slot2]

	if not slot3 then
		slot0:onInitItem(slot2)

		slot3 = slot0.requestCards[slot2]
	end

	slot3:Update(slot0.requestVOs[slot1 + 1])
end

slot0_0.SetTotalCount = function(slot0)
	table.sort(slot0.requestVOs, function (slot0, slot1)
		return slot0.timestamp < slot1.timestamp
	end)
	slot0.scrollRect:SetTotalCount(#slot0.requestVOs, 0)
	setActive(slot0.listEmptyTF, #slot0.requestVOs <= 0)
end

slot0_0.addRequest = function(slot0, slot1)
	table.insert(slot0.requestVOs, slot1)
	slot0:SetTotalCount()
end

slot0_0.deleteRequest = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.requestVOs) do
		if slot6.player.id == slot1 then
			table.remove(slot0.requestVOs, slot5)

			break
		end
	end

	slot0:SetTotalCount()
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	slot0:emit(slot0_0.ON_BACK)
end

slot0_0.willExit = function(slot0)
	for slot4, slot5 in pairs(slot0.requestCards) do
		slot5:Dispose()
	end
end

return slot0_0
