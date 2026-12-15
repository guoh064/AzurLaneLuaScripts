slot0 = class("SkinDiscountItemExpireDisplayPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "SkinDicountItemExpiredUI"
end

slot0.OnLoaded = function(slot0)
	slot0.confirmBtn = slot0._tf:Find("confirm_btn")
	slot0.tipTxt = slot0._tf:Find("title/label"):GetComponent(typeof(Text))
	slot0.leftList = UIItemList.New(slot0._tf:Find("left/scrollrect/list"), slot0._tf:Find("left/scrollrect/list/tpl"))
	slot0.rightList = UIItemList.New(slot0._tf:Find("right/scrollrect/list"), slot0._tf:Find("left/scrollrect/list/tpl"))

	setText(slot0.tipTxt, i18n("skin_discount_item_tran_tip"))
end

slot0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0.Show = function(slot0, slot1)
	slot0:InitLeftList(slot1)
	slot0:InitRightList(slot1)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0.InitLeftList = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = getProxy(BagProxy)
	slot3_1 = _.map(slot1, function (slot0)
		local slot1
		slot1 = slot2_1:getItemCountById(slot0.id)

		return {
			DROP_TYPE_ITEM,
			slot0.id,
			slot1
		}
	end)

	slot0_1.leftList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot3_1[slot1 + 1], slot2)
		end
	end)
	slot0_1.leftList:align(#slot3_1)
end

slot0.InitRightList = function(slot0_1, slot1)
	local slot3_1
	slot3_1 = getProxy(BagProxy):GetSellingPrice(slot1)

	slot0_1.rightList:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot3_1[slot1 + 1], slot2)
		end
	end)
	slot0_1.rightList:align(#slot3_1)
end

slot0.UpdateItem = function(slot0, slot1, slot2)
	local slot3_1
	slot3_1 = Drop.Create(slot1)

	updateDrop(slot2, slot3_1)
	setScrollText(slot2:Find("name_bg/Text"), slot3_1:getName())
	onButton(slot0, slot2, function ()
		pg.m02:sendNotification(NewMainMediator.ON_DROP, slot3_1)
	end, SFX_PANEL)
end

slot0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, pg.UIMgr.GetInstance()._normalUIMain)
end

return slot0
