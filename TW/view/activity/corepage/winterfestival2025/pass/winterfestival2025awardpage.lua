slot0 = class("WinterFestival2025AwardPage", import("...PSS.Hei5.PSSHei5AwardPage"))

slot0.getUIName = function(slot0)
	return "WinterFestival2025AwardPage"
end

slot0.initTplVar = function(slot0)
	slot0.btnAllTip = "winter_cruise_btn_all"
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
