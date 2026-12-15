local slot0_0
slot0_0 = class("SculptureAwardInfoPage", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "SculptureAwardInfoUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.uilist = UIItemList.New(slot0._tf:Find("frame/scrollrect/content"), slot0._tf:Find("frame/scrollrect/content/tpl"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)

	slot0.activity = slot1

	slot0:UpdateList()
	setText(slot0._tf:Find("frame/tip"), i18n("sculpture_close_tip"))
end

slot0_0.UpdateList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.activity:getConfig("config_data")

	slot0_1.uilist:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateCard(slot1_1[slot1 + 1], slot2)
		end
	end)
	slot0_1.uilist:align(#slot1_1)
end

slot0_0.UpdateCard = function(slot0_1, slot1, slot2)
	local slot6, slot3_1, slot5_1
	slot3_1 = slot0_1.activity:GetAwards(slot1)
	slot5_1 = slot2:Find("icon/mask/image"):GetComponent(typeof(Image))

	LoadSpriteAtlasAsync("SculptureRole/" .. slot0_1.activity:GetResorceName(slot1) .. "_normal", nil, function (slot0)
		if slot0_1.exited then
			return
		end

		slot5_1.sprite = slot0

		slot5_1:SetNativeSize()
	end)
	setText(slot2:Find("Text"), HXSet.hxLan(slot0_1.activity:GetAwardDesc(slot1)))

	slot6 = UIItemList.New(slot2:Find("awards"), slot2:Find("awards/tpl"))

	slot6:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot4_2
			slot3 = slot3_1[slot1 + 1]
			slot4_2 = {
				type = slot3[1],
				id = slot3[2],
				count = slot3[3]
			}

			updateDrop(slot2, slot4_2)
			onButton(slot0_1, slot2, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot4_2)
			end, SFX_PANEL)
		end
	end)
	slot6:align(#slot3_1)
	setActive(slot2:Find("mask"), slot0_1.activity:GetSculptureState(slot1) == SculptureActivity.STATE_FINSIH)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
