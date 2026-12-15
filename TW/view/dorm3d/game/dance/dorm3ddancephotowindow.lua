slot0 = class("Dorm3dDancePhotoWindow", import("..Dorm3dGameBaseSubView"))

slot0.Init = function(slot0_1)
	local slot1, slot3
	slot0_1.parentTf = slot0_1._tf.parent
	slot1 = slot0_1._tf
	slot0_1.imageTf = slot1:Find("border/mask/image")
	slot1 = slot0_1._tf
	slot0_1.maskTf = slot1:Find("border/mask")
	slot1 = slot0_1._tf
	slot0_1.frameTf = slot1:Find("border")
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("btn_save"), function ()
		slot0_1.contextData.onSaveImage(slot0_1.frameTf)
	end, SFX_DORM_CLICK)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:CloseWindow()
	end, SFX_DORM_CLICK)
end

slot0.Flush = function(slot0_1, slot1, slot2)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	slot0_1.contextData.onShowRealImage(slot1, slot0_1.imageTf, slot0_1.maskTf)
	setActive(slot0_1._tf:Find("btn_save"), not slot2)

	if slot2 then
		slot0_1.tId = LeanTween.delayedCall(1, System.Action(function ()
			slot0_1:CloseWindow()
		end)).uniqueId
	end
end

slot0.CloseWindow = function(slot0)
	if slot0.tId then
		LeanTween.cancel(slot0.tId)

		slot0.tId = nil
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0.parentTf)
	slot0:Hide()
	slot0.contextData.onHide()
end

slot0.Dispose = function(slot0)
	if isActive(slot0._tf) then
		slot0:CloseWindow()
	end
end

return slot0
