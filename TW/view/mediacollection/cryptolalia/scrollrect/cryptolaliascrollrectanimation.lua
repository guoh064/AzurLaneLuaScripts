local slot0_0
slot0_0 = class("CryptolaliaScrollRectAnimation")

slot0_0.Ctor = function(slot0, slot1)
	slot0._tf = slot1
	slot0.isInit = false
end

slot0_0.Init = function(slot0_1)
	local slot1
	slot1 = slot0_1._tf
	slot0_1.animation = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1._tf
	slot0_1.dftAniEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.dftAniEvent

	slot1:SetTriggerEvent(function ()
		if slot0_1.onTrigger then
			slot0_1.onTrigger()
		end

		slot0_1.onTrigger = nil
	end)

	slot1 = slot0_1.dftAniEvent

	slot1:SetEndEvent(function ()
		if slot0_1.callback then
			slot0_1.callback()
		end
	end)

	slot1 = slot0_1._tf
	slot0_1.subAnim = slot1:Find("Main/anim")
	slot1 = slot0_1.subAnim
	slot0_1.subAnimation = slot1:GetComponent(typeof(Animation))
	slot1 = slot0_1.subAnim
	slot0_1.subDftAniEvent = slot1:GetComponent(typeof(DftAniEvent))
	slot1 = slot0_1.subDftAniEvent

	slot1:SetStartEvent(function ()
		slot0_1.playing = true
	end)

	slot1 = slot0_1.subDftAniEvent

	slot1:SetEndEvent(function ()
		slot0_1.playing = false

		if slot0_1.onLastUpdate then
			slot0_1.onLastUpdate()

			slot0_1.onLastUpdate = nil
		end
	end)

	slot0_1.playing = false

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)

	slot0_1.isInit = true
end

slot0_0.Update = function(slot0)
	if slot0.playing and slot0.onUpdate then
		slot0.onUpdate(slot0:Evaluate())
	elseif not slot0.playing and slot0.onUpdate then
		slot0.onUpdate = nil
	end
end

slot0_0.Play = function(slot0, slot1)
	if not slot0.isInit then
		slot0:Init()
	end

	slot0:Stop()
	slot0.animation:Play("anim_Cryptolalia_change")
	slot0.subAnimation:Play(slot1 <= 0 and "anim_Cryptolalia_listup" or "anim_Cryptolalia_listdown")

	return slot0_0
end

slot0_0.OnUpdate = function(slot0, slot1)
	slot0.onUpdate = slot1

	return slot0_0
end

slot0_0.OnLastUpdate = function(slot0, slot1)
	slot0.onLastUpdate = slot1

	return slot0_0
end

slot0_0.OnTrigger = function(slot0, slot1)
	slot0.onTrigger = slot1

	return slot0_0
end

slot0_0.OnComplete = function(slot0, slot1)
	slot0.callback = slot1

	return slot0_0
end

slot0_0.Evaluate = function(slot0)
	return slot0.subAnim.localPosition
end

slot0_0.Stop = function(slot0)
	slot0.playing = false

	slot0.animation:Stop()
	slot0.subAnimation:Stop()
end

slot0_0.Dispose = function(slot0)
	slot0.dftAniEvent:SetTriggerEvent(nil)
	slot0.dftAniEvent:SetEndEvent(nil)
	slot0.subDftAniEvent:SetStartEvent(nil)
	slot0.subDftAniEvent:SetEndEvent(nil)

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end
end

return slot0_0
