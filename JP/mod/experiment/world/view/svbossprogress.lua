local slot0_0
slot0_0 = class("SVBossProgress", import("view.base.BaseSubView"))
slot0_0.HideView = "SVBossProgress.HideView"

slot0_0.getUIName = function(slot0)
	return "SVBossProgress"
end

slot0_0.OnLoaded = function(slot0)
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.rtFrame = slot1:Find("frame")
	slot1 = slot0_1.rtFrame
	slot0_1.rtPanel = slot1:Find("buff_panel/buff_bg")
	slot1 = slot0_1.rtFrame
	slot0_1.rtInfo = slot1:Find("buff_panel/info")

	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.OnDestroy = function(slot0)
end

slot0_0.Show = function(slot0)
	setLocalScale(slot0.rtFrame, Vector3(0.5, 0.5, 0.5))
	LeanTween.cancel(go(slot0.rtFrame))
	LeanTween.scale(slot0.rtFrame, Vector3.one, 0.15)
	setActive(slot0._tf, true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	LeanTween.cancel(go(slot0.rtFrame))
	setActive(slot0._tf, false)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0:emit(slot0_0.HideView, slot0.callback)
end

slot0_0.Setup = function(slot0, slot1, slot2)
	local slot4
	slot0.callback = slot2
	slot4 = 0
	slot5 = slot1.total

	for slot9, slot10 in ipairs(slot1.drops) do
		slot4 = slot4 + slot10.count
	end

	setText(slot0._tf:Find("frame/buff_panel/info/name"), i18n("world_boss_drop_title"))
	setText(slot0._tf:Find("frame/buff_panel/info/value_before"), slot5 - slot4)
	setText(slot0._tf:Find("frame/buff_panel/info/value"), slot5)
end

return slot0_0
