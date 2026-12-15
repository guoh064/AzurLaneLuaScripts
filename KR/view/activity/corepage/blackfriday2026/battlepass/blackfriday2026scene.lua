local slot0_0
slot0_0 = class("BlackFriday2026Scene", import("view.activity.CorePage.PSS.Hei5.PSSHei5Scene"))

slot0_0.getUIName = function(slot0)
	return "BlackFriday2026UI"
end

slot0_0.initTplVar = function(slot0)
	slot0_0.super.initTplVar(slot0)

	slot0.awardPageCls = BlackFriday2026AwardPage
	slot0.taskPageCls = BlackFriday2026TaskPage
	slot0.chargePageCls = BlackFriday2026ChargePage
end

return slot0_0
