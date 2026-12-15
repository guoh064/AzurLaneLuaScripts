local slot0_0
slot0_0 = class("GuildShopPurchasePanel", import("...base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "GuildShopPurchaseMsgUI"
end

slot0_0.OnLoaded = function(slot0)
	slot0.list = UIItemList.New(slot0._tf:Find("got/bottom/scroll/list"), slot0._tf:Find("got/bottom/scroll/list/tpl"))
	slot0.confirmBtn = slot0._tf:Find("confirm")
	slot0.descTxt = slot0._tf:Find("got/top/desc"):GetComponent(typeof(Text))
	slot0.exchagneCnt = slot0._tf:Find("got/top/exchange/Text"):GetComponent(typeof(Text))
	slot0.consumeCnt = slot0._tf:Find("confirm/consume/Text"):GetComponent(typeof(Text))
	slot0.title = slot0._tf:Find("got/top/title")

	setText(slot0._tf:Find("got/top/exchange/label"), i18n("guild_shop_label_2"))
	setText(slot0._tf:Find("confirm/Text"), i18n("guild_shop_label_3"))
	setText(slot0._tf:Find("confirm/consume/label"), i18n("guild_shop_label_4"))

	slot0.resIcon = slot0._tf:Find("confirm/consume/icon")

	slot0:Hide()
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if #slot0_1.selectedList == 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("guild_shop_must_select_goods"))

			return
		end

		slot0_1:OnConfirm()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.OnConfirm = function(slot0)
	slot0:emit(NewShopMainMediator.ON_GUILD_SHOPPING, slot0.data.id, slot0.selectedList)
end

slot0_0.Show = function(slot0, slot1)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.data = slot1
	slot0.maxCnt = slot1.count
	slot0.selectedList = {}

	slot0:InitList()
	slot0:UpdateValue()

	if slot1.type == 4 then
		setText(slot0.title, i18n("guild_shop_label_5"))
	else
		setText(slot0.title, i18n("guild_shop_label_1"))
	end

	slot0.descTxt.text = ""
end

slot0_0.UpdateValue = function(slot0)
	local slot1
	slot1 = slot0.maxCnt - #slot0.selectedList
	slot0.exchagneCnt.text = (slot1 > 0 and "<color=#92FC63FF>" .. slot1 .. "</color>/" or "<color=#FF5C5CFF>" .. slot1 .. "</color>/") .. slot0.maxCnt

	setActive(slot0._tf:Find("got/top/exchange"), slot0.maxCnt ~= 0)

	slot0.consumeCnt.text = slot0.data.price * #slot0.selectedList
end

slot0_0.InitList = function(slot0_1)
	local slot1_1
	slot1_1 = slot0_1.data
	slot0_1.displays = slot1_1.displays

	slot0_1.list:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:UpdateItem(slot1_1, slot0_1.displays[slot1 + 1], slot2)
		end
	end)
	slot0_1.list:align(#slot0_1.displays)
end

slot0_0.UpdateItem = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot6, slot8_1, slot9_1
	slot4 = slot1.type
	slot6 = slot3_1:Find("item/bg")

	updateDrop(slot6, {
		type = slot4,
		id = slot2_1,
		count = slot1.num
	})
	slot3_1:Find("name_bg/Text"):GetComponent("ScrollText"):SetText(Drop.New({
		type = slot4,
		id = slot2_1
	}):getConfig("name"))

	slot8_1 = slot3_1:Find("cnt/Text"):GetComponent(typeof(Text))

	slot9_1 = function()
		local slot0
		slot0 = 0

		for slot4, slot5 in ipairs(slot0_1.selectedList) do
			if slot5 == slot2_1 then
				slot0 = slot0 + 1
			end
		end

		slot8_1.text = slot0
	end

	onButton(slot0_1, slot3_1, function ()
		slot0_1:ClickItem(slot3_1, slot2_1)
	end, SFX_PANEL)
	pressPersistTrigger(slot3_1:Find("cnt/minus"), 0.5, function ()
		slot0_1:PressMinusBtn(slot3_1, slot2_1)
		slot9_1()
	end, nil, true, true, 0.1, SFX_PANEL)
	pressPersistTrigger(slot3_1:Find("cnt/add"), 0.5, function ()
		slot0_1:PressAddBtn(slot3_1, slot2_1)
		slot9_1()
	end, nil, true, true, 0.1, SFX_PANEL)
	setActive(slot3_1:Find("mask"), false)
	slot9_1()
end

slot0_0.ClearZeroItem = function(slot0_1, slot1_1)
	local slot2
	slot2 = slot0_1.list

	slot2:each(function (slot0, slot1)
		local slot2
		slot2 = slot0_1.displays[slot0 + 1]

		if slot1_1 ~= slot1 and not table.contains(slot0_1.selectedList, slot2) then
			setActive(slot1:Find("cnt"), false)
			setActive(slot1:Find("selected"), false)
		end
	end)
end

slot0_0.ClickItem = function(slot0, slot1, slot2)
	slot0:ClearZeroItem(slot1)
	setActive(slot1:Find("cnt"), true)
	setActive(slot1:Find("selected"), true)
end

slot0_0.PressMinusBtn = function(slot0, slot1, slot2)
	if #slot0.selectedList == 0 then
		return
	end

	for slot6, slot7 in ipairs(slot0.selectedList) do
		if slot7 == slot2 then
			table.remove(slot0.selectedList, slot6)

			break
		end
	end

	slot0:UpdateValue()
end

slot0_0.PressAddBtn = function(slot0, slot1, slot2)
	if #slot0.selectedList == slot0.maxCnt and slot0.maxCnt ~= 0 then
		return
	end

	table.insert(slot0.selectedList, slot2)
	slot0:UpdateValue()
end

slot0_0.Hide = function(slot0)
	local slot1
	if slot0:isShowing() then
		pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf, slot0._parentTf)
	end

	slot1 = slot0.list

	slot1:each(function (slot0, slot1)
		setActive(slot1:Find("cnt"), false)
		setActive(slot1:Find("selected"), false)
	end)
	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
