local slot0_0
slot0_0 = class("MailRewardWindow", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MailRewardMsgboxUI"
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf:Find("bg"), function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.closeBtn = slot0_1._tf:Find("adapt/window/top/btnBack")

	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot0_1.cancelButton = slot0_1._tf:Find("adapt/window/button_container/btn_not")
	slot0_1.confirmButton = slot0_1._tf:Find("adapt/window/button_container/btn_ok")
	slot0_1._window = slot0_1._tf:Find("adapt/window")
	slot0_1.item_panel = slot0_1._window:Find("item_panel")
	slot0_1.reward_gold = slot0_1.item_panel:Find("parentAdpter/textAdpter/reward_gold")
	slot0_1.reward_goldText = slot0_1.reward_gold:Find("gold_text")
	slot0_1.reward_oil = slot0_1.item_panel:Find("parentAdpter/textAdpter/reward_oil")
	slot0_1.reward_oilText = slot0_1.reward_oil:Find("oil_text")
	slot0_1._itemListItemContainer = slot0_1.item_panel:Find("parentAdpter/rewardAdpter/list")
	slot0_1._itemListItemTpl = slot0_1.item_panel:Find("parentAdpter/rewardAdpter/item")
	slot0_1.titleTips = slot0_1._window:Find("top/bg/infomation/title")

	setText(slot0_1.reward_goldText, i18n("mail_storeroom_max_4"))
	setText(slot0_1.reward_oilText, i18n("mail_storeroom_max_3"))
	setText(slot0_1.titleTips, i18n("mail_boxtitle_information"))
	setText(slot0_1.item_panel:Find("parentAdpter/rewardAdpter/Text"), i18n("mail_storeroom_collect"))
	setText(slot0_1.cancelButton:Find("Text"), i18n("mail_box_cancel"))
	setText(slot0_1.confirmButton:Find("Text"), i18n("mail_box_confirm"))
end

slot0_0.Show = function(slot0_1, slot1_1)
	local slot2, slot3, slot4, slot6, slot8, slot9, slot5_1
	slot0_0.super.Show(slot0_1)
	pg.UIMgr.GetInstance():BlurPanel(slot0_1._tf)
	onButton(slot0_1, slot0_1.cancelButton, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmButton, function ()
		slot0_1:Hide()

		if slot1_1.onYes then
			slot1_1.onYes()
		end
	end, SFX_PANEL)

	slot2 = getProxy(PlayerProxy):getData()
	slot3 = false
	slot4 = false
	slot5_1 = {}

	if slot1_1.content.oil > 0 then
		table.insert(slot5_1, Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResOil,
			count = slot1_1.content.oil
		}))

		slot4 = slot2:getLevelMaxOil() <= slot2:getResource(PlayerConst.ResOil) + slot1_1.content.oil
	end

	if slot1_1.content.gold > 0 then
		table.insert(slot5_1, Drop.New({
			type = DROP_TYPE_RESOURCE,
			id = PlayerConst.ResGold,
			count = slot1_1.content.gold
		}))

		slot3 = slot2:getLevelMaxGold() <= slot2:getResource(PlayerConst.ResGold) + slot1_1.content.gold
	end

	setActive(slot0_1.reward_oil, slot4)
	setActive(slot0_1.reward_gold, slot3)

	slot6 = slot3 or slot4

	setActive(slot0_1.item_panel:Find("parentAdpter/textAdpter"), slot6)
	UIItemList.StaticAlign(slot0_1._itemListItemContainer, slot0_1._itemListItemTpl, #slot5_1, function (slot0, slot1, slot2)
		slot1 = slot1 + 1

		if slot0 == UIItemList.EventUpdate then
			updateDrop(slot2:Find("IconTpl"), slot5_1[slot1])
		end
	end)

	slot8 = slot0_1.item_panel:Find("parentAdpter"):GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))
	slot9 = UnityEngine.RectOffset.New()
	slot9.bottom = 0
	slot9.left = 0
	slot9.right = 0
	slot9.top = slot6 and 17 or 32
	slot8.padding = slot9

	Canvas.ForceUpdateCanvases()
end

slot0_0.Hide = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	if slot0:isShowing() then
		slot0:Hide()
	end
end

return slot0_0
