local slot0_0
slot0_0 = class("SkinExperienceDiplayPage", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "ExSkinListUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uilist = UIItemList.New(slot0._tf:Find("window/list/content"), slot0._tf:Find("window/list/content/tpl"))
	slot0.skinTimers = {}
end

slot0_0.OnInit = function(slot0_1)
	local slot3
	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/top/btnBack"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_CANCEL)

	slot3 = slot0_1._tf

	onButton(slot0_1, slot3:Find("window/button_container/confirm_btn"), function ()
		slot0_1:Hide()
	end, SFX_CANCEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	slot0:Display(slot1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance()._normalUIMain)
end

slot0_0.Display = function(slot0_1, slot1_1)
	slot0_1:Clear()
	slot0_1.uilist:make(function (slot0, slot1, slot2_2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2, slot4_2
			slot3_2 = slot1_1[slot1 + 1]

			setText(slot2_2:Find("name/Text"), slot3_2:getConfig("name"))

			if slot0_1.skinTimers[slot3_2.id] then
				slot0_1.skinTimers[slot3_2.id]:Stop()
			end

			slot0_1.skinTimers[slot3_2.id] = Timer.New(function ()
				setText(slot2_2:Find("time/Text"), skinTimeStamp(slot3_2:getRemainTime()))
			end, 1, -1)

			slot0_1.skinTimers[slot3_2.id]:Start()
			slot0_1.skinTimers[slot3_2.id].func()

			slot4_2 = slot2_2:Find("icon_bg/icon")

			LoadSpriteAsync("qicon/" .. slot3_2:getIcon(), "", function (slot0)
				if not IsNil(slot0_1._tf) then
					slot4_2:GetComponent(typeof(Image)).sprite = slot0
				end
			end)
		end
	end)
	slot0_1.uilist:align(#slot1_1)
end

slot0_0.Clear = function(slot0)
	for slot4, slot5 in pairs(slot0.skinTimers) do
		slot5:Stop()
	end

	slot0.skinTimers = {}
end

slot0_0.OnDestroy = function(slot0)
	slot0:Clear()

	slot0.skinTimers = nil
end

return slot0_0
