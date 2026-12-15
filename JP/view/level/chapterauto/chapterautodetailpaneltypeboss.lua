local slot0_0
slot0_0 = class("ChapterAutoDetailPanelTypeBoss", import(".ChapterAutoDetailPanel"))

slot0_0.getUIName = function(slot0)
	return "ChapterAutoDetailPanelTypeBoss"
end

slot0_0.Enter = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot0.expeditionId = slot1
	slot0.config = pg.expedition_auto_statistics[slot0.expeditionId]
	slot2 = slot0.config.auto_expedition_icon

	if slot2 and slot2[1] then
		setActive(slot0.uiHeadTF, true)
		setImageSprite(slot0.uiHeadTF:Find("Image"), LoadSprite("qicon/" .. slot2[1]))
	else
		setActive(slot0.uiHeadTF, false)
	end

	setText(slot0.uiNameText, slot0.config.auto_expedition_name)

	slot3 = getProxy(ChapterAutoProxy)
	slot0.finishTime = slot3:GetFinishAllCommissionTime()
	slot4 = slot3:GetCommissionList()
	slot0.proficiencyOnce = slot4[1]:GetClassExpAward()

	setText(slot0.uiProficiencyText, slot0.proficiencyOnce)

	slot0.awards = slot0_0.GetAwards(slot0.expeditionId)

	slot0.awardUIList:align(#slot0.awards)

	slot5 = underscore.any(slot4, function (slot0)
		return slot0:UsedTicket()
	end)

	setActive(slot0.uiDropFrameTF:Find("scroll"), slot5)
	setActive(slot0.uiDropFrameTF:Find("empty"), not slot5)

	if pg.TimeMgr.GetInstance():GetServerTime() < slot0.finishTime then
		slot0:StartTimer()
	else
		slot0:UpdateContent()
	end

	slot0:Show()
end

slot0_0.UpdateAwardTpl = function(slot0_1, slot1, slot2)
	local slot4_1
	slot4_1 = Drop.Create(slot0_1.awards[slot1 + 1])

	updateDrop(slot2, slot4_1)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0_0.GetAwards = function(slot0)
	return ChapterAutoPanelTypeBoss.GetAwards(slot0)
end

return slot0_0
