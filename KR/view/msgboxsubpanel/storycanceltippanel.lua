local slot0_0
slot0_0 = class("StoryCancelTipPanel", import(".MsgboxSubPanel"))

slot0_0.getUIName = function(slot0)
	return "Msgbox4StoryCancelTip"
end

slot0_0.OnInit = function(slot0)
	setText(slot0._tf:Find("Name"), i18n("autofight_story"))
end

slot0_0.PreRefresh = function(slot0, slot1)
	slot1.title = pg.MsgboxMgr.TITLE_INFORMATION

	slot0_0.super.PreRefresh(slot0, slot1)
end

slot0_0.OnRefresh = function(slot0_1, slot1_1)
	local slot5, slot2_1, slot3_1, slot4_1
	slot0_1:SetWindowSize(Vector2(1000, 640))

	slot2_1 = slot0_1._tf
	slot2_1 = slot2_1:Find("CircleProgress")
	slot3_1 = slot0_1._tf
	slot3_1 = slot3_1:Find("TimeText")
	slot4_1 = 5
	slot5 = LeanTween.value(go(slot2_1), slot4_1, 0, slot4_1)
	slot5 = slot5:setOnUpdate(System.Action_float(function (slot0)
		setFillAmount(slot2_1, slot0 - math.floor(slot0))
		setText(slot3_1, math.clamp(math.ceil(slot0), 0, slot4_1))
	end))

	slot5:setOnComplete(System.Action(function ()
		existCall(slot1_1.onYes)
		slot0_1:closeView()
	end))
end

slot0_0.OnHide = function(slot0)
end

slot0_0.OnDestory = function(slot0)
	LeanTween.cancel(slot0._tf:Find("CircleProgress"))
end

return slot0_0
