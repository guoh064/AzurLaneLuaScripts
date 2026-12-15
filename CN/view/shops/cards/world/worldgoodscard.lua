local slot0_0
slot0_0 = class("WorldGoodsCard", import(".BaseOldGoodsCard"))

slot0_0.Ctor = function(slot0_1, slot1)
	local slot2
	slot0_0.super.Ctor(slot0_1, slot1)

	slot0_1.go = slot1
	slot0_1.tr = tf(slot1)
	slot2 = slot0_1.tr
	slot0_1.mask = slot2:Find("mask")
	slot2 = slot0_1.tr
	slot0_1.selloutTag = slot2:Find("mask/tag/sellout_tag")

	setText(slot0_1.selloutTag, i18n("common_sale_out"))

	slot2 = slot0_1.tr
	slot0_1.levelTag = slot2:Find("mask/tag/level_tag")

	setText(slot0_1.levelTag, i18n("shop_charge_level_limit"))

	slot2 = slot0_1.tr
	slot0_1.levelTagText = slot2:Find("mask/tag/level_tag/Text")
	slot2 = slot0_1.tr
	slot0_1.stars = slot2:Find("item/icon_bg/stars")
	slot0_1.itemTF = findTF(slot0_1.tr, "item")
	slot0_1.nameTxt = findTF(slot0_1.tr, "item/name_mask/name")
	slot0_1.discountTF = findTF(slot0_1.tr, "item/discount")
	slot2 = findTF(slot0_1.discountTF, "Text")
	slot0_1.discountTextTF = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0_1.tr, "item/consume/contain/Text")
	slot0_1.countTF = slot2:GetComponent(typeof(Text))
	slot2 = findTF(slot0_1.tr, "item/consume/contain/icon")
	slot0_1.resIconTF = slot2:GetComponent(typeof(Image))
	slot2 = slot0_1.itemTF
	slot2 = slot2:Find("icon_bg/icon")
	slot0_1.itemIconTF = slot2:GetComponent(typeof(Image))
	slot2 = slot0_1.itemTF
	slot2 = slot2:Find("icon_bg/count")
	slot0_1.itemCountTF = slot2:GetComponent(typeof(Text))
	slot0_1.maskTip = i18n("buy_countLimit")

	onButton(slot0_1, slot0_1.mask, function ()
		pg.TipsMgr.GetInstance():ShowTips(slot0_1.maskTip)
	end, SFX_PANEL)
end

slot0_0.setGroupMask = function(slot0, slot1)
	local slot2
	slot2 = slot0.goodsVO:getConfig("group_limit")
	slot3 = slot2 > 0 and slot2 <= slot1

	if isActive(slot0.mask) then
		return
	end

	setActive(slot0.mask, slot3)

	if slot2 > 0 and slot2 <= slot1 then
		setActive(slot0.selloutTag, true)
		setActive(slot0.levelTag, false)
	end
end

slot0_0.setLevelMask = function(slot0, slot1)
	slot2 = slot0.goodsVO:getLevelLimit(slot1)
	slot3 = slot0.goodsVO:isLevelLimit(slot1)

	if isActive(slot0.mask) then
		return
	end

	setActive(slot0.mask, slot3)

	if slot3 then
		setText(slot0.levelTagText, tostring(slot2))
		setActive(slot0.levelTag, true)
		setActive(slot0.selloutTag, false)

		slot0.maskTip = i18n("charge_level_limit")
	end
end

slot0_0.update = function(slot0, slot1)
	local slot6
	slot0.goodsVO = slot1
	slot2 = slot0.goodsVO:canPurchase()

	setActive(slot0.mask, not slot2)
	setActive(slot0.selloutTag, not slot2)
	setActive(slot0.stars, false)

	slot3 = slot1:getDropInfo()

	updateDrop(slot0.itemTF, slot3)
	setText(slot0.nameTxt, shortenString(slot3:getConfig("name") or "", 6))

	slot5 = ""
	slot6 = slot1:getConfig("resource_num")

	if slot1:getConfig("genre") == ShopArgs.ShoppingStreetLimit then
		slot5 = 100 - slot1.discount .. "%OFF"
		slot6 = slot6 * slot1.discount / 100
	end

	setActive(slot0.discountTF, false)

	slot0.discountTF = slot1.activityDiscount and findTF(slot0.tr, "item/discount_activity") or findTF(slot0.tr, "item/discount")
	slot0.discountTextTF = findTF(slot0.discountTF, "Text"):GetComponent(typeof(Text))

	setActive(slot0.discountTF, slot1:hasDiscount())

	slot0.discountTextTF.text = slot5
	slot0.countTF.text = math.ceil(slot6)

	GetImageSpriteFromAtlasAsync(Drop.New({
		type = DROP_TYPE_RESOURCE,
		id = slot1:getConfig("resource_type")
	}):getIcon(), "", tf(slot0.resIconTF))
end

slot0_0.OnDispose = function(slot0)
	slot0.goodsVO = nil
end

return slot0_0
