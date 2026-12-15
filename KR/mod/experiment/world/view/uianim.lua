local slot0_0
slot0_0 = class("UIAnim", import("...BaseEntity"))
slot0_0.Fields = {
	playing = "boolean",
	aniEvent = "userdata",
	onEnd = "function",
	transform = "userdata",
	prefab = "string",
	onTrigger = "function",
	onStart = "function"
}
slot0_0.EventLoaded = "UIAnim.EventLoaded"

slot0_0.Setup = function(slot0, slot1)
	slot0.prefab = slot1
end

slot0_0.Dispose = function(slot0)
	slot0:Unload()
	slot0:Clear()
end

slot0_0.Load = function(slot0_1)
	local slot1_1, slot2_1
	slot1_1 = slot0_1.prefab
	slot2_1 = PoolMgr.GetInstance()

	slot2_1:GetUI(slot1_1, true, function (slot0)
		if slot1_1 == slot0_1.prefab then
			slot0_1.transform = slot0.transform

			slot0_1:Init()
			slot0_1:DispatchEvent(slot0_0.EventLoaded)
		else
			slot2_1:ReturnUI(slot1_1, slot0)
		end
	end)
end

slot0_0.Unload = function(slot0)
	if slot0.prefab and slot0.transform then
		PoolMgr.GetInstance():ReturnUI(slot0.prefab, slot0.transform.gameObject)
	end

	slot0.prefab = nil
	slot0.transform = nil
end

slot0_0.Play = function(slot0, slot1)
	slot0.playing = true
	slot0.onStart = nil
	slot0.onTrigger = nil
	slot0.onEnd = slot1

	slot0:Update()
end

slot0_0.Stop = function(slot0)
	slot0.playing = false

	slot0:Update()
end

slot0_0.Init = function(slot0)
	setActive(slot0.transform, false)

	slot0.aniEvent = slot0.transform:GetComponent("DftAniEvent")

	slot0:Update()
end

slot0_0.Update = function(slot0_1)
	local slot1
	if slot0_1.aniEvent then
		setActive(slot0_1.transform, slot0_1.playing)

		if slot0_1.playing then
			slot1 = slot0_1.aniEvent

			slot1:SetStartEvent(function ()
				if slot0_1.onStart then
					slot0_1.onStart()
				end
			end)

			slot1 = slot0_1.aniEvent

			slot1:SetTriggerEvent(function ()
				if slot0_1.onTrigger then
					slot0_1.onTrigger()
				end
			end)

			slot1 = slot0_1.aniEvent

			slot1:SetEndEvent(function (slot0)
				slot0_1:Stop()

				if slot0_1.onEnd then
					slot0_1.onEnd()
				end
			end)
		end
	end
end

return slot0_0
