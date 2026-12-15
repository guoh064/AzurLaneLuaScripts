local slot0_0
slot0_0 = class("CourtYardEmptyFoodPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CourtYardEmptyFoodUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.confirmBtn = slot0._tf:Find("frame/ok_btn")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel_btn")

	setButtonText(slot0.confirmBtn, i18n("text_nofood_yes"))
	setButtonText(slot0.cancelBtn, i18n("text_nofood_no"))

	slot0.frame = slot0._tf:Find("frame")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:emit(CourtYardMediator.GO_GRANARY)
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Flush = function(slot0)
	slot0:Show()
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	LeanTween.cancel(go(slot0.frame))

	slot0.frame.localScale = Vector3(0, 0, 0)

	LeanTween.scale(slot0.frame, Vector3(1, 1, 1), 0.3):setEase(LeanTweenType.easeOutBack)
end

slot0_0.Hide = function(slot0)
	LeanTween.cancel(go(slot0.frame))
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
