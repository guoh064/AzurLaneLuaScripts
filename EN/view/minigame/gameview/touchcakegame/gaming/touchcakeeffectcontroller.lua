local slot0, slot1_0, slot2_0
slot0 = class("TouchCakeEffectController")
slot1_0 = nil
slot2_0 = 6

slot0.Ctor = function(slot0, slot1, slot2)
	slot1_0 = TouchCakeGameVo
	slot0._content = slot1
	slot0._event = slot2
	slot0._boomTf = slot1_0.GetTplItemFromPool("BoomTpl", slot0._content)
	slot0._boomSpineAnims = {}

	for slot6 = 1, slot2_0 do
		table.insert(slot0._boomSpineAnims, GetComponent(findTF(slot0._boomTf, "spine_" .. slot6), typeof(SpineAnimUI)))
	end
end

slot0.start = function(slot0)
	setActive(slot0._boomTf, false)

	slot0._boomTime = 0
	slot0._delayBoomTime = 0
end

slot0.step = function(slot0_1)
	local slot1, slot2, slot3, slot4
	slot1 = nil
	slot0_1._delayBoomTime, slot3 = slot0_1:countDelta(slot0_1._delayBoomTime)

	if slot3 then
		setActive(slot0_1._boomTf, true)
		pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot1_0.SFX_COUNT_CLICK3)

		for slot5, slot6 in ipairs(slot0_1._boomSpineAnims) do
			slot0_1:setAnimation(slot6, "action", nil, "normal")
		end
	end

	slot2 = nil
	slot0_1._boomTime, slot4 = slot0_1:countDelta(slot0_1._boomTime)

	if slot4 then
		slot0_1._boomTime = 0

		for slot6, slot7 in ipairs(slot0_1._boomSpineAnims) do
			slot0_1:setAnimation(slot7, "action_end", function ()
				if isActive(slot0_1._boomTf) then
					setActive(slot0_1._boomTf, false)
				end
			end)
		end
	end
end

slot0.countDelta = function(slot0, slot1)
	if slot1 and slot1 > 0 then
		slot1 = slot1 - slot1_0.deltaTime

		if slot1 <= 0 then
			return 0, true
		end
	end

	return slot1, false
end

slot0.stop = function(slot0)
	if isActive(slot0._boomTf) then
		for slot4, slot5 in ipairs(slot0._boomSpineAnims) do
			slot5:Pause()
		end
	end
end

slot0.resume = function(slot0)
	if isActive(slot0._boomTf) then
		for slot4, slot5 in ipairs(slot0._boomSpineAnims) do
			slot5:Resume()
		end
	end
end

slot0.clear = function(slot0)
end

slot0.showBoom = function(slot0, slot1, slot2)
	slot0._delayBoomTime = slot2
	slot0._boomTime = slot1
end

slot0.setAnimation = function(slot0, slot1_1, slot2, slot3_1, slot4_1)
	slot1_1:SetActionCallBack(nil)
	slot1_1:SetAction(slot2, 0)
	slot1_1:SetActionCallBack(function (slot0)
		if slot0 == "finish" then
			if slot4_1 then
				slot1_1:SetAction(slot4_1, 0)
			end

			slot1_1:SetActionCallBack(nil)

			if slot3_1 then
				slot3_1()
			end
		end
	end)
end

slot0.dispose = function(slot0)
end

return slot0
