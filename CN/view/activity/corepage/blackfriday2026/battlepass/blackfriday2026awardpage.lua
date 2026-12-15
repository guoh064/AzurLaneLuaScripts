slot0 = class("BlackFriday2026AwardPage", import("view.activity.CorePage.PSS.Hei5.PSSHei5AwardPage"))

slot0.getUIName = function(slot0)
	return "BlackFriday2026AwardPage"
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
	setActive(slot0.btnAll:Find("Image"), slot2)
	setTextColor(slot0.btnAll:Find("Text"), slot2 and Color.NewHex("#ffffff") or Color.NewHex("#7df39f"))
	setButtonEnabled(slot0.btnAll, slot2)
	slot0:UpdateNextAward(slot0.scrollCom.value)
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
	setActive(slot2:Find("pay/no_pay"), not slot4 or not slot0_1.isPay)
	setActive(slot2:Find("pay/get"), slot0_1.isPay and slot4 and not slot0_1.awardPayDic[slot3.pt])
	setActive(slot2:Find("pay/got"), slot0_1.awardPayDic[slot3.pt])
end

return slot0
