local slot0_0
slot0_0 = class("HelenaUrExchangeRePage", import("view.activity.CorePage.CoreURExchangeTemplatePage"))

slot0_0.Ctor = function(slot0, slot1, slot2, slot3)
	slot0_0.super.Ctor(slot0, slot1, slot2, slot3)
	ActivityRemasterUtil.AdapterCoreScene(slot0, slot1, slot2, slot3)
end

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)

	slot0._btnExchange = slot0._tf:Find("AD/btn_exchange_on")
	slot0._btnExchange_off = slot0._tf:Find("AD/btn_exchange_off")
	slot0._msgBoxBtnCancel = slot0._msgBox:Find("msg_box/btn_cancel")
	slot0._msgBoxBtnConfirm = slot0._msgBox:Find("msg_box/btn_confirm")
	slot0._msgBoxLabel = slot0._msgBox:Find("msg_box/label/text_cn")
	slot0._msgBoxItem = slot0._msgBox:Find("msg_box/item/IconTpl")
	slot0._msgBoxItemName = slot0._msgBox:Find("msg_box/item/name")
	slot0._msgBoxItemDesc = slot0._msgBox:Find("msg_box/item/desc")
end

slot0_0.OnFirstFlush = function(slot0_1)
	slot0_0.super.OnFirstFlush(slot0_1)
	onButton(slot0_1, slot0_1._btnExchange, function ()
		local slot0
		slot0 = Drop.Create({
			slot0_1.curGoods.commodity_type,
			slot0_1.curGoods.commodity_id,
			1
		})

		updateDrop(slot0_1._msgBoxItem, slot0)
		setText(slot0_1._msgBoxItemName, slot0:getName())
		setText(slot0_1._msgBoxItemDesc, slot0.desc)
		pg.UIMgr.GetInstance():BlurPanel(slot0_1._msgBox)
		setActive(slot0_1._msgBox, true)

		slot0_1.isMsgBoxShow = true
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1._btnExchange_off, function ()
		setActive(slot0_1._ptTip, true)

		slot0_1.leantween = LeanTween.delayedCall(1, System.Action(function ()
			setActive(slot0_1._ptTip, false)
		end)).uniqueId
	end, SFX_PANEL)
end

slot0_0.OnUpdateFlush = function(slot0)
	slot0:UpdateTime()
	slot0:UpdateExchangeStatus()
	slot0.uilist:align(#slot0.taskConfig)
	slot0:UpdatePtCount()
	setActive(slot0._btnExchange:Find("red"), slot0.canExchange)
	setActive(slot0._btnExchange, slot0.canExchange)
	setActive(slot0._btnExchange_off, not slot0.canExchange)
end

slot0_0.UpdateTime = function(slot0)
	ActivityRemasterUtil.UpdateTime(slot0)
end

return slot0_0
