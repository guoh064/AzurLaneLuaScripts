slot0 = class("DALptPage", import("view.activity.CorePage.CorePageNewPtTemplatePage"))

slot0.UpdateAward = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot7, slot4_1
	slot3 = slot1 + 1
	slot4_1 = slot0_1.awardList[slot3].drop

	updateDrop(slot2:Find("icon"), slot4_1)
	setText(slot2:Find("pt"), slot0_1.awardList[slot3].target)

	slot5 = slot3 <= slot0_1.ptData:GetLevel()
	slot6 = not slot5 and slot3 <= slot0_1.ptData:GetMaxAvailableTargetIndex()
	slot7 = not slot5 and not slot6

	setActive(slot2:Find("got"), slot5)
	setActive(slot2:Find("get"), slot6)
	setActive(slot2:Find("lock"), not slot7)
	setActive(slot2:Find("lock/lock"), slot7)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

return slot0
