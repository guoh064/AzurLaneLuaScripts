local slot0_0
slot0_0 = class("NewEducateFavorPanel", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewEducateFavorPanel"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1, slot2
	slot0_1.favorPanelTF = slot0_1._tf:Find("favor_panel")
	slot0_1.favorPanelAnim = slot0_1.favorPanelTF:GetComponent(typeof(Animation))
	slot0_1.favorPanelAnimEvent = slot0_1.favorPanelTF:GetComponent(typeof(DftAniEvent))

	slot0_1.favorPanelAnimEvent:SetEndEvent(function ()
		setActive(slot0_1.favorPanelTF, false)
	end)
	setActive(slot0_1.favorPanelTF, false)

	slot1 = slot0_1._tf:Find("favor_panel/panel")
	slot2 = slot1:Find("bg/view/content")
	slot0_1.favorUIList = UIItemList.New(slot2, slot2:Find("tpl"))
	slot0_1.favorCurTF = slot1:Find("bg/cur")

	slot0_1:OverlayPanel(slot0_1._tf, {
		pbList = {
			slot1:Find("bg")
		}
	})
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("favor_panel"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot1 = slot0_1.favorUIList

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1, slot2)
		end
	end)
end

slot0_0.UpdateFavorPanel = function(slot0)
	local slot1, slot2, slot8
	slot1 = slot0.contextData.char:GetFavorInfo()

	setText(slot0.favorCurTF:Find("lv"), slot1.lv)

	slot2 = slot0.contextData.char:getConfig("favor_exp")[slot1.lv]

	setText(slot0.favorCurTF:Find("progress"), i18n("child_favor_progress", slot1.value .. "/" .. (slot2 or "Max")))

	slot4 = setSlider
	slot5 = slot0.favorCurTF:Find("slider")
	slot6 = 0
	slot7 = 1
	slot8 = slot2 and slot1.value / slot2

	slot4(slot5, slot6, slot7, slot8 or 1)
	slot0.favorUIList:align(slot0.contextData.char:getConfig("favor_level") - 1)
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2)
	local slot3, slot5, slot7_1
	slot3 = slot1 + 1

	setText(slot2:Find("lv"), slot3 + 1)

	slot5 = slot3 < slot0_1.contextData.char:GetFavorInfo().lv

	setActive(slot2:Find("lock"), not slot5)
	setActive(slot2:Find("award/got"), slot5)
	setText(slot2:Find("Text"), i18n("child_favor_lock1", slot3 + 1))
	setTextColor(slot2:Find("Text"), Color.NewHex(slot5 and "393A3C" or "F5F5F5"))
	setTextColor(slot2:Find("lv"), Color.NewHex(slot5 and "FFFFFF" or "F5F5F5"))

	slot7_1 = NewEducateHelper.Config2Drop(slot0_1.contextData.char:getConfig("favor_result_display")[slot3])

	NewEducateHelper.UpdateItem(slot2:Find("award/item"), slot7_1)
	onButton(slot0_1, slot2:Find("award"), function ()
		slot0_1:emit(NewEducateBaseUI.ON_ITEM, {
			drop = slot7_1
		})
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	setActive(slot0.favorPanelTF, true)
	slot0:UpdateFavorPanel()
end

slot0_0.Hide = function(slot0)
	slot0.favorPanelAnim:Play("anim_educate_educateUI_favor_out")
end

slot0_0.OnDestroy = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
end

return slot0_0
