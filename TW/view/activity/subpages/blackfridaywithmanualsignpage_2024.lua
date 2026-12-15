local slot0_0
slot0_0 = class("BlackFridayWithManualSignPage_2024", import(".BlackFridayWithManualSignPage"))

slot0_0.OnInit = function(slot0)
	slot0_0.super.OnInit(slot0)
	setActive(slot0.shopBtn, false)
	setText(slot0._tf:Find("AD/signMask/Image/Text"), i18n("challenge_end_tip"))
end

slot0_0.FlushSignBtn = function(slot0)
	local slot1
	slot0_0.super.FlushSignBtn(slot0)

	slot1 = getProxy(ActivityProxy):getActivityById(slot0.signInActId)

	setActive(slot0._tf:Find("AD/signMask"), not slot1 or slot1:isEnd())
end

return slot0_0
