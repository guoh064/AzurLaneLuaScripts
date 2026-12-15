slot0 = class("WorldCruiseAwardPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "WorldCruiseAwardPage"
end

slot0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1 or getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_CRUSING)

	for slot5, slot6 in pairs(slot0.activity:GetCrusingInfo()) do
		slot0[slot5] = slot6
	end
end

slot0.OnLoaded = function(slot0_1)
	local slot1, slot3
	slot0_1:UpdateActivity()

	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame")
	slot0_1.nextAwardTF = slot1:Find("next")
	slot0_1.btnAll = slot1:Find("btns/btn_all")
	slot3 = slot0_1.btnAll

	setText(slot3:Find("Text"), i18n("cruise_btn_all"))

	slot0_1.btnPay = slot1:Find("btns/btn_pay")
	slot3 = slot0_1.btnPay

	setText(slot3:Find("Text"), i18n("cruise_btn_pay"))

	slot0_1.btnPayPrev = slot1:Find("btns/btn_pay_prev")
	slot3 = slot0_1.btnPayPrev

	setText(slot3:Find("Text"), i18n("cruise_btn_pay_prev"))

	slot0_1.scrollCom = GetComponent(slot1:Find("view/content"), "LScrollRect")

	slot0_1.scrollCom.onUpdateItem = function(slot0, slot1)
		slot0_1:UpdateAwardInfo(slot0, tf(slot1), slot0_1.awardList[slot0 + 1])
	end
end

slot0.OnInit = function(slot0_1)
	local slot1
	onButton(slot0_1, slot0_1.btnAll, function ()
		slot0_1:GetAllAward()
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnPay, function ()
		slot0_1.contextData.windowForCharge:ExecuteAction("ShowBuyWindow")
	end, SFX_CONFIRM)
	onButton(slot0_1, slot0_1.btnPayPrev, function ()
		slot0_1.contextData.prevChargePage:ExecuteAction("ShowBuyWindow")
	end, SFX_CONFIRM)

	slot1 = slot0_1.scrollCom.onValueChanged

	slot1:RemoveAllListeners()
	pg.DelegateInfo.Add(slot0_1, slot1)
	slot1:AddListener(function (slot0)
		slot0_1:UpdateNextAward(slot0.x)
	end)
end

slot0.Flush = function(slot0, slot1)
	slot0:Show()

	if slot1 then
		slot0:UpdateActivity(slot1)
	end

	slot0:UpdateBtnPayPrev()
	slot0.scrollCom:SetTotalCount(#slot0.awardList - 1)
	slot0:BuildPhaseAwardScrollPos()

	if slot0.phase == 0 then
		slot0.scrollCom:ScrollTo(0)
	elseif slot0.phase == #slot0.awardList then
		slot0.scrollCom:ScrollTo(1)
	else
		slot0.scrollCom:ScrollTo(math.clamp(slot0.phasePos[slot0.phase], 0, 1), true)
	end

	slot0.nextAwardIndex = nil

	setActive(slot0.btnAll, #slot0.activity:GetCrusingUnreceiveAward() > 0)
	setActive(slot0.btnPay, not slot0.isPay)

	if not slot0.isPay and not pg.TimeMgr.GetInstance():inTime(pg.pay_data_display[WorldCruiseChargePage.GetPassID()].time) then
		setActive(slot0.btnPay, false)
	end

	slot0:UpdateNextAward(slot0.scrollCom.value)
end

slot0.UpdateBtnPayPrev = function(slot0)
	setActive(slot0.btnPayPrev, PrevPeriodCrusingActivity.StaticExistPrevPeriodCrusingActivity())
end

slot0.BuildPhaseAwardScrollPos = function(slot0)
	if slot0.phasePos then
		return
	end

	slot0.phasePos = {}
	slot0.nextPhasePos = {}
	slot1 = slot0.scrollCom:HeadIndexToValue(#slot0.awardList) - slot0.scrollCom:HeadIndexToValue(0)
	slot2 = slot0.scrollCom:HeadIndexToValue(#slot0.awardList - 6) - slot0.scrollCom:HeadIndexToValue(0)

	for slot6 = 1, #slot0.awardList - 1 do
		table.insert(slot0.phasePos, slot0.scrollCom:HeadIndexToValue(slot6 - 1) / slot1)
		table.insert(slot0.nextPhasePos, slot0.scrollCom:HeadIndexToValue(slot6 - 1) / slot2)
	end
end

slot0.IsSpecialMask = function(slot0, slot1)
	return slot1 == DROP_TYPE_COMBAT_UI_STYLE or slot1 == DROP_TYPE_SKIN or slot1 == DROP_TYPE_EQUIPMENT_SKIN
end

slot0.IsSkinFrame = function(slot0, slot1)
	return slot1 == DROP_TYPE_SKIN or slot1 == DROP_TYPE_EQUIPMENT_SKIN
end

slot0.IsBattleUIFrame = function(slot0, slot1)
	return slot1 == DROP_TYPE_COMBAT_UI_STYLE
end

slot0.UpdateAwardInfo = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot8, slot5_1, slot6_1
	if slot2:Find("bg_cur") then
		setActive(slot2:Find("bg_cur"), slot1 + 2 == slot0_1.phase)
	end

	setText(slot2:Find("Text"), slot3.id)

	slot4 = slot3.pt <= slot0_1.pt
	slot5_1 = Drop.Create(slot3.award)

	onButton(slot0_1, slot2:Find("base"), function ()
		slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
			drop = slot5_1
		})
	end, SFX_CONFIRM)
	updateDrop(slot2:Find("base/mask/IconTpl"), slot5_1)
	setActive(slot2:Find("base/frame_skin"), slot0_1:IsSkinFrame(slot5_1.type))
	setActive(slot2:Find("base/frame_ui"), slot0_1:IsBattleUIFrame(slot5_1.type))
	setActive(slot2:Find("base/lock"), not slot4)

	slot8 = slot2

	setActive(slot2.Find(slot8, "base/get"), slot4 and not slot0_1.awardDic[slot3.pt])
	setActive(slot2:Find("base/got"), slot0_1.awardDic[slot3.pt] and not slot0_1:IsSpecialMask(slot5_1.type))
	setActive(slot2:Find("base/got_frame"), slot0_1.awardDic[slot3.pt] and slot0_1:IsSpecialMask(slot5_1.type))

	slot6_1 = Drop.Create(slot3.award_pay)

	onButton(slot0_1, slot2:Find("pay"), function ()
		slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
			drop = slot6_1
		})
	end, SFX_CONFIRM)
	updateDrop(slot2:Find("pay/mask/IconTpl"), slot6_1)
	setActive(slot2:Find("pay/frame_skin"), slot0_1:IsSkinFrame(slot6_1.type))
	setActive(slot2:Find("pay/frame_ui"), slot0_1:IsBattleUIFrame(slot6_1.type))
	setActive(slot2:Find("pay/no_pay"), not slot0_1.isPay and not slot0_1:IsSpecialMask(slot6_1.type))
	setActive(slot2:Find("pay/no_pay_frame"), not slot0_1.isPay and slot0_1:IsSpecialMask(slot6_1.type))
	setActive(slot2:Find("pay/lock"), not slot4 or not slot0_1.isPay)
	setActive(slot2:Find("pay/get"), slot0_1.isPay and slot4 and not slot0_1.awardPayDic[slot3.pt])
	setActive(slot2:Find("pay/got"), slot0_1.awardPayDic[slot3.pt] and not slot0_1:IsSpecialMask(slot6_1.type))
	setActive(slot2:Find("pay/got_frame"), slot0_1.awardPayDic[slot3.pt] and slot0_1:IsSpecialMask(slot6_1.type))
end

slot0.UpdateNextAward = function(slot0, slot1)
	local slot3, slot8
	if not slot0.nextPhasePos then
		return
	end

	slot2 = slot0.nextPhasePos[#slot0.nextPhasePos] - 1
	slot3 = #slot0.awardList

	for slot7 = slot3 - 1, 1, -1 do
		slot8 = slot0.awardList[slot7]

		if slot0.nextPhasePos[slot7] < slot1 + slot2 or slot8.pt <= slot0.pt then
			break
		elseif slot8.isImportent then
			slot3 = slot7
		end
	end

	if slot0.nextAwardIndex ~= slot3 then
		slot0.nextAwardIndex = slot3

		slot0:UpdateAwardInfo(slot0.nextAwardIndex, slot0.nextAwardTF, slot0.awardList[slot3])
	end
end

slot0.GetAllAward = function(slot0_1)
	local slot1, slot2
	slot1 = slot0_1.activity:GetCrusingUnreceiveAward()

	if #slot1 > 0 then
		slot2 = {}

		if slot0_1:CheckLimitMax(slot1) then
			table.insert(slot2, function (slot0)
				local slot1
				slot1 = pg.NewStyleMsgboxMgr.GetInstance()

				slot1:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
					contentText = i18n("player_expResource_mail_fullBag"),
					onConfirm = slot0
				})
			end)
		end

		if _.any(slot1, function (slot0)
			return slot0:IsSkinCoupon(slot0)
		end) then
			table.insert(slot2, function (slot0)
				local slot1
				slot1 = pg.NewStyleMsgboxMgr.GetInstance()

				slot1:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
					contentText = i18n("shop_new_coupon_tip3"),
					onConfirm = slot0
				})
			end)
		end

		seriesAsync(slot2, function ()
			slot0_1:emit(WorldCruiseMediator.EVENT_GET_AWARD_ALL)
		end)
	end
end

slot0.CheckLimitMax = function(slot0, slot1)
	local slot2, slot8
	slot2 = getProxy(PlayerProxy):getData()

	for slot6, slot7 in ipairs(slot1) do
		if slot7.type == DROP_TYPE_RESOURCE then
			if slot7.id == 1 then
				if slot2:GoldMax(slot7.count) then
					pg.TipsMgr.GetInstance():ShowTips(i18n("gold_max_tip_title"))

					return true
				end
			elseif slot7.id == 2 and slot2:OilMax(slot7.count) then
				pg.TipsMgr.GetInstance():ShowTips(i18n("oil_max_tip_title"))

				return true
			end
		elseif slot7.type == DROP_TYPE_ITEM then
			slot8 = Item.getConfigData(slot7.id)

			if slot8.type == Item.EXP_BOOK_TYPE and slot8.max_num < getProxy(BagProxy):getItemCountById(slot7.id) + slot7.count then
				return true
			end
		end
	end

	return false
end

slot0.OnDestroy = function(slot0)
end

return slot0
