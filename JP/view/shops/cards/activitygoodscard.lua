local slot0_0
slot0_0 = class("ActivityGoodsCard", import(".BaseGoodsCard"))
slot0_0.Color = {}
slot0_0.DefaultColor = {
	0.8745098039215686,
	0.9294117647058824,
	1
}

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.limitTimeSellTF = findTF(slot0.tf, "limit_time_sell")

	setActive(slot0.limitTimeSellTF, false)

	slot0.limitPassTag = slot0.tf:Find("mask/tag/pass_tag")
end

slot0_0.update = function(slot0, slot1, slot2, slot3, slot4)
	if slot1:Selectable() then
		slot0:updateSelectable(slot1, slot2, slot3, slot4)
	else
		slot0:updateSingle(slot1, slot2, slot3, slot4)
	end
end

slot0_0.updateSingle = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot7, slot8, slot9, slot10, slot8_1
	slot0_1.goodsVO = slot1
	slot5 = slot0_1.goodsVO
	slot6 = slot5
	slot5 = slot5.CheckCntLimit(slot6)
	slot6 = slot5 and not slot0_1.goodsVO:CheckArgLimit()
	slot7 = false

	setActive(slot0_1.mask, not slot5 or slot6)
	setActive(slot0_1.selloutTag, false)

	if slot0_1.limitPassTag then
		setActive(slot0_1.limitPassTag, false)
	end

	setActive(slot0_1.unexchangeTag, false)
	removeOnButton(slot0_1.mask)

	if slot6 then
		local slot10_1
		slot8, slot9, slot10_1 = slot0_1.goodsVO:CheckArgLimit()

		if slot9 == "pass" then
			setActive(slot0_1.limitPassTag, true)
			setScrollText(findTF(slot0_1.limitPassTag, "TextGo/Text"), i18n("eventshop_unlock_info", slot10_1))
			onButton(slot0_1, slot0_1.mask, function ()
				pg.TipsMgr.GetInstance():ShowTips(i18n("eventshop_unlock_hint", slot10_1))
			end, SFX_PANEL)
		else
			setScrollText(slot0_1.unexchangeTag:Find("TextGo/Text"), slot10_1)

			slot7 = true
		end
	end

	if not slot5 then
		setActive(slot0_1.selloutTag, true)
	elseif slot7 then
		setActive(slot0_1.unexchangeTag, true)
	end

	slot8_1 = slot1:getDropInfo()

	updateDrop(slot0_1.itemTF, slot8_1)
	setActive(slot0_1.limitTimeSellTF, false)

	if slot5 then
		local slot11_1
		slot9, slot10, slot11_1 = slot0_1.goodsVO:CheckTimeLimit()

		setActive(slot0_1.limitTimeSellTF, slot9 and slot10)

		if slot9 and not slot10 then
			setActive(slot0_1.mask, true)
			setActive(slot0_1.sellEndTag, true)
			removeOnButton(slot0_1.mask)
			onButton(slot0_1, slot0_1.mask, function ()
				if slot11_1 then
					pg.TipsMgr.GetInstance():ShowTips(i18n("tip_build_ticket_exchange_expired", slot8_1:getName()))
				end
			end, SFX_PANEL)
		end
	end

	GetSpriteFromAtlasAsync(Drop.New({
		type = slot1:getConfig("resource_category"),
		id = slot1:getConfig("resource_type")
	}):getIcon(), "", function (slot0)
		slot0_1.resIconTF.sprite = slot0
	end)
	setText(slot0_1.countTF, slot1:getConfig("resource_num"))
	setScrollText(slot0_1.nameTxt, slot8_1:getName() or "??")

	slot10 = slot1:getConfig("num_limit")

	if slot10 == 0 then
		setText(slot0_1.limitCountLabelTF, i18n("common_no_limit"))
	else
		setText(slot0_1.limitCountLabelTF, i18n("activity_shop_exchange_count") .. math.max(slot1:GetPurchasableCnt(), 0) .. "/" .. slot10)
	end

	setActive(slot0_1.limitCountLabelTF, true)
	setActive(slot0_1.groupLocked, slot0_1.itemTF:Find("group_locked").gameObject.activeSelf)
end

slot0_0.updateSelectable = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot7
	slot0_1.goodsVO = slot1
	slot5 = Drop.New({
		count = 1,
		type = DROP_TYPE_ITEM,
		id = slot1:getConfig("commodity_id_list_show")
	})

	updateDrop(slot0_1.itemTF, slot5)
	setActive(slot0_1.mask, false)
	setActive(slot0_1.selloutTag, false)

	if slot0_1.limitPassTag then
		setActive(slot0_1.limitPassTag, false)
	end

	removeOnButton(slot0_1.mask)
	setActive(slot0_1.limitTimeSellTF, false)
	GetSpriteFromAtlasAsync(Drop.New({
		type = slot1:getConfig("resource_category"),
		id = slot1:getConfig("resource_type")
	}):getIcon(), "", function (slot0)
		slot0_1.resIconTF.sprite = slot0
	end)
	setText(slot0_1.countTF, slot1:getConfig("resource_num"))
	setScrollText(slot0_1.nameTxt, slot5:getName() or "??")

	slot7 = slot1:getConfig("num_limit")

	if slot7 == 0 then
		setText(slot0_1.limitCountLabelTF, i18n("common_no_limit"))
	else
		setText(slot0_1.limitCountLabelTF, i18n("activity_shop_exchange_count") .. math.max(slot1:GetPurchasableCnt(), 0) .. "/" .. slot7)
	end

	setActive(slot0_1.groupLocked, slot0_1.itemTF:Find("group_locked").gameObject.activeSelf)
end

slot0_0.setAsLastSibling = function(slot0)
	slot0.tf:SetAsLastSibling()
end

slot0_0.StaticUpdate = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot12, slot15, slot18
	slot4 = tf(slot0)
	slot5 = findTF(slot4, "itemBg/item")
	slot6 = findTF(slot4, "name_mask/name")
	slot7 = findTF(slot4, "consume/contain/icon"):GetComponent(typeof(Image))
	slot8 = slot4:Find("mask")
	slot9 = slot4:Find("mask/tag/sellout_tag")
	slot10 = findTF(slot4, "consume/contain/Text"):GetComponent(typeof(Text))

	setActive(findTF(slot4, "discount"), false)

	slot12 = findTF(slot4, "count_contain/label"):GetComponent(typeof(Text))
	slot13, slot14 = slot1:canPurchase()

	setActive(slot8, not slot13)
	setActive(slot9, not slot13)

	slot15 = slot1:getDropInfo()

	updateDrop(slot5, slot15)

	slot10.text = slot1:getConfig("resource_num")

	setScrollText(slot6, slot15:getConfig("name") or "??")
	GetImageSpriteFromAtlasAsync(Drop.New({
		type = slot1:getConfig("resource_category"),
		id = slot1:getConfig("resource_type")
	}):getIcon(), "", slot7)

	if slot1:getConfig("num_limit") == 0 then
		setText(slot12, i18n("common_no_limit"))
	else
		slot18 = slot1:getConfig("num_limit")

		if slot15.type == DROP_TYPE_SKIN and not slot13 then
			setText(slot12, i18n("activity_shop_exchange_count") .. "0/" .. slot18)
		else
			setText(slot12, i18n("activity_shop_exchange_count") .. slot18 - slot1.buyCount .. "/" .. slot18)
		end
	end

	if slot1:getConfig("num_limit") >= 99 then
		setText(slot12, i18n("shop_label_unlimt_cnt"))
	end

	setActive(findTF(slot4, "group_locked"), slot5:Find("group_locked").gameObject.activeSelf)
end

slot0_0.OnDispose = function(slot0)
	slot0.goodsVO = nil
end

return slot0_0
