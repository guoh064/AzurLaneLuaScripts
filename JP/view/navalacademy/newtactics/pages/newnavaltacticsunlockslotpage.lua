local slot0_0
slot0_0 = class("NewNavalTacticsUnlockSlotPage", import("....base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "NewNavalTacticsUnlockSlotPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.contentTxt = slot0._tf:Find("content/Text"):GetComponent(typeof(Text))
	slot0.discountDateTxt = slot0._tf:Find("content/discountDate"):GetComponent(typeof(Text))
	slot0.discountTxt = slot0._tf:Find("content/discountInfo/Text"):GetComponent(typeof(Text))
	slot0.confirmBtn = slot0._tf:Find("content/confirm_btn")
	slot0.cancelBtn = slot0._tf:Find("content/cancel_btn")
	slot0.closeBtn = slot0._tf:Find("content/btnBack")

	setText(slot0.confirmBtn:Find("pic"), i18n("word_ok"))
	setText(slot0.cancelBtn:Find("pic"), i18n("word_cancel"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		if slot0_1.callback then
			slot0_1.callback()
		end

		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	local slot3
	slot0_0.super.Show(slot0)

	slot0.callback = slot2
	slot3 = CommonCommodity.New({
		id = slot1
	}, Goods.TYPE_SHOPSTREET)

	slot0:Flush(slot3)

	slot0.commodity = slot3
end

slot0_0.Flush = function(slot0, slot1)
	local slot2
	slot0:RemoveTimer()

	slot2 = slot1:isDisCount()

	if slot2 then
		slot0:UpdateDiscountView(slot1)
	else
		slot0.contentTxt.text = i18n("open_skill_pos", slot1:GetPrice())
	end

	setActive(slot0.discountDateTxt.gameObject, slot2)
	setActive(slot0.discountTxt.gameObject.transform.parent, slot2)
end

slot0_0.UpdateDiscountView = function(slot0_1, slot1)
	local slot2, slot3
	slot2, slot3 = slot1:GetPrice()

	slot0_1:AddTimer(slot1:GetDiscountEndTime())

	slot0_1.discountTxt.text = slot3 .. "%"
	slot0_1.contentTxt.text = i18n("open_skill_pos_discount", slot1:getConfig("resource_num"), slot2)

	onNextTick(function ()
		local slot0, slot1
		slot0 = slot0_1.contentTxt.gameObject.transform
		slot1 = slot0:GetChild(slot0.childCount - 1)

		if not IsNil(slot1) then
			setAnchoredPosition(slot1, {
				y = slot1.anchoredPosition.y + 15
			})
		end
	end)
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1.timer = Timer.New(function ()
		local slot1, slot2
		slot1 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 <= 0 then
			slot0_1.discountDateTxt.text = ""

			slot0_1:Flush(slot0_1.commodity)
		else
			slot2 = i18n("discount_time", slot0_1:WarpDateTip(slot1) .. i18n("word_date"))

			if slot2 ~= slot0_1.str then
				slot0_1.discountDateTxt.text = slot2
				slot0_1.str = slot2
			end
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.WarpDateTip = function(slot0, slot1)
	slot2 = ""

	return (slot1 < 86400 or math.floor(slot1 / 86400)) and (slot1 < 3600 or math.floor(slot1 / 3600)) and math.floor(slot1 / 60)
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0:RemoveTimer()
	slot0_0.super.Hide(slot0)

	slot0.callback = nil
	slot0.commodity = nil
end

slot0_0.OnDestroy = function(slot0)
	slot0:Hide()
end

return slot0_0
