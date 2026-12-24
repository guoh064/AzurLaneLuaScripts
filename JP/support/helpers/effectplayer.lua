slot0 = class("EffectPlayer")

slot0.Ctor = function(slot0, slot1)
	slot0.callbacks = slot1
end

slot0.Play = function(slot0_1, slot1, slot2_1)
	slot0_1.callbacks.cancelConfigLoad()

	if slot0_1.configPath == slot1 and slot0_1.player then
		slot0_1.player:Play(slot2_1)

		return
	end

	slot0_1:ClearPlayer()

	slot0_1.configPath = slot1

	slot0_1.callbacks.loadConfig(slot1, function (slot0)
		slot0_1.player = EffectPlayback.EffectPlayer.Create(slot0, slot0_1.callbacks.resolveMount)

		slot0_1.player:Play(slot2_1)
	end)
end

slot0.Stop = function(slot0)
	slot0.callbacks.cancelConfigLoad()

	if slot0.player then
		slot0.player:Stop()
	end
end

slot0.ClearPlayer = function(slot0)
	if slot0.player then
		slot0.player:Dispose()

		slot0.player = nil
	end

	slot0.configPath = nil
end

slot0.Clear = function(slot0)
	slot0.callbacks.cancelConfigLoad()
	slot0:ClearPlayer()
end

slot0.Dispose = function(slot0)
	slot0:Clear()

	slot0.callbacks = nil
end

return slot0
