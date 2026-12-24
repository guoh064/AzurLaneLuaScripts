local slot0_0
slot0_0 = class("DormEffectSystem", import("view.dorm3d.Core.BaseSystem"))
slot0_0.PLAY_EFFECT = "DormEffectSystem.PLAY_EFFECT"
slot0_0.STOP_EFFECT = "DormEffectSystem.STOP_EFFECT"
slot0_0.CLEAR_EFFECT = "DormEffectSystem.CLEAR_EFFECT"

slot0_0.OnInit = function(slot0)
	slot0.effects = DormEffectPlayer.New(slot0.scene)
end

slot0_0.RegisterEvents = function(slot0_1)
	slot0_1:Bind(slot0_0.PLAY_EFFECT, function (slot0, slot1)
		slot0_1:PlayEffect(slot1)
	end)
	slot0_1:Bind(slot0_0.STOP_EFFECT, function ()
		slot0_1.effects:Stop()
	end)
	slot0_1:Bind(slot0_0.CLEAR_EFFECT, function ()
		slot0_1.effects:Clear()
	end)
end

slot0_0.GetInterests = function()
	return {
		slot0_0.PLAY_EFFECT,
		slot0_0.STOP_EFFECT,
		slot0_0.CLEAR_EFFECT,
		"RoomIKSystem.PLAY_EFFECT"
	}
end

slot0_0.OnHandleNotification = function(slot0, slot1, slot2)
	if slot1 == slot0_0.PLAY_EFFECT or slot1 == "RoomIKSystem.PLAY_EFFECT" then
		slot0:PlayEffect(slot2.data)
	elseif slot1 == slot0_0.STOP_EFFECT then
		slot0.effects:Stop()
	elseif slot1 == slot0_0.CLEAR_EFFECT then
		slot0.effects:Clear()
	end
end

slot0_0.PlayEffect = function(slot0, slot1)
	if not slot1 or #slot1 == 0 then
		slot0.effects:Stop()

		return
	end

	slot0.effects:Play(slot1[1], slot1[2])
end

slot0_0.OnDispose = function(slot0)
	slot0.effects:Dispose()
end

return slot0_0
