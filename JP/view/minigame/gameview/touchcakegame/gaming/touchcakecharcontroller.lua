local slot0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0
slot0 = class("TouchCakeCharController")
slot1_0 = nil
slot2_0 = 1
slot3_0 = 2
slot4_0 = 3
slot5_0 = 4
slot6_0 = {
	315,
	-315
}

slot0.Ctor = function(slot0, slot1, slot2)
	slot1_0 = TouchCakeGameVo
	slot0._content = slot1
	slot0._event = slot2
	slot0._char = findTF(slot0._content, "char")
	slot0._charAnimUI = GetComponent(slot0._char, typeof(SpineAnimUI))
	slot0._guardEffectTf = findTF(slot0._char, "dangaota_wudihudun")
	slot0._effectDizziTf = findTF(slot0._char, "dangaota_xuanyun")
end

slot0.start = function(slot0)
	slot0.actionAble = true
	slot0.freezeTime = -1
	slot0.direct = -1
	slot0.guardTime = -1

	slot0:clearActionDelay()
	slot0:setAnimation(slot0._charAnimUI, slot0:getCharAnimName(slot3_0, slot0.direct))
	setActive(slot0._guardEffectTf, false)
	setActive(slot0._effectDizziTf, false)
end

slot0.step = function(slot0)
	local slot1, slot2, slot3, slot4
	slot0:applyActionDelay()

	slot1 = nil
	slot0.freezeTime, slot3 = slot0:countDelta(slot0.freezeTime)

	if slot3 then
		slot0:addActionDelay(slot3_0, function ()
		end, function ()
		end, 0)
		setActive(slot0._effectDizziTf, false)
	end

	slot2 = nil
	slot0.guardTime, slot4 = slot0:countDelta(slot0.guardTime)

	if slot4 then
		setActive(slot0._guardEffectTf, false)
	end
end

slot0.stop = function(slot0)
	if isActive(slot0._char) then
		slot0._charAnimUI:Pause()
	end
end

slot0.resume = function(slot0)
	if isActive(slot0._char) then
		slot0._charAnimUI:Resume()
	end
end

slot0.applyActionDelay = function(slot0)
	local slot2, slot4
	if slot0.actionDelay then
		local slot1_1
		slot1_1 = slot0.actionDelay

		if not slot1_1.start then
			slot1_1.start = true

			slot0:setAnimation(slot0._charAnimUI, slot1_1.action, function ()
				if not slot1_1.finish then
					slot1_1.finishCall()

					slot1_1.finish = true
				end
			end, function ()
				if slot1_1.actionCall then
					slot1_1.actionCall()
				end
			end)
		end

		if slot1_1.time and slot1_1.time >= 0 then
			slot2 = nil
			slot1_1.time, slot4 = slot0:countDelta(slot1_1.time)

			if slot4 and not slot1_1.finish then
				slot1_1.finishCall()

				slot1_1.finish = true
			end
		end
	end

	if slot0.actionDelay and slot0.actionDelay.finish then
		slot0.actionDelay = nil
	end

	if not slot0.actionDelay and #slot0.actionDelays > 0 then
		slot0.actionDelay = table.remove(slot0.actionDelays, 1)

		slot0:applyActionDelay()
	end
end

slot0.countDelta = function(slot0, slot1)
	if slot1 and slot1 >= 0 then
		slot1 = slot1 - slot1_0.deltaTime

		if slot1 <= 0 then
			return -1, true
		end
	end

	return slot1, false
end

slot0.getCharAnimName = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil
	slot3 = slot2 == 1 and "right" or "left"

	if slot1 == slot2_0 then
		slot3 = slot2 == 1 and "left" or "right"

		return "move_" .. slot3
	elseif slot1 == slot3_0 then
		return "stand_" .. slot3
	elseif slot1 == slot4_0 then
		return "wield_" .. slot3
	elseif slot1 == slot5_0 then
		return "yun_" .. slot3
	end

	warning("不存在的角色动画类型 =" .. tostring(slot1))

	return "move_" .. slot3
end

slot0.setAnimation = function(slot0, slot1_1, slot2, slot3_1, slot4_1)
	slot1_1:SetActionCallBack(nil)
	slot1_1:SetAction(slot2, 0)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "action" and slot4_1 then
			slot4_1()
		end

		if slot0 == "finish" then
			slot1_1:SetActionCallBack(nil)

			if slot3_1 then
				slot3_1()
			end
		end
	end)
end

slot0.onTouchLeft = function(slot0)
	if not slot0:getTouchAble() then
		return
	end

	slot0.actionAble = false

	slot0:touchAction(-1)
end

slot0.onTouchRight = function(slot0)
	if not slot0:getTouchAble() then
		return
	end

	slot0.actionAble = false

	slot0:touchAction(1)
end

slot0.touchAction = function(slot0_1, slot1)
	if slot0_1.direct ~= slot1 then
		slot0_1.direct = slot1

		slot0_1:hideEffect()
		slot0_1:addActionDelay(slot2_0, function ()
			local slot0
			slot0 = slot0_1

			slot0:showEffect()
			slot0_1._event(TouchCakeScene.EVENT_ACTION_WIELD, slot0_1.direct, function ()
			end)
		end, function ()
			slot0_1:setAnimation(slot0_1._charAnimUI, slot0_1:getCharAnimName(slot3_0, slot0_1.direct))
		end)
	else
		slot0_1:addActionDelay(slot4_0, function ()
			slot0_1._event(TouchCakeScene.EVENT_ACTION_WIELD, slot0_1.direct, function ()
			end)
		end, function ()
			slot0_1:setAnimation(slot0_1._charAnimUI, slot0_1:getCharAnimName(slot3_0, slot0_1.direct))
		end)
	end
end

slot0.addActionDelay = function(slot0, slot1, slot2, slot3, slot4)
	table.insert(slot0.actionDelays, {
		action = slot0:getCharAnimName(slot1, slot0.direct),
		time = slot4,
		actionCall = slot2,
		finishCall = slot3
	})
end

slot0.hideEffect = function(slot0)
	setActive(slot0._guardEffectTf, false)
	setActive(slot0._effectDizziTf, false)
end

slot0.showEffect = function(slot0)
	local slot1
	if slot0.freezeTime > 0 then
		setActive(slot0._effectDizziTf, true)

		slot1 = slot0._effectDizziTf.anchoredPosition
		slot1.x = slot0.direct == -1 and slot6_0[1] or slot6_0[2]
		slot0._effectDizziTf.anchoredPosition = slot1
	end

	if slot0.guardTime > 0 then
		setActive(slot0._guardEffectTf, true)

		slot1 = slot0._guardEffectTf.anchoredPosition
		slot1.x = slot0.direct == -1 and slot6_0[1] or slot6_0[2]
		slot0._guardEffectTf.anchoredPosition = slot1
	end
end

slot0.guard = function(slot0, slot1)
	slot0.guardTime = slot1

	slot0:showEffect()
end

slot0.getGuard = function(slot0)
	return slot0.guardTime and slot0.guardTime > 0
end

slot0.dizzi = function(slot0, slot1)
	if slot0.guardTime and slot0.guardTime > 0 then
		return false
	end

	slot0:clearActionDelay()

	slot0.freezeTime = slot1

	slot0:showEffect()
	slot0:addActionDelay(slot5_0, function ()
	end, function ()
	end)

	return true
end

slot0.getDirect = function(slot0)
	return slot0.direct
end

slot0.clearActionDelay = function(slot0)
	slot0.actionDelay = nil
	slot0.actionDelays = {}
end

slot0.getTouchAble = function(slot0)
	if slot0.actionDelay then
		return false
	end

	if slot0.freezeTime > 0 then
		return false
	end

	return true
end

slot0.clear = function(slot0)
end

slot0.dispose = function(slot0)
end

return slot0
