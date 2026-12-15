local slot0_0
slot0_0 = class("MiniGameGoodsCard", import(".BaseGoodsCard"))

slot0_0.Ctor = function(slot0_1, slot1)
	slot0_0.super.Ctor(slot0_1, slot1)
	setActive(slot0_1.selloutTag, true)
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
		setScrollText(slot0.levelTagText, tostring(slot2))
		setActive(slot0.levelTag, true)
		setActive(slot0.selloutTag, false)

		slot0.maskTip = i18n("charge_level_limit")
	end
end

slot0_0.update = function(slot0_1, slot1)
	local slot3, slot5, slot6
	slot0_1.goodsVO = slot1

	setActive(slot0_1.mask, not slot0_1.goodsVO:CanPurchase())
	setActive(slot0_1.stars, false)

	slot3 = slot1:getDropInfo()

	updateDrop(slot0_1.itemTF, slot3)
	setScrollText(slot0_1.nameTxt, slot3:getConfig("name") or "")

	slot5 = ""
	slot6 = slot1:getConfig("price")

	setText(slot0_1.limitCountLabelTF, i18n("activity_shop_exchange_count") .. slot1:GetMaxCnt() .. "/" .. slot1:getConfig("goods_purchase_limit"))
	setActive(slot0_1.limitCountLabelTF, true)
	setActive(slot0_1.discountTF, false)
	setText(slot0_1.countTF, math.ceil(slot6))
	GetSpriteFromAtlasAsync("ui/ShopsUI_atlas", "minigameRes", function (slot0)
		slot0_1.resIconTF:GetComponent(typeof(Image)).sprite = slot0
	end)
	setActive(slot0_1.groupLocked, slot0_1.itemTF:Find("group_locked").gameObject.activeSelf)
end

slot0_0.OnDispose = function(slot0)
	slot0.goodsVO = nil
end

return slot0_0
