local slot0_0
slot0_0 = class("HelenaPtRePage", import("view.activity.CorePage.CorePageNewPtTemplatePage"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
	ActivityRemasterUtil.AdapterCoreScene(slot0, slot1, slot2, slot3)
end

slot0_0.UpdateAward = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot6, slot4_1
	slot3 = slot1 + 1
	slot4_1 = slot0_1.awardList[slot3].drop

	updateDrop(slot2:Find("icon"), slot4_1)
	setText(slot2:Find("pt"), slot0_1.awardList[slot3].target)

	slot5 = slot3 <= slot0_1.ptData:GetLevel()
	slot6 = not slot5 and slot3 <= slot0_1.ptData:GetMaxAvailableTargetIndex()

	setActive(slot2:Find("got"), slot5)
	setActive(slot2:Find("get"), slot6)
	setActive(slot2:Find("lock"), not slot6)
	setActive(slot2:Find("lock/lock"), not slot5 and not slot6)
	onButton(slot0_1, slot2, function ()
		slot0_1:emit(BaseUI.ON_DROP, slot4_1)
	end, SFX_PANEL)
end

slot0_0.OnFirstFlush = function(slot0)
	slot0_0.super.OnFirstFlush(slot0)
	slot0:UpdateTime()
end

slot0_0.UpdateTime = function(slot0)
	ActivityRemasterUtil.UpdateTime(slot0)
end

return slot0_0
