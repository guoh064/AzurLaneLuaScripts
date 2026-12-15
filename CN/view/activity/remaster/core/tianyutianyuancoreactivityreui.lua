local slot0_0
slot0_0 = class("TianYuTianYuanCoreActivityReUI", import("view.activity.CorePage.TianYuTianYuan.TianYuTianYuanCoreActivityUI"))

slot0_0.getUIName = function(slot0)
	return "TianYuTianYuanCoreActivityReUI"
end

slot0_0.init = function(slot0_1, ...)
	slot0_1:AddLoginTab()
	slot0_0.super.init(slot0_1, ...)
	slot0_1:bind(ActivityRemasterInfoAwardPage.ON_SKIP_ACT, function (slot0, slot1)
		if slot0_1.infoDisplayPage and slot0_1.infoDisplayPage:GetLoaded() then
			slot0_1.infoDisplayPage:Hide()
		end

		slot0_1:verifyTabs(slot1)
	end)
end

slot0_0.AddLoginTab = function(slot0)
	slot1 = slot0._tf:Find("adapt/tabs")
	cloneTplTo(slot1:GetChild(0), slot1).name = slot1.childCount + 1 .. ""
end

slot0_0.OnPageSwitchDone = function(slot0, slot1, slot2)
	local slot3
	if not slot0.awardPreviewBtn then
		slot0:InitAwardPreviewBtn()
	end

	setActive(slot0.awardPreviewBtn, slot2 == 1)

	slot3 = slot1:GetAwardPreviewPos()

	if slot3 then
		setAnchoredPosition3D(slot0.awardPreviewBtn, BuildVector3(slot3))
	else
		setAnchoredPosition3D(slot0.awardPreviewBtn, slot0.initAwardPreviewBtnPos)
	end
end

slot0_0.InitAwardPreviewBtn = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1._tf
	slot0_1.awardPreviewBtn = slot1:Find("adapt/award_preview")
	slot2 = slot0_1.awardPreviewBtn

	setText(slot2:Find("Text"), i18n("ActivityRemasterCore_award_preview_btn"))

	slot0_1.initAwardPreviewBtnPos = getAnchoredPosition(slot0_1.awardPreviewBtn)

	onButton(slot0_1, slot0_1.awardPreviewBtn, function ()
		slot0_1.infoDisplayPage = slot0_1.infoDisplayPage or ActivityRemasterInfoWithoutTextDisplayPage.New(slot0_1._tf, slot0_1.event)

		slot0_1.infoDisplayPage:ExecuteAction("Show", getProxy(ActivityRemasterProxy):GetActiveActID(), "")
	end, SFX_PANEL)
end

slot0_0.willExit = function(slot0)
	slot0_0.super.willExit(slot0)

	if slot0.infoDisplayPage and slot0.infoDisplayPage:GetLoaded() then
		slot0.infoDisplayPage:Destroy()
	end

	slot0.infoDisplayPage = nil
end

return slot0_0
