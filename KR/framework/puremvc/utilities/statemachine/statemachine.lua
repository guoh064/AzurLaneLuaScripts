local slot1_0
slot1_0 = class("StateMachine", import("...patterns.mediator.Mediator"))
slot1_0.NAME = "StateMachine"
slot1_0.ACTION = slot1_0.NAME .. "/notes/action"
slot1_0.CHANGED = slot1_0.NAME .. "/notes/changed"
slot1_0.CANCEL = slot1_0.NAME .. "/notes/cancel"

slot1_0.Ctor = function(slot0)
	slot1_0.super.Ctor(slot0, slot1_0.NAME, null)

	slot0.states = {}
end

slot1_0.onRegister = function(slot0)
	if slot0.initial ~= nil then
		slot0:transitionTo(slot0.initial, null)
	end
end

slot1_0.registerState = function(slot0, slot1, slot2)
	if slot1 == nil or slot0.states[slot1.name] ~= nil then
		return
	end

	slot0.states[slot1.name] = slot1

	if slot2 then
		slot0.initial = slot1
	end
end

slot1_0.retrieveState = function(slot0, slot1)
	return slot0.states[slot1]
end

slot1_0.removeState = function(slot0, slot1)
	if slot0.states[slot1] == nil then
		return
	end

	slot0.states[slot1] = nil
end

slot1_0.transitionTo = function(slot0, slot1, slot2)
	local slot3
	if slot1 == nil then
		return
	end

	slot0.canceled = false
	slot3 = slot0:getCurrentState()

	if slot3 ~= nil and slot3.exiting ~= nil then
		slot0:sendNotification(slot3.exiting, slot2, slot1.name)
	end

	if slot0.canceled then
		slot0.canceled = false

		return
	end

	if slot1.entering ~= nil then
		slot0:sendNotification(slot1.entering, slot2)
	end

	if slot0.canceled then
		slot0.canceled = false

		return
	end

	slot0:setCurrentState(slot1)

	if slot1.changed ~= nil then
		slot0:sendNotification(slot1.changed, slot2)
	end

	slot0:sendNotification(slot1_0.CHANGED, slot2, slot1.name)
end

slot1_0.listNotificationInterests = function(slot0)
	return {
		slot1_0.ACTION,
		slot1_0.CANCEL
	}
end

slot1_0.handleNotification = function(slot0, slot1)
	local slot2, slot3, slot4, slot5
	slot2 = slot1:getName()

	if slot2 == slot1_0.ACTION then
		slot3 = slot1:getType()
		slot4 = slot0:getCurrentState():getTarget(slot3)

		if slot4 ~= nil then
			slot5 = slot0.states[slot4]

			if slot5 ~= nil then
				slot0:transitionTo(slot5, slot1:getBody())
			else
				print("state not found, target: " .. slot4)
			end
		else
			print("target not found, action: " .. slot3)
		end
	elseif slot2 == slot1_0.CANCEL then
		slot0.canceled = true
	end
end

slot1_0.getCurrentState = function(slot0)
	return slot0.viewComponent
end

slot1_0.setCurrentState = function(slot0, slot1)
	slot0.viewComponent = slot1
end

return slot1_0
