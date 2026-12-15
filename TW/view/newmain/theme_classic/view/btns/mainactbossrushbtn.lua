slot0 = class("MainActBossRushBtn", import(".MainBaseActivityBtn"))

slot0.GetEventName = function(slot0)
	return "event_series"
end

slot0.GetActivity = function(slot0)
	slot1 = getProxy(ActivityProxy)

	return _.detect(slot1:GetBossRushActivities(false), function (slot0)
		return not slot0:isEnd()
	end)
end

slot0.GetActivityID = function(slot0)
	local slot1, slot2
	slot2 = slot0
	slot1 = slot0.GetActivity(slot2)

	return slot1 and slot1.id
end

slot0.OnInit = function(slot0)
	setActive(slot0.tipTr.gameObject, false)

	if not slot0.config.text_pic or slot0.config.text_pic == "" then
		slot0.hideSubImg = false
		slot0._tf:Find("Image").anchoredPosition = Vector2(120, -405)
	end
end

slot0.CustomOnClick = function(slot0)
	pg.m02:sendNotification(GAME.GO_SCENE, SCENE.BOSSRUSH_MAIN)
end

return slot0
