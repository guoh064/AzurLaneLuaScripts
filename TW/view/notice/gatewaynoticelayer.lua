slot0 = class("GatewayNoticeLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "GatewayNoticeUI"
end

slot0.init = function(slot0)
	slot0.trFrame = slot0._tf:Find("frame")
	slot0.txtTitle = slot0._tf:Find("frame/title"):GetComponent("Text")
	slot0.txtContent = slot0._tf:Find("frame/content"):GetComponent("RichText")
	slot0.btnBack = slot0._tf:Find("frame/title_pop/btnBack")
end

slot0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1.btnBack, function ()
		slot0_1:showNext()
	end)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
end

slot0.updateNotices = function(slot0, slot1)
	slot0.notices = slot1

	slot0:showNext()
end

slot0.showNext = function(slot0_1)
	if slot0_1.notice then
		slot0_1.notice:markAsRead()
	end

	if #slot0_1.notices > 0 then
		local slot1_1
		slot0_1.notice = table.remove(slot0_1.notices, 1)
		slot0_1.txtTitle.text = slot0_1.notice.title
		slot0_1.txtContent.text = slot0_1.notice.content
		slot1_1 = slot0_1.trFrame:GetComponent("CanvasGroup")

		LeanTween.cancel(go(slot0_1.trFrame))
		LeanTween.value(go(slot0_1.trFrame), 0, 1, 0.3):setEase(LeanTweenType.easeOutBack):setOnUpdate(System.Action_float(function (slot0)
			slot1_1.alpha = slot0
			slot0_1.trFrame.localScale = Vector3(0.8, 0.8, 1) + Vector3(0.2, 0.2, 0) * slot0
		end))
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_PANEL)

		return
	end

	slot0_1:emit(BaseUI.ON_CLOSE)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
end

slot0.willExit = function(slot0)
	LeanTween.cancel(go(slot0.trFrame))
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0
