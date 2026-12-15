local slot0_0
slot0_0 = class("NewEducateRoundTipPanel", import("view.base.BaseSubView"))
slot0_0.SHOW_TIME = 5

slot0_0.getUIName = function(slot0)
	return "NewEducateRoundTipPanel"
end

slot0_0.OnLoaded = function(slot0)
	slot0.rootTF = slot0._tf:Find("root")
	slot0.assessWindow = slot0.rootTF:Find("assess")

	setActive(slot0.assessWindow, false)

	slot0.assessTF = slot0.assessWindow:Find("content/assess/Text")
	slot0.targetTF = slot0.assessWindow:Find("content/target/Text")
	slot0.roundWindow = slot0.rootTF:Find("round")

	setActive(slot0.roundWindow, false)

	slot0.roundTF = slot0.roundWindow:Find("calendar/week/Text")
	slot0.roundAnim = slot0.roundWindow:GetComponent(typeof(Animation))
	slot0.roundAnimEvent = slot0.roundWindow:GetComponent(typeof(DftAniEvent))
end

slot0_0.OnInit = function(slot0_1)
	onButton(slot0_1, slot0_1.assessWindow, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Show = function(slot0_1, slot1)
	local slot4, slot5, slot7, slot2_1, slot3_1, slot6_1
	slot0_0.super.Show(slot0_1)

	slot0_1.callback = slot1

	slot0_1:OverlayPanel(slot0_1._tf, {
		groupDelta = 1
	})

	slot2_1 = slot0_1.contextData.char:GetRoundData()
	slot3_1 = slot2_1.round
	slot4 = 0
	slot5 = 0

	if slot2_1:IsEndless() then
		slot6_1, slot7, slot5 = slot2_1:GetEndlessProgressInfos()
	else
		slot3_1, slot4, slot5 = slot2_1:GetProgressInfo()
	end

	setText(slot0_1.assessTF, i18n("child2_assess_tip", slot4))
	setText(slot0_1.targetTF, i18n("child2_assess_tip_target", slot5))

	slot6_1 = slot2_1:IsTemp()

	setText(slot0_1.roundTF, i18n("child2_cur_round", slot6_1 and slot3_1 or slot3_1 - 1))
	seriesAsync({
		function (slot0_2)
			slot0_1.roundAnimEvent:SetEndEvent(function ()
				slot0_1.roundAnimEvent:SetEndEvent(nil)
				setActive(slot0_1.roundWindow, false)
				slot0_2()
			end)
			slot0_1.roundAnimEvent:SetTriggerEvent(function ()
				slot0_1.roundAnimEvent:SetTriggerEvent(nil)
				setText(slot0_1.roundTF, slot6_1 and i18n("child2_cur_round_temp") or i18n("child2_cur_round", slot3_1))
			end)
			setActive(slot0_1.roundWindow, true)
		end,
		function (slot0_2)
			if slot2_1:IsShowAssessTip() then
				setActive(slot0_1.assessWindow, true)
				onDelayTick(function ()
					if not slot0_1._tf or not slot0_1:isShowing() then
						return
					end

					setActive(slot0_1.assessWindow, false)
					slot0_2()
				end, slot0_0.SHOW_TIME)
			else
				slot0_2()
			end
		end
	}, function ()
		slot0_1:Hide()
	end)
end

slot0_0.Hide = function(slot0)
	slot0:UnOverlayPanel(slot0._tf)
	existCall(slot0.callback)

	slot0.callback = nil

	slot0_0.super.Hide(slot0)
end

slot0_0.OnDestroy = function(slot0)
end

return slot0_0
