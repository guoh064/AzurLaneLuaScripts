local slot0_0
slot0_0 = class("DebugPanel", import("..base.BaseUI"))

slot0_0.Ctor = function(slot0)
	slot0_0.super.Ctor(slot0)
	slot0:onUILoaded(DebugMgr.Inst.DebugPanel)
	setActive(slot0._tf, false)

	slot0.ctrls = slot0._tf:Find("ctrls")
	slot0._customBtnTpl = slot0:getTpl("ctrls/custom_button")
end

slot0_0.addCustomBtn = function(slot0, slot1, slot2)
	slot3 = cloneTplTo(slot0._customBtnTpl, slot0.ctrls)

	setButtonText(slot3, string.gsub(slot1, "(.)", "%1\n"))
	onButton(slot0, slot3, slot2)
end

slot0_0.hidePanel = function(slot0)
	triggerButton(slot0.ctrls:Find("hide_button"))
end

return slot0_0
