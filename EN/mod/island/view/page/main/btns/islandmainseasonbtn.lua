local slot0_0
slot0_0 = class("IslandMainSeasonBtn", import(".IslandMainBaseBtn"))

slot0_0.Init = function(slot0_1)
	slot0_0.super.Init(slot0_1)

	slot0_1.invitePanel = slot0_1._tf:Find("invitePanel")
	slot0_1.inviteSlider = GetComponent(slot0_1.invitePanel:Find("Slider"), typeof(Image))

	setText(slot0_1.invitePanel:Find("Text"), i18n("match_ui_matching_invitation"))

	slot0_1.timer = FrameTimer.New(function ()
		slot0_1:RefreshInvite()
	end, 3, -1)

	slot0_1.timer:Start()
end

slot0_0.Dispose = function(slot0)
	if slot0.timer then
		slot0.timer:Stop()

		slot0.timer = nil
	end

	slot0:StopLeanTween()
	slot0_0.super.Dispose(slot0)
end

slot0_0.RefreshInvite = function(slot0)
	local slot1
	slot1 = getProxy(PlayRoomProxy):GetInviteList()

	setActive(slot0.invitePanel, slot1[1] ~= nil)

	if slot1[1] and slot0.endTime ~= slot1[1].timestamp then
		slot0.endTime = slot1[1].timestamp

		slot0:StartLeanTween(pg.TimeMgr.GetInstance():GetServerTime(), slot1[1].timestamp + pg.gameset.match_refuseCD.key_value)
	end
end

slot0_0.StartLeanTween = function(slot0_1, slot1, slot2)
	local slot3
	slot0_1:StopLeanTween()

	if slot2 <= slot1 then
		return
	end

	slot3 = LeanTween.value(slot0_1._tf.gameObject, (slot2 - slot1) / pg.gameset.match_refuseCD.key_value, 0, slot2 - slot1)
	slot3 = slot3:setOnUpdate(System.Action_float(function (slot0)
		slot0_1.inviteSlider.fillAmount = slot0
	end))

	slot3:setOnComplete(System.Action(function ()
		slot0_1:StopLeanTween()
	end))
end

slot0_0.StopLeanTween = function(slot0)
	LeanTween.cancel(slot0._tf.gameObject)
end

return slot0_0
