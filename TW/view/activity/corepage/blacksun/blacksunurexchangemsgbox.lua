local slot0_0
slot0_0 = class("BlackSunURExchangeMsgBox", import("view.base.BaseSubView"))
slot0_0.ACTIVITY_ID = 51217

slot0_0.getUIName = function(slot0)
	return "BlackSunURExchangeMsgBox"
end

slot0_0.OnLoaded = function(slot0)
	slot0.tip = findTF(slot0._tf, "window/bg/tip/text")
	slot0.btnGo = findTF(slot0._tf, "window/btnGo")
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.btnGo, function ()
		slot0_1.onClose = nil

		slot0_1:Hide()
		pg.m02:sendNotification(GAME.GO_SCENE, SCENE.ACTIVITY, {
			id = slot0_0.ACTIVITY_ID
		})
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	setText(slot0_1.tip, i18n("kongxiang_activity_end_prompt"))
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.onClose = slot1

	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	local slot1
	if not slot0:isShowing() then
		return
	end

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)

	slot1 = slot0.onClose
	slot0.onClose = nil

	if slot1 then
		slot1()
	end
end

slot0_0.OnDestroy = function(slot0)
	slot0.onClose = nil
end

return slot0_0
