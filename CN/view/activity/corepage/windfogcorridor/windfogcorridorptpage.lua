slot0 = class("WindFogCorridorPtPage", import("view.activity.CorePage.CorePageNewPtTemplatePage"))

slot0.UpdateAward = function(slot0_1, slot1, slot2)
	local slot3, slot6, slot7, slot4_1
	slot3 = slot1 + 1
	slot4_1 = slot0_1.awardList[slot3].drop

	updateDrop(slot2:Find("mask/IconTpl"), slot4_1)

	GetComponent(slot2:Find("mask/IconTpl/icon_bg/frame"), typeof(Image)).enabled = false

	setText(slot2:Find("pt"), slot0_1.awardList[slot3].target)

	slot6 = slot3 <= slot0_1.ptData:GetLevel()
	slot7 = not slot6 and slot3 <= slot0_1.ptData:GetMaxAvailableTargetIndex()

	setActive(slot2:Find("got_mask"), slot6)
	setActive(slot2:Find("get"), slot7)
	setActive(slot2:Find("lock"), not slot7)
	setActive(slot2:Find("lock"), not slot6 and not slot7)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

return slot0
