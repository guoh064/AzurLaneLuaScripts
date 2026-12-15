local slot0_0
slot0_0 = class("CommanderQuicklyToolPage", import("..base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CommanderQuicklyToolPage"
end

slot0_0.OnLoaded = function(slot0)
	slot0.closeBtn = slot0._tf:Find("frame/close_btn")
	slot0.cancelBtn = slot0._tf:Find("frame/cancel_btn")
	slot0.confirmBtn = slot0._tf:Find("frame/confirm_btn")
	slot0.addBtn = slot0._tf:Find("frame/content/count/add")
	slot0.reduceBtn = slot0._tf:Find("frame/content/count/reduce")
	slot0.valueTxt = slot0._tf:Find("frame/content/count/Text"):GetComponent(typeof(Text))
	slot0.time1Txt = slot0._tf:Find("frame/content/time/Text"):GetComponent(typeof(Text))
	slot0.maxTxt = slot0._tf:Find("frame/total/Text"):GetComponent(typeof(Text))

	setText(slot0._tf:Find("frame/content/label1"), i18n("commander_box_quickly_tool_tip_1"))
	setText(slot0._tf:Find("frame/content/label2"), i18n("commander_box_quickly_tool_tip_2"))
	setText(slot0._tf:Find("frame/content/time/label"), i18n("commander_box_quickly_tool_tip_3"))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.closeBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.cancelBtn, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.addBtn, function ()
		if slot0_1.maxCnt == 0 then
			return
		end

		slot0_1:UpdateValue(math.min(slot0_1.value + 1, slot0_1.maxCnt))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.reduceBtn, function ()
		if slot0_1.value <= 1 then
			return
		end

		slot0_1:UpdateValue(math.max(1, slot0_1.value - 1))
	end, SFX_PANEL)
	onButton(slot0_1, slot0_1.confirmBtn, function ()
		local slot0
		if slot0_1.value <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("cat_accelfrate_notenough"))

			return
		end

		if slot0_1.maxCnt < slot0_1.value then
			return
		end

		slot0 = slot0_1:CalcMaxUsageCnt()

		if slot0 <= 0 then
			pg.TipsMgr.GetInstance():ShowTips(i18n("commander_box_was_finished"))

			return
		end

		if slot0 < slot0_1.value then
			slot0_1:UpdateValue(slot0)
			pg.TipsMgr.GetInstance():ShowTips(i18n("comander_tool_cnt_is_reclac"))

			return
		end

		slot0_1:emit(CommanderCatMediator.USE_QUICKLY_TOOL, slot0_1.itemId, slot0_1.value, slot0_1.boxId)
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0, slot1, slot2)
	local slot3
	setParent(slot0._tf, pg.UIMgr.GetInstance().OverlayMain)
	slot0_0.super.Show(slot0)

	slot0.itemId = slot2
	slot0.boxId = slot1
	slot0.cost = Item.getConfigData(slot0.itemId).usage_arg[1]
	slot0.costM = slot0.cost / 60
	slot3 = getProxy(BagProxy):getItemCountById(slot2)
	slot0.maxCnt = math.min(slot0:CalcMaxUsageCnt(), slot3)
	slot0.maxTxt.text = slot3

	slot0:UpdateValue(slot0.maxCnt)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	setParent(slot0._tf, slot0._parentTf)
end

slot0_0.UpdateValue = function(slot0, slot1)
	slot0.value = slot1
	slot0.valueTxt.text = slot1

	slot0:AddTimer(getProxy(CommanderProxy):getBoxById(slot0.boxId):getFinishTime() - slot0.costM * slot1 * 60)
end

slot0_0.CalcMaxUsageCnt = function(slot0)
	local slot4
	slot4 = getProxy(CommanderProxy):getBoxById(slot0.boxId):getFinishTime() - pg.TimeMgr.GetInstance():GetServerTime()

	if slot4 > 0 then
		return math.ceil(slot4 / slot0.cost)
	else
		return 0
	end
end

slot0_0.AddTimer = function(slot0_1, slot1_1)
	slot0_1:RemoveTimer()

	slot0_1.timer = Timer.New(function ()
		local slot1
		slot1 = slot1_1 - pg.TimeMgr.GetInstance():GetServerTime()

		if slot1 <= 0 then
			slot0_1:RemoveTimer()

			slot0_1.time1Txt.text = "00:00:00"
		else
			slot0_1.time1Txt.text = pg.TimeMgr.GetInstance():DescCDTime(slot1)
		end
	end, 1, -1)

	slot0_1.timer:Start()
	slot0_1.timer.func()
end

slot0_0.RemoveTimer = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	slot0:RemoveTimer()
end

slot0_0.OnDestroy = function(slot0)
	slot0:RemoveTimer()
end

return slot0_0
