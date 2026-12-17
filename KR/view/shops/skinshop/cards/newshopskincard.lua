local slot0_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0
slot0_0 = class("NewShopSkinCard")

slot0_0.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = tf(slot1)
	slot0._content = slot0._tf:Find("frame/content")
	slot0._icon = slot0._tf:Find("frame/content/main/bg/mask/icon"):GetComponent(typeof(Image))
	slot0._priceTF = slot0._tf:Find("frame/content/main/bg/price")

	setActive(slot0._priceTF, false)

	slot0._priceIcon = slot0._priceTF:Find("gem"):GetComponent(typeof(Image))
	slot0._priceTxt = slot0._priceTF:Find("gem/Text"):GetComponent(typeof(Text))
	slot0._opriceTxt = slot0._priceTF:Find("originalprice"):GetComponent(typeof(Text))
	slot0.tagImg = slot0._tf:Find("frame/content/top/tag_activity"):GetComponent(typeof(Image))
	slot0.discountTag = slot0._tf:Find("frame/content/top/tag_discount")
	slot0.discountTagOffTxt = slot0.discountTag:Find("Text"):GetComponent(typeof(Text))
	slot0.isSelected = false
	slot0.probability = slot0._tf:Find("frame/content/top/tag_probability")

	setActive(slot0.probability, false)
end

slot5_0 = 5
slot6_0 = 6
slot7_0 = -2
slot8_0 = -3
slot9_0 = -4
slot10_0 = {
	[302053.0] = 39
}
slot11_0 = {
	{
		"rexiao",
		"hot_sells"
	},
	{
		"xinpin",
		"xinpin"
	},
	{
		"tuijian",
		"tujian"
	},
	{
		"huodong",
		"huodong"
	},
	[slot5_0] = {
		"",
		""
	},
	[slot6_0] = {
		"fanchang_2",
		""
	},
	[slot7_0] = {
		"",
		""
	},
	[slot8_0] = {
		"yigoumai",
		"clothing"
	},
	[slot9_0] = {
		"",
		"clothing"
	}
}

slot0_0.GetTagId = function(slot0, slot1)
	local slot2, slot3
	slot2 = slot0.buyCount == 0

	if slot1 and slot2 then
		return slot6_0
	end

	if slot0:getConfig("genre") == ShopArgs.SkinShopTimeLimit then
		return slot7_0
	end

	if not slot2 then
		return slot8_0
	end

	slot3 = slot0:getConfig("tag")

	if slot0:isShopDiscount() then
		return slot5_0
	elseif (slot0:isDisCount() or slot3 == slot5_0) and not slot0:IsItemDiscountType() then
		return slot5_0
	elseif slot11_0[slot3] then
		return slot3
	else
		return slot9_0
	end
end

slot0_0.Update = function(slot0_1, slot1, slot2, slot3, slot4)
	local slot5, slot6, slot8, slot9, slot10, slot11, slot12, slot13, slot15, slot16, slot17, slot18
	slot0_1.commodity = slot1
	slot0_1.isReturn = slot3
	slot5 = slot1:getSkinId()
	slot6 = pg.ship_skin_template
	slot0_1.shipSkinConfig = slot6[slot5]
	slot0_1._icon.sprite = nil

	LoadSpriteAsync("shipYardIcon/" .. slot6[slot5].prefab, "", function (slot0)
		if not IsNil(slot0_1._icon) then
			slot0_1._icon.sprite = slot0
		end
	end)

	slot8 = false
	slot9 = false
	slot10 = slot0_1.commodity.type == Goods.TYPE_SKIN

	if slot10 then
		slot11 = slot1:getConfig("resource_type")

		LoadSpriteAsync(Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = slot11
		}):getIcon(), "", function (slot0)
			if IsNil(slot0_1._priceIcon) then
				return
			end

			slot0_1._priceIcon.sprite = slot0
		end)

		slot12 = slot1:getConfig("resource_num")
		slot0_1._priceTxt.text, slot15 = slot1:GetPrice()
		slot0_1._opriceTxt.text = slot12

		setActive(go(slot0_1._opriceTxt), slot1:isDisCount() and slot15 > 0)

		slot16 = slot0_0.GetTagId(slot1, slot3)

		if slot16 == slot5_0 then
			slot8 = true
			slot0_1.discountTagOffTxt.text = string.format("%0.2f", slot15) .. "%"
		elseif slot16 == slot7_0 then
			slot9 = true
		else
			slot17 = slot11_0[slot16][1]
			slot18 = slot11_0[slot16][2]
			slot0_1.tagImg.enabled = slot17 and slot17 ~= ""

			if slot0_1.tagImg.enabled then
				slot0_1.tagImg.sprite = LoadSprite("ui/SkinShopUI_atlas", "tag_" .. slot17)
			end
		end
	end

	slot13 = slot10 and not slot8 and not slot9

	setActive(slot0_1.tagImg.gameObject, slot13)
	setActive(slot0_1.discountTag, slot10 and slot8)
	setAnchoredPosition(slot0_1._icon.gameObject, {
		y = slot10_0[slot5] or 0
	})
	slot0_1:UpdateSelected(slot2)

	if slot4 then
		setActive(slot0_1.probability, true)
		setText(slot0_1.probability:Find("Text"), " " .. string.format("%0.1f", (slot4 or 0) / 100) .. "%")
	end
end

slot0_0.UpdateSelected = function(slot0, slot1)
	local slot6
	if slot0.isSelected ~= slot1 then
		slot0.isSelected = slot1
		slot6 = slot1 and -7.8 or -61
		slot0._content.localPosition = Vector3(0, slot6, 0)

		setActive(slot0._priceTF, slot1 and slot0.commodity.type == Goods.TYPE_SKIN)
	end
end

slot0_0.Dispose = function(slot0)
	slot0:UpdateSelected(false)

	slot0._go = nil
	slot0._tf = nil
end

return slot0_0
