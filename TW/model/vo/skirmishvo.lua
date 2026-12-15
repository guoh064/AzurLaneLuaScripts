local slot0_0
slot0_0 = class("SkirmishVO", import(".BaseVO"))
slot0_0.TypeStoryOrExpedition = 1
slot0_0.TypeChapter = 2
slot0_0.StateInactive = 0
slot0_0.StateActive = 1
slot0_0.StateWorking = 2
slot0_0.StateClear = 3

slot0_0.bindConfigTable = function(slot0)
	return pg.activity_skirmish_event
end

slot0_0.Ctor = function(slot0, slot1)
	slot0.id = slot1
	slot0.configId = slot1
	slot0.state = slot0_0.StateInactive
	slot0.flagNew = nil
end

slot0_0.SetState = function(slot0, slot1)
	slot1 = slot1 or 0

	if slot1 == slot0.state then
		return
	end

	if slot0.state ~= nil and slot1 == SkirmishVO.StateWorking then
		slot0.flagNew = true
	end

	slot0.state = slot1
end

slot0_0.GetState = function(slot0)
	return slot0.state
end

slot0_0.GetType = function(slot0)
	return slot0:getConfig("type")
end

slot0_0.GetEvent = function(slot0)
	return slot0:getConfig("event")
end

return slot0_0
