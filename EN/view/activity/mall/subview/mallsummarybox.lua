local slot0_0
slot0_0 = class("MallSummaryBox", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "MallSummaryBox"
end

slot0_0.OnLoaded = function(slot0)
	setText(slot0.uiTitleText, i18n("mall_summary_title"))
	setText(slot0.uiTipText, i18n("word_click_to_close"))
	setText(slot0.uiIncomeHeaderText, i18n("mall_total_income_header"))
	setText(slot0.uiBalanceHeaderText, i18n("mall_balance_header"))
end

slot0_0.OnInit = function(slot0_1)
	local slot1, slot3
	onButton(slot0_1, slot0_1.uiCloseBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)

	slot3 = slot0_1.uiFloorsTF
	slot0_1.floorUIList = UIItemList.New(slot0_1.uiFloorsTF, slot3:Find("tpl"))
	slot1 = slot0_1.floorUIList

	slot1:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot1 + 1

			setText(slot2:Find("header"), i18n("mall_floor_income_header", slot3))
			setText(slot2:Find("value"), slot0_1.incomeList[slot3])
		end
	end)
end

slot0_0.Show = function(slot0)
	local slot6
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)

	slot0.activity = getProxy(ActivityProxy):getActivityByType(ActivityConst.ACTIVITY_TYPE_MALL)
	slot0.balance = slot0.activity:GetLastBalance()
	slot0.totalIncome = 0
	slot0.incomeList = {}

	for slot4, slot5 in ipairs(slot0.activity:GetFloorListAsc()) do
		if slot5:IsUnlock() then
			slot6 = slot5:GetLastIncome()
			slot0.totalIncome = slot0.totalIncome + slot6

			table.insert(slot0.incomeList, slot6)
		end
	end

	setText(slot0.uiIncomeValText, slot0.totalIncome)
	setText(slot0.uiBalanceValText, slot0.balance)
	slot0.floorUIList:align(#slot0.incomeList)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
