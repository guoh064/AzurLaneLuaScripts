local slot0_0
slot0_0 = class("Dorm3dShoppingConfirmWindow", import("view.base.BaseUI"))
slot0_0.SELECTED_WIDTH = 52
slot0_0.UNSELECTED_WIDTH = 12
slot0_0.LOOP_DURATION = 5

slot0_0.getUIName = function(slot0)
	return "Dorm3dShopWindow"
end

slot0_0.getResource = function(slot0)
	local slot3, slot5, slot6, slot7, slot8, slot1_1, slot4_1
	slot1_1 = {
		"weaponframes",
		"ui/shoptip_atlas"
	}
	slot3 = (slot0.contextData or {}).drop

	slot4_1 = function(slot0)
		if noEmptyStr(slot0) and not table.contains(slot1_1, slot0) then
			table.insert(slot1_1, slot0)
		end
	end

	slot5 = function(slot0)
		local slot1, slot2
		slot1 = ipairs
		slot2 = slot0 or {}

		for slot4, slot5 in slot1(slot2) do
			slot4_1("dorm3dbanner/" .. slot5)
		end
	end

	if slot3 then
		slot8 = slot3

		slot4_1(slot3.GetIcon(slot8))

		if slot3.__cname == "Dorm3dGift" then
			slot6 = pg.dorm3d_gift[slot3.configId]

			if slot6 then
				slot7 = ipairs
				slot8 = slot6.unlock_banners or {}

				for slot10, slot11 in slot7(slot8) do
					slot5(slot11[2])
				end
			end
		elseif slot3.__cname == "Dorm3dFurniture" then
			slot6 = pg.dorm3d_furniture_template[slot3.configId]

			slot5(slot6 and slot6.unlock_banners)
		elseif slot3.__cname == "Dorm3dSkin" then
			slot6 = pg.dorm3d_resource[slot3.configId]

			slot5(slot6 and slot6.unlock_banners)
		end
	end

	return table.insertto(slot1_1, slot0_0.super.getResource(slot0))
end

slot0_0.init = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1._tf
	slot0_1.previewTf = slot1:Find("Window/Preview")
	slot1 = slot0_1._tf
	slot0_1.bubbleContent = slot1:Find("Window/Bubbles/content")
	slot1 = slot0_1._tf
	slot0_1.bubbleTpl = slot1:Find("Window/Bubbles/tpl")
	slot0_1.bubbleList = UIItemList.New(slot0_1.bubbleContent, slot0_1.bubbleTpl)
	slot2 = slot0_1._tf
	slot3 = slot0_1._tf
	slot0_1.scrollSnap = BannerScrollRect4Dorm.New(slot2:Find("Window/banner/mask/content"), slot3:Find("Window/banner/dots"))

	setActive(slot0_1.bubbleTpl, false)
	switch(slot0_1.contextData.drop.__cname, {
		Dorm3dGift = function ()
			local slot1, slot2, slot4, slot0_2
			slot0_1.unlockTips = pg.dorm3d_gift[slot0_1.contextData.drop.configId].unlock_tips or {}
			slot0_2 = slot0_1.contextData.groupId
			slot1 = pg.dorm3d_gift[slot0_1.contextData.drop.configId].unlock_banners
			slot1 = slot1 or {}
			slot2 = table.Find(slot1, function (slot0, slot1)
				if slot0_2 == nil or slot1[1] == slot0_2 then
					return true
				end
			end)

			if not slot2 then
				slot4 = slot1
				slot2 = table.Find(slot4, function (slot0)
					if slot0[1] == 0 then
						return true
					end
				end)
			end

			slot0_1.unlockBanners = slot2 and slot2[2]
			slot0_1.isExclusive = pg.dorm3d_gift[slot0_1.contextData.drop.configId].ship_group_id ~= 0
			slot0_1.addFavor = pg.dorm3d_favor_trigger[pg.dorm3d_gift[slot0_1.contextData.drop.configId].favor_trigger_id].num

			setActive(slot0_1._tf:Find("Window/Title/gift"), true)
		end,
		Dorm3dFurniture = function ()
			slot0_1.unlockTips = pg.dorm3d_furniture_template[slot0_1.contextData.drop.configId].unlock_tips or {}
			slot0_1.unlockBanners = pg.dorm3d_furniture_template[slot0_1.contextData.drop.configId].unlock_banners or {}
			slot0_1.isExclusive = pg.dorm3d_furniture_template[slot0_1.contextData.drop.configId].is_exclusive == 1
			slot0_1.isSpecial = pg.dorm3d_furniture_template[slot0_1.contextData.drop.configId].is_special == 1

			setActive(slot0_1._tf:Find("Window/Title/furniture"), true)
		end,
		Dorm3dSkin = function ()
			slot0_1.unlockTips = pg.dorm3d_resource[slot0_1.contextData.drop.configId].unlock_tips or {}
			slot0_1.unlockBanners = pg.dorm3d_resource[slot0_1.contextData.drop.configId].unlock_banners or {}

			setActive(slot0_1._tf:Find("Window/Title/skin"), true)
		end
	})
end

slot0_0.didEnter = function(slot0_1)
	local slot1_1
	onButton(slot0_1, slot0_1._tf:Find("Window/Confirm"), function ()
		slot0_1:closeView()
		existCall(slot0_1.contextData.onYes)
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf:Find("Window/Cancel"), function ()
		slot0_1:closeView()
		existCall(slot0_1.contextData.onNo)
	end, SFX_CANCEL)
	onButton(slot0_1, slot0_1._tf:Find("Mask"), function ()
		slot0_1:closeView()
		existCall(slot0_1.contextData.onClose)
	end)
	slot0_1:InitUIList()
	slot0_1:InitDropIcon()
	slot0_1:InitBanner()

	slot1_1 = nil
	slot1_1 = (slot0_1.contextData.content.cost ~= 0 or i18n("dorm3d_purchase_confirm_free", slot0_1.contextData.content.icon, "x" .. slot0_1.contextData.content.cost, slot0_1.contextData.content.name)) and (slot0_1.contextData.content.off <= 0 or i18n("dorm3d_purchase_confirm_discount", slot0_1.contextData.content.icon, "x" .. slot0_1.contextData.content.cost, slot0_1.contextData.content.old, slot0_1.contextData.content.name)) and i18n("dorm3d_purchase_confirm_original", slot0_1.contextData.content.icon, "x" .. slot0_1.contextData.content.cost, slot0_1.contextData.content.name)

	switch(slot0_1.contextData.drop.__cname, {
		Dorm3dGift = function ()
			local slot0
			slot0 = slot0_1.contextData.content.weekLimit

			if slot0 then
				slot1_1 = slot1_1 .. i18n("dorm3d_purchase_weekly_limit", slot0[1], slot0[2])
			end
		end,
		Dorm3dFurniture = function ()
			local slot0_2
			slot0_2 = slot0_1.contextData.endTime

			if slot0_2 and slot0_2 > 0 then
				local slot1_2, slot2_2
				slot1_2 = function(slot0)
					local slot2, slot3, slot4, slot5
					slot2 = math.max(slot0 - pg.TimeMgr.GetInstance():GetServerTime(), 0)
					slot3 = math.floor(slot2 / 86400)

					if slot3 > 0 then
						return slot3 .. i18n("word_date")
					else
						slot4 = math.floor(slot2 / 3600)

						if slot4 > 0 then
							return slot4 .. i18n("word_hour")
						else
							slot5 = math.floor(slot2 / 60)

							if slot5 > 0 then
								return slot5 .. i18n("word_minute")
							else
								return slot2 .. i18n("word_second")
							end
						end
					end
				end

				slot2_2 = slot1_1
				slot0_1.timerRefreshTime = Timer.New(function ()
					setText(slot0_1._tf:Find("Window/Content"), slot2_2 .. string.format("\n<size=28><color=#7c7e81>%s</color><color=#169fff>%s</color></size>", i18n("time_remaining_tip"), slot1_2(slot0_2)))
				end, 1, -1)

				slot0_1.timerRefreshTime:Start()

				slot1_1 = slot1_1 .. string.format("\n<size=28><color=#7c7e81>%s</color><color=#169fff>%s</color></size>", i18n("time_remaining_tip"), slot1_2(slot0_2))
			end
		end
	})
	setText(slot0_1._tf:Find("Window/Content"), slot1_1)
	setText(slot0_1._tf:Find("Window/Confirm/Text"), i18n("msgbox_text_confirm"))
	setText(slot0_1._tf:Find("Window/Cancel/Text"), i18n("msgbox_text_cancel"))
	pg.UIMgr.GetInstance():OverlayPanel(slot0_1._tf)
end

slot0_0.InitBanner = function(slot0)
	for slot4 = 1, #slot0.unlockBanners do
		LoadImageSpriteAsync("dorm3dbanner/" .. slot0.unlockBanners[slot4], slot0.scrollSnap:AddChild())
	end

	slot0.scrollSnap:SetUp()
end

slot0_0.InitUIList = function(slot0_1)
	slot0_1.bubbleList:make(function (slot0, slot1, slot2_2)
		local slot4
		if slot0 == UIItemList.EventInit then
			slot4 = slot0_1.unlockTips[slot1 + 1]

			LoadImageSpriteAtlasAsync("ui/shoptip_atlas", "icon_" .. slot4, slot2_2:Find("icon/icon"), true)
			setText(slot2_2:Find("bubble/Text"), i18n("dorm3d_shop_tag" .. slot4))
			setActive(slot2_2:Find("bubble"), false)
			onToggle(slot0_1, slot2_2, function (slot0)
				setActive(slot2_2:Find("icon/select"), slot0)
				setActive(slot2_2:Find("icon/unselect"), not slot0)
				setActive(slot2_2:Find("bubble"), slot0)
			end)
		end
	end)
	slot0_1.bubbleList:align(#slot0_1.unlockTips)
end

slot0_0.InitDropIcon = function(slot0)
	LoadImageSpriteAtlasAsync(slot0.contextData.drop:GetIcon(), "", slot0._tf:Find("Window/Item/Dorm3dIconTpl/icon"), true)
	GetImageSpriteFromAtlasAsync("weaponframes", "dorm3d_" .. ItemRarity.Rarity2Print(slot0.contextData.drop:GetRarity()), slot0._tf:Find("Window/Item/Dorm3dIconTpl"))
	setActive(slot0._tf:Find("Window/Item/sp"), slot0.isExclusive or slot0.isSpecial)

	if slot0.isSpecial then
		setText(slot0._tf:Find("Window/Item/sp/Text"), i18n("dorm3d_purchase_label_special"))
	elseif slot0.isExclusive then
		setText(slot0._tf:Find("Window/Item/sp/Text"), i18n("dorm3d_purchase_confirm_tip"))
	end

	if slot0.addFavor then
		setActive(slot0._tf:Find("Window/Item/gift"), true)
		setText(slot0._tf:Find("Window/Item/gift/Text"), "+" .. slot0.addFavor)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.timerRefreshTime then
		slot0.timerRefreshTime:Stop()

		slot0.timerRefreshTime = nil
	end

	slot0.scrollSnap:Dispose()

	slot0.scrollSnap = nil

	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

return slot0_0
