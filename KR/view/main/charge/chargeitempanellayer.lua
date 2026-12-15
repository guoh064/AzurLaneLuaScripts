local slot0_0
slot0_0 = class("ChargeItemPanelLayer", import("...base.BaseUI"))

slot0_0.getUIName = function(slot0)
	local slot1
	slot1 = slot0.contextData.panelConfig

	if slot0:ExistSkinExperienceItem(slot1.extraItems and slot1.extraItems or {}) then
		return "ChargeItem4SkinDiscountItemUI"
	else
		return "ChargeItemPanelUI"
	end
end

slot0_0.init = function(slot0)
	slot0:initData()
	slot0:findUI()
	slot0:addListener()
	slot0:initUIText()
end

slot0_0.didEnter = function(slot0)
	slot0:updatePanel()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.initData = function(slot0)
	slot0.panelConfig = slot0.contextData.panelConfig
end

slot0_0.initUIText = function(slot0)
	local slot2
	slot2 = slot0._tf:Find("window/button_container/button_ok/Image")

	setText(slot0._tf:Find("window/button_container/button_cancel/Image"), i18n("text_cancel"))
	setText(slot2, i18n("text_buy"))
end

slot0_0.findUI = function(slot0)
	slot0.bg = slot0._tf:Find("back_sign")
	slot0.detailWindow = slot0._tf:Find("window")
	slot0.cancelBtn = slot0.detailWindow:Find("button_container/button_cancel")
	slot0.confirmBtn = slot0.detailWindow:Find("button_container/button_ok")
	slot0.detailName = slot0.detailWindow:Find("goods/mask/name/Text")
	slot0.detailIcon = slot0.detailWindow:Find("goods/icon")
	slot0.detailExtraDrop = slot0.detailWindow:Find("goods/extra_drop")
	slot0.detailRmb = slot0.detailWindow:Find("prince_bg/contain/icon_rmb")
	slot0.detailGem = slot0.detailWindow:Find("prince_bg/contain/icon_gem")
	slot0.detailGold = slot0.detailWindow:Find("prince_bg/contain/icon_gold")
	slot0.detailPrice = slot0.detailWindow:Find("prince_bg/contain/Text")
	slot0.detailTag = slot0.detailWindow:Find("goods/tag")
	slot0.detailTags = {}

	table.insert(slot0.detailTags, slot0.detailTag:Find("hot"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("new"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("advice"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("double"))
	table.insert(slot0.detailTags, slot0.detailTag:Find("discount"))

	slot0.detailTagAdviceTF = slot0.detailTags[3]
	slot0.detailTagDoubleTF = slot0.detailTags[4]
	slot0.detailContain = slot0.detailWindow:Find("container")

	if slot0.detailContain then
		slot0.normal = slot0.detailContain:Find("normal_items")
		slot0.detailTip = slot0.normal:Find("Text")
		slot0.detailItem = slot0.normal:Find("item_tpl")
		slot0.extra = slot0.detailContain:Find("items")
		slot0.extraTip = slot0.extra:Find("Text")
		slot0.detailItemList = slot0.extra:Find("scrollview/list")
		slot0.extraDesc = slot0.detailContain:Find("Text")
	end

	slot0.detailNormalTip = slot0.detailWindow:Find("NormalTips")
	slot0.infoBtn = slot0.detailWindow:Find("prince_bg/info")
end

slot0_0.addListener = function(slot0_1)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:closeView()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0, slot1, slot2, slot3, slot4, slot5, slot8
		slot0 = {}
		slot1 = slot0_1.panelConfig.limitArgs

		if slot1 and type(slot1) == "table" then
			slot2 = slot1[1]

			if slot2 and type(slot2) == "table" and #slot2 >= 2 then
				slot3, slot4 = unpack(slot2)
				slot5 = getProxy(PlayerProxy):getRawData()

				if slot3 == "lv_70" and slot4 <= slot5.level then
					table.insert(slot0, function (slot0)
						local slot1
						slot1 = pg.MsgboxMgr.GetInstance()

						slot1:ShowMsgBox({
							content = i18n("lv70_package_tip"),
							onYes = slot0
						})
					end)
				end
			end
		end

		slot5 = ActivityConst.ACTIVITY_TYPE_SKIN_COUPON_COUNTING

		for slot5, slot6 in ipairs(getProxy(ActivityProxy):getActivitiesByType(slot5)) do
			if not slot0_1.panelConfig.isChargeType then
				break
			end

			if not slot6:isEnd() and table.contains(slot6:getConfig("config_data")[1], slot0_1.panelConfig.commodity.id) then
				slot8 = getProxy(ActivityProxy):getActivityById(Drop.New({
					type = DROP_TYPE_VITEM,
					id = slot6:GetConfigClientSetting("item_id")
				}):getConfig("link_id"))

				if slot8 and not slot8:isEnd() then
					local slot9_2, slot10_2, slot11_2
					assert(slot8:getConfig("type") == ActivityConst.ACTIVITY_TYPE_SKIN_COUPON)

					slot9_2, slot10_2 = slot8:GetOwnCount()
					slot11_2 = slot6:GetConfigClientSetting("gift_tip")[slot0_1.panelConfig.commodity.id][1]

					if slot11_2 then
						table.insert(slot0, function (slot0)
							local slot1
							slot1 = pg.MsgboxMgr.GetInstance()

							slot1:ShowMsgBox({
								content = i18n(slot11_2, slot9_2, slot10_2),
								onYes = slot0
							})
						end)
					else
						table.insert(slot0, function (slot0)
							slot0()
						end)
					end
				end
			end
		end

		seriesAsync(slot0, function ()
			existCall(slot0_1.panelConfig.onYes)
			slot0_1:closeView()
		end)
	end, SFX_PANEL)
end

slot0_0.updatePanel = function(slot0)
	local slot1, slot2, slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12, slot13, slot14, slot16, slot17, slot18, slot15_1
	slot1 = slot0.panelConfig.icon
	slot2 = slot0.panelConfig.name or ""
	slot3 = slot0.panelConfig.tipBonus or ""
	slot4 = slot0.panelConfig.bonusItem
	slot5 = slot0.panelConfig.tipExtra or ""
	slot6 = slot0.panelConfig.extraItems
	slot6 = slot6 or {}
	slot7 = slot0.panelConfig.price and slot0.panelConfig.price or 0
	slot8 = slot0.panelConfig.isChargeType
	slot9 = slot0.panelConfig.isLocalPrice
	slot10 = slot0.panelConfig.isMonthCard
	slot11 = slot0.panelConfig.tagType
	slot12 = slot0.panelConfig.normalTip
	slot13 = slot0.panelConfig.extraDrop
	slot14 = slot0.panelConfig.isForceGold
	slot15_1 = slot0.panelConfig.infoTip
	slot15_1 = slot15_1 or ""

	if slot0.detailNormalTip then
		setActive(slot0.detailNormalTip, slot12)
	end

	if slot0.detailContain then
		setActive(slot0.detailContain, not slot12)
	end

	if slot12 then
		if slot0.detailNormalTip:GetComponent("Text") then
			setText(slot0.detailNormalTip, slot12)
		else
			setButtonText(slot0.detailNormalTip, slot12)
		end
	end

	setActive(slot0.detailTag, slot11 > 0)

	if slot11 > 0 then
		for slot19, slot20 in ipairs(slot0.detailTags) do
			setActive(slot20, slot19 == slot11)
		end
	end

	GetImageSpriteFromAtlasAsync(slot1, "", slot0.detailIcon, false)

	slot18 = slot2

	setScrollText(slot0.detailName, slot18)

	if slot0.detailExtraDrop then
		slot18 = slot13

		setActive(slot0.detailExtraDrop, slot18)

		if slot13 then
			setText(slot0.detailExtraDrop:Find("Text"), i18n("battlepass_pay_acquire") .. "\n" .. slot13.count .. "x")

			slot17 = slot0.detailExtraDrop:Find("item/IconTpl")

			updateDrop(slot17, setmetatable({
				count = 1
			}, {
				__index = slot13
			}))
		end
	end

	if PLATFORM_CODE == PLATFORM_CHT then
		setActive(slot0.detailRmb, slot8 and not slot9)
	else
		setActive(slot0.detailRmb, slot8)
	end

	setActive(slot0.detailGem, not slot8 and not slot14)
	setActive(slot0.detailGold, not slot8 and not isActive(slot0.detailRmb) and not isActive(slot0.detailGem))
	setText(slot0.detailPrice, slot7)

	if slot0.extraDesc ~= nil then
		slot16 = slot0.panelConfig.descExtra
		slot16 = slot16 or ""

		setActive(slot0.extraDesc, #slot16 > 0)
		setText(slot0.extraDesc, slot16)
	end

	if slot0.detailContain then
		setActive(slot0.normal, slot10)

		if slot10 then
			updateDrop(slot0.detailItem, slot4)
			onButton(slot0, slot0.detailItem, function ()
			end, SFX_PANEL)

			slot16, slot17 = contentWrap(slot4:getConfig("name"), 10, 2)

			if slot16 then
				slot17 = slot17 .. "..."
			end

			setText(slot0.detailItem:Find("name"), slot17)
			setText(slot0.detailTip, slot3)
		end

		setText(slot0.extraTip, slot5)

		if slot0:ExistSkinExperienceItem(slot6) then
			slot0:UpdateSkinDiscountItemItems(slot6)
		else
			slot0:UpdateItems(slot6)
		end
	end

	slot16 = slot15_1 ~= ""

	setActive(slot0.infoBtn, slot16)

	if slot16 then
		onButton(slot0, slot0.infoBtn, function ()
			local slot0
			slot0 = pg.MsgboxMgr.GetInstance()

			slot0:ShowMsgBox({
				type = MSGBOX_TYPE_HELP,
				helps = pg.gametip[slot15_1].tip
			})
		end, SFX_PANEL)
	else
		removeOnButton(slot0.infoBtn)
	end
end

slot0_0.UpdateItems = function(slot0_1, slot1_1)
	UIItemList.StaticAlign(slot0_1.detailItemList, slot0_1.detailItem, #slot1_1, function (slot0, slot1, slot2)
		local slot4, slot5, slot7
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = slot1_1[slot1]

			updateDrop(slot2, slot3_2)

			slot4, slot5 = contentWrap(slot3_2:getConfig("name"), 8, 2)

			if slot4 then
				slot5 = slot5 .. "..."
			end

			setText(slot2:Find("name"), slot5)
			onButton(slot0_1, slot2, function ()
				local slot0
				slot0 = pg.MsgboxMgr.GetInstance()

				slot0:ShowMsgBox({
					hideNo = true,
					type = MSGBOX_TYPE_SINGLE_ITEM,
					drop = slot3_2
				})
			end, SFX_PANEL)

			slot7 = slot2:Find("icon_bg")

			setBlackMask(slot7, slot3_2.got, {
				color = Color(0, 0, 0, 0.6)
			})
			setActive(slot2:Find("got"), slot3_2.got)
			setActive(slot2:Find("special"), slot3_2.special)
		end
	end)
end

slot0_0.UpdateSkinDiscountItemItems = function(slot0_1, slot1)
	local slot2, slot4, slot3_1
	slot2, slot3_1 = slot0_1:SplitItemAndSkinExperienceItem(slot1)

	slot0_1:UpdateItems(slot2)

	slot4 = UIItemList.New(slot0_1._tf:Find("window/container/bonus_gift/bg/scrollview/list"), slot0_1._tf:Find("window/container/normal_items/item_tpl"))

	slot4:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot3_1[slot1 + 1], slot2)
		end
	end)
	slot4:align(#slot3_1)
	setText(slot0_1._tf:Find("window/container/bonus_gift/bg/Text"), i18n("skin_discount_item_return_tip"))
	setText(slot0_1._tf:Find("window/container/bonus_gift/bg/label"), i18n("skin_discount_item_extra_bounds"))
end

slot0_0.UpdateItem = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = Drop.Create({
		DROP_TYPE_ITEM,
		slot1.id,
		slot1.count
	})

	updateDrop(slot2, slot3_1)
	setText(slot2:Find("name"), shortenString(slot3_1:getName(), 4))
	onButton(slot0, slot2, function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			hideNo = true,
			type = MSGBOX_TYPE_SINGLE_ITEM,
			drop = slot3_1
		})
	end, SFX_PANEL)
end

slot0_0.SplitItemAndSkinExperienceItem = function(slot0, slot1)
	local slot2, slot3
	slot2 = {}
	slot3 = {}

	for slot7, slot8 in ipairs(slot1) do
		if slot0_0.IsSkinExperienceItem(slot8) then
			table.insert(slot3, slot8)
		else
			table.insert(slot2, slot8)
		end
	end

	return slot2, slot3
end

slot0_0.IsSkinExperienceItem = function(slot0)
	local slot1, slot2
	slot1 = nil

	if not isa(slot0, Drop) then
		slot0 = Drop.New(slot0)
	end

	slot2 = slot0:getConfigTable()
	slot1 = slot2

	return slot1 and slot1.usage == ItemUsage.USAGE_SKIN_EXP
end

slot0_0.ExistSkinExperienceItem = function(slot0, slot1)
	return _.any(slot1, function (slot0)
		return slot0_0.IsSkinExperienceItem(slot0)
	end)
end

return slot0_0
