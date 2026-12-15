local slot0_0
slot0_0 = class("SkinExpireDisplayPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SkinOverDueUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uilist = UIItemList.New(slot0._tf:Find("window/list/scrollrect/content"), slot0._tf:Find("window/list/scrollrect/content/tpl"))
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/button_container/confirm_btn"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/top/btnBack"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:Display(slot1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Display = function(slot0_1, slot1_1)
	slot0_1.uilist:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot1_1[slot1 + 1]

			setText(slot2:Find("name/Text"), slot3:getConfig("name"))

			slot4_2 = slot2:Find("icon_bg/icon")

			LoadSpriteAsync("qicon/" .. slot3:getIcon(), "", function (slot0)
				if not IsNil(slot0_1._tf) then
					slot4_2:GetComponent(typeof(Image)).sprite = slot0
				end
			end)
		end
	end)
	slot0_1.uilist:align(#slot1_1)
end

slot0_0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance()._normalUIMain)
end

return slot0_0
