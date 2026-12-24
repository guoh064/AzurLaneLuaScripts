slot0 = class("ActivityPageAnimationController")

slot0.Ctor = function(slot0, slot1)
	slot0.animator = slot1:GetComponent(typeof(Animator))

	if slot0.animator == nil then
		warning("未添加活动动画却使用了管理方法")

		return
	end

	slot0.inName = "in"
	slot0.loopName = "loop"
	slot0.outName = "out"
end

slot0.StopPlayback = function(slot0)
	local slot1
	slot1 = slot0.playback
	slot0.playback = nil

	if slot1 then
		if slot1.timer then
			slot1.timer:Stop()

			slot1.timer = nil
		end

		slot1.onComplete = nil
	end
end

slot0.UpdatePlayback = function(slot0, slot1)
	local slot2
	if slot0.playback ~= slot1 then
		return
	end

	slot2 = slot0.animator:GetCurrentAnimatorStateInfo(0)

	if not slot2:IsName(slot1.name) then
		slot0:OnHideFlush()
	elseif slot2.normalizedTime >= 1 then
		slot0:StopPlayback()
		slot1.onComplete()
	end
end

slot0.Play = function(slot0_1, slot1, slot2)
	local slot3_1
	slot0_1:StopPlayback()

	slot3_1 = {
		name = slot1,
		onComplete = slot2
	}
	slot0_1.playback = slot3_1

	slot0_1.animator:Play(slot1, 0, 0)
	slot0_1.animator:Update(0)

	if slot0_1.playback ~= slot3_1 then
		return
	end

	if not slot2 then
		slot0_1:StopPlayback()

		return
	end

	slot3_1.timer = FrameTimer.New(function ()
		slot0_1:UpdatePlayback(slot3_1)
	end, 1, -1)

	slot3_1.timer:Start()
	slot0_1:UpdatePlayback(slot3_1)
end

slot0.OnShowFlush = function(slot0_1)
	if slot0_1.disposed then
		return
	end

	slot0_1:Play(slot0_1.inName, function ()
		slot0_1:Play(slot0_1.loopName)
	end)
end

slot0.SwitchOut = function(slot0, slot1_1)
	if slot0.disposed then
		return
	end

	slot0:Play(slot0.outName, function ()
		if slot1_1 then
			slot1_1()
		end
	end)
end

slot0.OnHideFlush = function(slot0)
	if slot0.disposed then
		return
	end

	slot0:StopPlayback()
end

slot0.Dispose = function(slot0)
	if slot0.disposed then
		return
	end

	slot0:StopPlayback()

	slot0.disposed = true
	slot0.animator = nil
end

return slot0
