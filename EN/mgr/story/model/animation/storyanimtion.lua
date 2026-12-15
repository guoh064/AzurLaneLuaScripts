slot0 = class("StoryAnimtion")

slot0.GetLoader = function(slot0)
	return pg.AutoLoaderMgr.GetInstance():GetBaseLoader()
end

slot0.Ctor = function(slot0)
	slot0.tweens = {}
	slot0.timers = {}
	slot0.timeScale = 1
end

slot0.SetTimeScale = function(slot0, slot1)
	slot0.timeScale = slot1
end

slot0.moveLocal = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1, slot7_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.moveLocal(slot1_1.gameObject, slot3_1, slot4_1 * slot0_1.timeScale)

		slot0:setFrom(slot2_1)

		if slot7_1 then
			slot0:setOnComplete(System.Action(slot7_1))
		end

		if slot6_1 then
			slot0:setEase(slot6_1)
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.moveLocalPath = function(slot0_1, slot1_1, slot2, slot3_1, slot4, slot5_1, slot6_1)
	local slot7_1
	if #slot2 <= 3 then
		slot0_1:moveLocal(slot1_1, slot2[1], slot2[#slot2], slot3_1, slot4, slot5_1, slot6_1)

		return
	end

	slot7_1 = System.Array.CreateInstance(typeof(UnityEngine.Vector3), #slot2)

	for slot11, slot12 in ipairs(slot2) do
		slot7_1[slot11 - 1] = slot12
	end

	slot0_1:DelayCall(slot4, function ()
		local slot0
		slot0 = LeanTween.moveLocal(slot1_1.gameObject, slot7_1, slot3_1 * slot0_1.timeScale)

		if slot6_1 then
			slot0:setOnComplete(System.Action(slot6_1))
		end

		if slot5_1 then
			slot0:setEase(slot5_1)
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenMove = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.move(rtf(slot1_1), slot2_1, slot3_1 * slot0_1.timeScale)

		if slot4_1 > 1 then
			slot0:setLoopPingPong(slot4_1)
		end

		if slot6_1 then
			slot0:setOnComplete(System.Action(slot6_1))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenScale = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4, slot5_1)
	slot0_1:DelayCall(slot4, function ()
		local slot0
		slot0 = LeanTween.scale(rtf(slot1_1), slot2_1, slot3_1 * slot0_1.timeScale)

		if slot5_1 then
			slot0:setOnComplete(System.Action(slot5_1))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenRotate = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.rotate(rtf(slot1_1), slot2_1, slot3_1 * slot0_1.timeScale):setLoopPingPong(slot4_1)

		if slot6_1 then
			slot0:setOnComplete(System.Action(slot6_1))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenValueForcanvasGroup = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.value(go(slot1_1), slot2_1, slot3_1, slot4_1 * slot0_1.timeScale)
		slot0 = slot0:setOnUpdate(System.Action_float(function (slot0)
			slot1_1.alpha = slot0
		end))

		if slot6_1 then
			slot0:setOnComplete(System.Action(slot6_1))
		end

		table.insert(slot0_1.tweens, slot1_1.gameObject.transform)
	end)
end

slot0.TweenValue = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1, slot7_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.value(go(slot1_1), slot2_1, slot3_1, slot4_1 * slot0_1.timeScale):setOnUpdate(System.Action_float(slot6_1))

		if slot7_1 then
			slot0:setOnComplete(System.Action(function ()
				if slot7_1 then
					slot7_1()
				end
			end))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenValueWithEase = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1, slot7_1, slot8_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.value(go(slot1_1), slot2_1, slot3_1, slot4_1 * slot0_1.timeScale):setOnUpdate(System.Action_float(slot7_1)):setEase(slot6_1)

		if slot8_1 then
			slot0:setOnComplete(System.Action(function ()
				if slot8_1 then
					slot8_1()
				end
			end))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenValueLoop = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1, slot7_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.value(go(slot1_1), slot2_1, slot3_1, slot4_1 * slot0_1.timeScale):setOnUpdate(System.Action_float(slot6_1)):setLoopClamp()

		if slot7_1 then
			slot0:setOnComplete(System.Action(function ()
				if slot7_1 then
					slot7_1()
				end
			end))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenTextAlpha = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4, slot5_1)
	slot0_1:DelayCall(slot4, function ()
		local slot0
		slot0 = LeanTween.textAlpha(slot1_1, slot2_1, (slot3_1 or 1) * slot0_1.timeScale)

		if slot5_1 then
			slot0:setOnComplete(System.Action(slot5_1))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenAlpha = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.alpha(slot1_1, slot3_1, slot4_1 * slot0_1.timeScale):setFrom(slot2_1)

		if slot6_1 then
			slot0:setOnComplete(System.Action(slot6_1))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenMovex = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1, slot7_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.moveX(slot1_1, slot2_1, slot4_1 * slot0_1.timeScale):setFrom(slot3_1)

		if slot6_1 then
			slot0:setLoopPingPong(slot6_1)
		end

		if slot7_1 then
			slot0:setOnComplete(System.Action(slot7_1))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.TweenMovey = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1, slot5, slot6_1, slot7_1)
	slot0_1:DelayCall(slot5, function ()
		local slot0
		slot0 = LeanTween.moveY(slot1_1, slot2_1, slot4_1 * slot0_1.timeScale):setFrom(slot3_1)

		if slot6_1 then
			slot0:setLoopPingPong(slot6_1)
		end

		if slot7_1 then
			slot0:setOnComplete(System.Action(slot7_1))
		end

		table.insert(slot0_1.tweens, slot1_1)
	end)
end

slot0.IsTweening = function(slot0, slot1)
	return LeanTween.isTweening(slot1)
end

slot0.CancelTween = function(slot0, slot1)
	if slot0:IsTweening(slot1) then
		LeanTween.cancel(slot1)
	end
end

slot0.DelayCall = function(slot0_1, slot1, slot2_1)
	if not slot1 or slot1 <= 0 then
		slot2_1()

		return
	end

	slot0_1.timers[slot2_1] = StoryTimer.New(function ()
		slot0_1.timers[slot2_1]:Stop()

		slot0_1.timers[slot2_1] = nil

		slot2_1()
	end, slot1 * slot0_1.timeScale, 1)

	slot0_1.timers[slot2_1]:Start()
end

slot0.UnscaleDelayCall = function(slot0_1, slot1, slot2_1)
	if slot1 <= 0 then
		slot2_1()

		return
	end

	slot0_1.timers[slot2_1] = StoryTimer.New(function ()
		slot0_1.timers[slot2_1]:Stop()

		slot0_1.timers[slot2_1] = nil

		slot2_1()
	end, slot1, 1)

	slot0_1.timers[slot2_1]:Start()
end

slot0.CreateDelayTimer = function(slot0, slot1, slot2)
	if slot1 == 0 then
		slot2()

		return nil
	end

	slot3 = StoryTimer.New(slot2, slot1 * slot0.timeScale, 1)

	slot3:Start()

	return slot3
end

slot0.PauseAllTween = function(slot0)
	for slot4, slot5 in ipairs(slot0.tweens) do
		if not IsNil(slot5) and slot0:IsTweening(slot5.gameObject) then
			LeanTween.pause(slot5.gameObject)
		end
	end
end

slot0.ResumeAllTween = function(slot0)
	for slot4, slot5 in ipairs(slot0.tweens) do
		if not IsNil(slot5) then
			LeanTween.resume(slot5.gameObject)
		end
	end
end

slot0.PauseAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Pause()
	end
end

slot0.ResumeAllTimer = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Resume()
	end
end

slot0.ResumeAllAnimation = function(slot0)
	slot0:ResumeAllTween()
	slot0:ResumeAllTimer()
end

slot0.PauseAllAnimation = function(slot0)
	slot0:PauseAllTween()
	slot0:PauseAllTimer()
end

slot0.ClearAllTween = function(slot0)
	for slot4, slot5 in ipairs(slot0.tweens) do
		if not IsNil(slot5) and slot0:IsTweening(slot5.gameObject) then
			LeanTween.cancel(slot5.gameObject)
		end
	end

	slot0.tweens = {}
end

slot0.ClearAllTimers = function(slot0)
	for slot4, slot5 in pairs(slot0.timers) do
		slot5:Stop()
	end

	slot0.timers = {}
end

slot0.ClearTimer = function(slot0, slot1)
	if slot1 and slot0.timers[slot1] then
		slot0.timers[slot1]:Stop()

		slot0.timers[slot1] = nil
	end
end

slot0.ClearAnimation = function(slot0)
	slot0:ClearAllTween()
	slot0:ClearAllTimers()
end

return slot0
