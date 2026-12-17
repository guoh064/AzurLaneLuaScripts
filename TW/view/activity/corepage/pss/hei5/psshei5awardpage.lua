slot0 = class("PSSHei5AwardPage", import("view.base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "PSSHei5AwardPage"
end

slot0.UpdateActivity = function(slot0, slot1)
	slot0.activity = slot1 or getProxy(ActivityProxy):getAliveActivityByType(ActivityConst.ACTIVITY_TYPE_PT_HEI5)

	for slot5, slot6 in pairs(slot0.activity:GetHei5Info()) do
		slot0[slot5] = slot6
	end
end

slot0.initTplVar = function(slot0)
	slot0.btnAllTip = "blackfriday_cruise_btn_all"
end

slot0.OnLoaded = function(slot0_1)
	local slot1, slot3
	slot0_1:initTplVar()
	slot0_1:UpdateActivity()

	slot1 = slot0_1._tf
	slot1 = slot1:Find("frame")
	slot0_1.nextAwardTF = slot1:Find("next")
	slot0_1.btnAll = slot1:Find("btns/btn_all")
	slot3 = slot0_1.btnAll

	setText(slot3:Find("Text"), i18n(slot0_1.btnAllTip))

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

	slot1 = slot0_1.scrollCom.onValueChanged

	slot1:RemoveAllListeners()
	pg.DelegateInfo.Add(slot0_1, slot1)
	slot1:AddListener(function (slot0)
		slot0_1:UpdateNextAward(slot0.x)
	end)
end

slot0.Flush = function(slot0, slot1)
	local slot2
	slot0:Show()

	if slot1 then
		slot0:UpdateActivity(slot1)
	end

	slot0.scrollCom:SetTotalCount(#slot0.awardList)
	slot0:BuildPhaseAwardScrollPos()

	slot0.nextAwardIndex = nil
	slot2 = #slot0.activity:GetHei5UnreceiveAward() > 0

	setGray(slot0.btnAll, not slot2)
	setTextColor(slot0.btnAll:Find("Text"), slot2 and Color.NewHex("#ffffff") or Color.NewHex("#7df39f"))
	setButtonEnabled(slot0.btnAll, slot2)
	slot0:UpdateNextAward(slot0.scrollCom.value)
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

slot0.UpdateAwardInfo = function(slot0_1, slot1, slot2, slot3)
	local slot4, slot8, slot5_1, slot6_1
	if slot3.id < 10 then
		setText(slot2:Find("Text"), "0" .. slot3.id)
	else
		setText(slot2:Find("Text"), slot3.id)
	end

	slot4 = slot3.pt <= slot0_1.pt
	slot5_1 = Drop.Create(slot3.award)
	slot5_1.desc = cancelColorRich(slot5_1.desc)

	onButton(slot0_1, slot2:Find("base"), function ()
		slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
			drop = slot5_1
		})
	end, SFX_CONFIRM)
	setActive(slot2:Find("base/lock"), not slot4)
	updateDrop(slot2:Find("base/mask/IconTpl"), slot5_1)

	slot8 = slot2

	setActive(slot2.Find(slot8, "base/get"), slot4 and not slot0_1.awardDic[slot3.pt])
	setActive(slot2:Find("base/got"), slot0_1.awardDic[slot3.pt])

	slot6_1 = Drop.Create(slot3.award_pay)

	onButton(slot0_1, slot2:Find("pay"), function ()
		slot0_1:emit(BaseUI.ON_NEW_STYLE_DROP, {
			drop = slot6_1
		})
	end, SFX_CONFIRM)
	updateDrop(slot2:Find("pay/mask/IconTpl"), slot6_1)
	setActive(slot2:Find("pay/no_pay"), not slot0_1.isPay and not slot0_1:IsSpecialMask(slot6_1.type))
	setActive(slot2:Find("pay/get"), slot0_1.isPay and slot4 and not slot0_1.awardPayDic[slot3.pt])
	setActive(slot2:Find("pay/got"), slot0_1.awardPayDic[slot3.pt])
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

	slot0:UpdateAwardInfo(slot0.nextAwardIndex, slot0.nextAwardTF, slot0.awardList[slot3])
end

slot0.GetAllAward = function(slot0_1)
	local slot3, slot9, slot1_1, slot2_1
	slot1_1 = function(slot0)
		local slot1
		slot1 = {}

		if slot0_1:CheckLimitMax(slot0) then
			table.insert(slot1, function (slot0)
				local slot1
				slot1 = pg.NewStyleMsgboxMgr.GetInstance()

				slot1:Show(pg.NewStyleMsgboxMgr.TYPE_COMMON_MSGBOX, {
					contentText = i18n("player_expResource_mail_fullBag"),
					onConfirm = slot0
				})
			end)
		end

		if slot0_1:CheckSkinCoupon(slot0) then
			table.insert(slot1, function (slot0)
				local slot1
				slot1 = pg.MsgboxMgr.GetInstance()

				slot1:ShowMsgBox({
					content = i18n("shop_new_coupon_tip3"),
					onYes = slot0
				})
			end)
		end

		seriesAsync(slot1, function ()
			slot0_1:emit(PSSHei5Mediator.EVENT_GET_AWARD_ALL)
		end)
	end

	slot2_1 = slot0_1.activity:GetHei5UnreceiveAward()

	if #slot2_1 > 0 then
		slot3 = false

		for slot7, slot8 in ipairs(slot2_1) do
			slot3 = slot8.id == 65559

			if slot3 then
				slot9 = pg.MsgboxMgr.GetInstance()

				slot9:ShowMsgBox({
					content = i18n("shop_new_coupon_tip3"),
					onYes = function ()
						slot1_1(slot2_1)
					end
				})

				break
			end
		end

		if not slot3 then
			slot1_1(slot2_1)
		end
	end
end

slot0.CheckSkinCoupon = function(slot0, slot1)
	local slot7
	for slot5, slot6 in ipairs(slot1) do
		if slot6:IsSkinCoupon(slot6) then
			slot7 = getProxy(ActivityProxy):getActivityById(slot6:getConfig("link_id"))

			if (slot7 and not slot7:isEnd() and slot7:GetCanUsageCnt() or 0) <= 0 then
				return true
			end
		end
	end

	return false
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
