local slot0_0
slot0_0 = class("DreamlandSwitcherPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "DreamlandSwitcherUI"
end

slot0_0.OnLoaded = function(slot0)
	slot1 = slot0._tf
	slot0.confirmBtn = slot1:Find("bg/confirm")
	slot0.times = {
		slot0._tf:Find("bg/conent/1"),
		slot0._tf:Find("bg/conent/2"),
		slot0._tf:Find("bg/conent/3")
	}

	setText(slot0.times[1]:Find("title"), i18n("dreamland_label_day"))
	setText(slot0.times[2]:Find("title"), i18n("dreamland_label_dusk"))
	setText(slot0.times[3]:Find("title"), i18n("dreamland_label_night"))
end

slot0_0.OnInit = function(slot0_1)
	for slot4_1, slot5_1 in ipairs(slot0_1.times) do
		onToggle(slot0_1, slot5_1, function (slot0)
			if slot0 then
				slot0_1.selected = slot4_1
			end

			slot0_1:UpdateToggleStyle(slot5_1, slot0)
		end, SFX_PANEL)
	end

	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if not slot0_1.selected then
			return
		end

		slot0_1:emit(DreamlandScene.EVENT_SWITCH_TIME, slot0_1.selected)
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	triggerToggle(slot0.times[slot1], true)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:InitTogglesStyle(slot1)
end

slot0_0.InitTogglesStyle = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot0.times) do
		if slot5 ~= slot1 then
			slot0:UpdateToggleStyle(slot6, false)
		end
	end
end

slot0_0.UpdateToggleStyle = function(slot0, slot1, slot2)
	local slot4, slot5, slot6, slot7, slot8
	slot4 = slot1:Find("title_icon"):GetComponent(typeof(Image))
	slot5 = slot1:Find("title"):GetComponent(typeof(Text))
	slot6 = Color.New(1, 1, 1, 1)
	slot7 = Color.New(0.4235294, 0.4313726, 0.5137255, 1)
	slot8 = slot2 and slot6 or slot7
	slot1:Find("icon"):GetComponent(typeof(Image)).color = slot8
	slot8 = slot2 and slot6 or slot7
	slot4.color = slot8
	slot5.color = slot2 and slot6 or slot7
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
