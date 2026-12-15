local slot0_0
slot0_0 = class("LinerPassTimePage", import("view.base.BaseSubView"))
slot0_0.ANIM_TIME = 0.75
slot0_0.DELAY_TIME = 0.5

slot0_0.getUIName = function(slot0)
	return "LinerPassTimePage"
end

slot0_0.OnLoaded = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.rotateTF = slot1:Find("progress/Image")
	slot1 = slot0_1._tf
	slot0_1.dayTF = slot1:Find("time/day")

	setText(slot0_1.dayTF, "DAY")

	slot1 = slot0_1._tf
	slot0_1.beforeDay = slot1:Find("time/day_1")
	slot1 = slot0_1._tf
	slot0_1.afterDay = slot1:Find("time/day_2")
	slot1 = slot0_1._tf
	slot0_1.pointTF = slot1:Find("time/point")
	slot1 = slot0_1._tf
	slot0_1.pointAfterTF = slot1:Find("time/point_after")
	slot1 = slot0_1._tf
	slot1 = slot1:Find("time")
	slot0_1.timeAnim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot0_1.anim = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot0_1.animEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.animEvent

	slot1:SetEndEvent(function ()
		slot0_1:Hide()
	end)
end

slot0_0.OnInit = function(slot0)
end

slot0_0.ShowAnim = function(slot0_1, slot1, slot2, slot3, slot4_1)
	local slot6, slot8, slot9, slot10, slot5_1, slot7_1, slot11_1, slot16_1, slot17_1
	slot5_1 = slot1:GetDayByIdx(slot3)
	slot6 = slot1:GetTimeByIdx(slot2)
	slot7_1 = slot1:GetTimeByIdx(slot3)
	slot8 = slot6:GetType() == LinerTime.TYPE.STORY and slot5_1 - 1
	slot8 = slot8 or slot5_1

	setText(slot0_1.beforeDay, string.format("%02d", slot8))
	setText(slot0_1.afterDay, string.format("%02d", slot8))
	setText(slot0_1.pointTF, slot6:GetStartTimeDesc())
	setText(slot0_1.pointAfterTF, slot6:GetStartTimeDesc())

	slot9 = slot6:GetTime()[1]
	slot10 = slot7_1:GetTime()[1]
	slot11_1 = slot8 == slot5_1 and "anim_passtime_change" or "anim_passtime_change1"
	slot16_1 = math.floor(((slot9 > 3 and slot9 or slot9 + 24) - 8) * 180 / 19)
	slot17_1 = math.floor(((slot10 > 3 and slot10 or slot10 + 24) - 8) * 180 / 19)

	setLocalEulerAngles(slot0_1.rotateTF, {
		z = -slot16_1
	})
	slot0_1:Show()
	seriesAsync({
		function (slot0_2)
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, 0.4, nil)
		end,
		function (slot0_2)
			if slot17_1 < slot16_1 then
				slot0_1:managedTween(LeanTween.delayedCall, function ()
					setLocalEulerAngles(slot0_1.rotateTF, {
						z = -slot17_1
					})
					slot0_2()
					setText(slot0_1.afterDay, string.format("%02d", slot5_1))
					setText(slot0_1.pointAfterTF, slot7_1:GetStartTimeDesc())
					slot0_1.timeAnim:Play(slot11_1)
				end, slot0_0.ANIM_TIME, nil)
			else
				slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.rotateTF), slot16_1, slot17_1, slot0_0.ANIM_TIME):setOnUpdate(System.Action_float(function (slot0)
					setLocalEulerAngles(slot0_1.rotateTF, {
						z = -slot0
					})
				end)):setEase(LeanTweenType.easeInOutCubic):setOnComplete(System.Action(function ()
					slot0_2()
				end))
				setText(slot0_1.afterDay, string.format("%02d", slot5_1))
				setText(slot0_1.pointAfterTF, slot7_1:GetStartTimeDesc())
				slot0_1.timeAnim:Play(slot11_1)
			end
		end,
		function (slot0_2)
			slot0_1:managedTween(LeanTween.delayedCall, function ()
				slot0_2()
			end, slot0_0.DELAY_TIME, nil)
		end
	}, function ()
		if slot4_1 then
			slot4_1()
		end

		slot0_1.anim:Play("anim_passtime_out")
	end)
end

slot0_0.Show = function(slot0)
	slot0_0.super.Show(slot0)
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
