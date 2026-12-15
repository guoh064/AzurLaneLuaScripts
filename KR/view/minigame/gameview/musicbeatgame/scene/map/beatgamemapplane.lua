local slot0, slot1_0, slot2_0, slot3_0
slot0 = class("BeatGameMapPlane", import(".BeatGameMapBase"))
slot1_0 = 500
slot2_0 = 0.1
slot3_0 = 20

slot0.onInit = function(slot0_1)
	slot0_1.touchTf = findTF(slot0_1._tf, "touch")
	slot0_1.flapTf = findTF(slot0_1._tf, "flap")
	slot0_1.touchTrigger = GetOrAddComponent(slot0_1.touchTf, typeof(EventTriggerListener))
	slot0_1.flapTrigger = GetOrAddComponent(slot0_1.flapTf, typeof(EventTriggerListener))

	slot0_1.touchTrigger:AddPointDownFunc(function ()
		slot0_1:keyTrigger("catch", "item_touch", "touch")
	end)
	slot0_1.flapTrigger:AddPointDownFunc(function ()
		slot0_1:keyTrigger("refuse", "item_flap", "flap")
	end)
	slot0_1._event:bind(MusicBeatGameEvent.KEY_CODE_DOWN, function (slot0, slot1, slot2)
		if slot1 == KeyCode.A then
			slot0_1:keyTrigger("refuse", "item_flap", "flap")
		elseif slot1 == KeyCode.D then
			slot0_1:keyTrigger("catch", "item_touch", "touch")
		end
	end)

	slot0_1.leftSpine = GetComponent(findTF(slot0_1._tf, "char_left/ad/char"), typeof(SpineAnimUI))
	slot0_1.leftSpineSkeleton = findTF(slot0_1._tf, "char_left/ad/char"):GetComponent("SkeletonGraphic")
	slot0_1.rightSpine = GetComponent(findTF(slot0_1._tf, "char_right/ad/char"), typeof(SpineAnimUI))
	slot0_1.rightSpineSkeleton = findTF(slot0_1._tf, "char_right/ad/char"):GetComponent("SkeletonGraphic")
	slot0_1.emojiTf = findTF(slot0_1._tf, "emoji")

	setActive(slot0_1.emojiTf, false)

	slot0_1.beatCount = findTF(slot0_1._tf, "beat_count")

	setActive(slot0_1.beatCount, true)
	slot0_1:initData()
	slot0_1:initPosition()
	slot0_1:initItemMap()
end

slot0.initData = function(slot0)
	slot0.dymItems = {}
	slot0.itemMap = {}
	slot0.itemFinalMap = {}
end

slot0.initPosition = function(slot0)
	slot0.content = findTF(slot0._tf, "content")
	slot0.startTf = findTF(slot0._tf, "content/start")
	slot0.endTf = findTF(slot0._tf, "content/end")
	slot0.startPosition = slot0.startTf.anchoredPosition
end

slot0.initItemMap = function(slot0)
	local slot1, slot6
	slot1 = slot0._data.items

	for slot5 = 1, #slot1 do
		slot6 = slot1[slot5].track_key

		if slot0.itemMap[slot6] == nil then
			slot0.itemMap[slot6] = {}
		elseif slot0.itemFinalMap[slot6] == nil then
			slot0.itemFinalMap[slot6] = {}
		end

		if slot1[slot5].final then
			table.insert(slot0.itemFinalMap[slot6], slot1[slot5])
		else
			table.insert(slot0.itemMap[slot6], slot1[slot5])
		end
	end
end

slot0.createDymItem = function(slot0, slot1)
	slot2 = slot1.track
	slot4 = slot0:getItemData(slot2.key_flag, slot1.final)
	slot5 = slot0:createItemTf(slot4.prefab)
	slot6 = GetComponent(slot5, typeof(Animator))
	slot6.speed = 1

	table.insert(slot0.dymItems, {
		check = true,
		data = slot4,
		tf = slot5,
		anim = slot6,
		track = slot2
	})
end

slot0.getItemData = function(slot0, slot1, slot2)
	local slot3
	slot3 = nil
	slot3 = (not slot2 or slot0.itemFinalMap[slot1]) and slot0.itemMap[slot1]

	return slot3[math.random(1, #slot3)]
end

slot0.createItemTf = function(slot0, slot1)
	slot2 = tf(instantiate(findTF(slot0._tf, slot1)))

	setParent(slot2, slot0.content)
	setActive(slot2, false)

	slot2.anchoredPosition = slot0.startTf.anchoredPosition

	return slot2
end

slot0.keyTrigger = function(slot0_1, slot1, slot2_1, slot3_1)
	if slot0_1.finalEnd then
		return
	end

	if slot0_1.triggerCd then
		return
	end

	slot0_1.triggerCd = slot2_0

	slot0_1:setCharAnimation(slot0_1.leftSpine, slot1, 0, function ()
		slot0_1:setCharAnimation(slot0_1.leftSpine, "idle", 0)
		slot0_1.leftSpineSkeleton:Update(Time.deltaTime)
	end, function ()
		local slot1, slot0_2
		slot0_2 = slot0_1:getCheckDymItem()

		if slot0_2 then
			slot1 = slot0_1._event

			slot1:emit(MusicBeatGameEvent.TRACK_EVENT_MATCH, slot0_2.track, function (slot0, slot1)
				local slot2
				if slot0 then
					slot0_2.trigger = true
					slot0_2.anim.speed = 1

					slot0_2.anim:Play(slot2_1, -1)

					if slot0_2.data.act == slot3_1 then
						slot0_2.typeMatch = true

						slot0_1._event:emit(MusicBeatGameEvent.ADD_SCORE, {
							num = slot0_2.data.score
						})
						slot0_1:setEmoji("success")
						slot0_1:changeLife(1)
					else
						if slot0_2.data.act == "flap" and slot3_1 ~= "flap" then
							slot0_2.typeMatch = false

							slot0_1:setCharAnimation(slot0_1.leftSpine, "shock", 0, function ()
								slot0_1:setCharAnimation(slot0_1.leftSpine, "idle", 0)
							end)
							slot0_1:changeLife(-1)
						end

						slot0_1:setEmoji("fail")
					end

					slot2 = nil

					if slot0_2.typeMatch then
						if slot0_2.data.act == "flap" then
							slot2 = MusicBeatGameConst.sfx_plane_success_hit
						elseif slot0_2.data.act == "touch" then
							slot2 = MusicBeatGameConst.sfx_plane_success_touch
						end
					elseif slot0_2.data.act == "flap" then
						slot2 = MusicBeatGameConst.sfx_plane_faild_hit
					elseif slot0_2.data.act == "touch" then
						slot2 = MusicBeatGameConst.sfx_plane_faild_touch
					end

					if slot2 then
						print("play Effect sound " .. slot2)
						pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2)
					end
				end
			end)
		end
	end)
end

slot0.onStart = function(slot0_1)
	slot0_1.triggerCd = nil
	slot0_1.finalEnd = false

	onNextTick(function ()
		if slot0_1.leftSpine then
			slot0_1.leftSpine:Resume()
		end

		if slot0_1.rightSpine then
			slot0_1.rightSpine:Resume()
		end
	end)

	slot0_1.lifeCount = slot3_0

	slot0_1:changeLife(0)
	slot0_1:setCharAnimation(slot0_1.leftSpine, "idle", 0, function ()
	end, function ()
	end)
	slot0_1:setCharAnimation(slot0_1.rightSpine, "idle", 0, function ()
	end, function ()
	end)
end

slot0.onStartTrack = function(slot0, slot1)
	slot0:createDymItem(slot1)
end

slot0.onStep = function(slot0_1)
	local slot1, slot6, slot7, slot8, slot9, slot10
	if slot0_1.triggerCd then
		slot0_1.triggerCd = slot0_1.triggerCd - slot0_1._gameVo.deltaTime

		if slot0_1.triggerCd <= 0 then
			slot0_1.triggerCd = nil
		end
	end

	slot1 = slot0_1._gameVo:getCriInfoTime()

	if slot1 ~= -1 then
		for slot5 = #slot0_1.dymItems, 1, -1 do
			slot6 = slot0_1.dymItems[slot5]

			if slot6 then
				slot7 = slot6.data.distance_time
				slot8 = slot6.track.begin_time
				slot9 = slot8 - slot1

				if slot6.active then
					if slot8 <= slot1 and slot1_0 < slot1 - slot8 then
						slot6.active = false
						slot6.remove = true
					end

					if slot6.check and not slot6.trigger and MusicBeatGameConst.beat_offset < slot1 - slot8 then
						slot6.check = false

						if not slot6.trigger then
							slot0_1:setEmoji("miss")

							if slot6.data.act == "flap" then
								slot0_1:changeLife(-1)
							end
						end
					end
				elseif slot6.remove == true then
					if slot6.data.final then
						slot0_1.finalEnd = true
						slot10 = nil
						slot10 = slot6.typeMatch and "final_correct" or "final_wrong"

						slot0_1:setCharAnimation(slot0_1.leftSpine, slot10, 0, function ()
							slot0_1.leftSpine:Pause()
						end)
						slot0_1:setCharAnimation(slot0_1.rightSpine, slot10, 0, function ()
							slot0_1.rightSpine:Pause()
						end)
					end

					slot10 = table.remove(slot0_1.dymItems, slot5)

					Destroy(slot10.tf)

					slot10.tf = nil
					slot10.anim = nil
					slot10.track = nil

					return
				elseif slot9 > 0 and slot9 <= slot7 then
					slot0_1:activeDymItem(slot6)
				elseif not slot6.throw and slot9 > 0 and slot9 <= slot7 + 100 then
					slot6.throw = true

					slot0_1:setCharAnimation(slot0_1.rightSpine, "throw", 0, function ()
						slot0_1:setCharAnimation(slot0_1.rightSpine, "idle", 0, nil, nil)
					end, nil)
				elseif slot9 <= slot7 / 2 or slot8 <= slot1 and not slot6.active then
					slot6.remove = true
				end
			else
				warning("dymitem == nil")
			end
		end
	end
end

slot0.onStop = function(slot0)
	local slot5
	for slot4 = 1, #slot0.dymItems do
		slot5 = slot0.dymItems[slot4].anim

		if slot5 then
			slot5.speed = 0
		end
	end
end

slot0.onResume = function(slot0)
	local slot5
	for slot4 = 1, #slot0.dymItems do
		slot5 = slot0.dymItems[slot4].anim

		if slot5 then
			slot5.speed = 1
		end
	end
end

slot0.changeLife = function(slot0, slot1)
	slot0.lifeCount = slot0.lifeCount + slot1

	if slot0.lifeCount <= 0 then
		slot0._event:emit(MusicBeatGameEvent.GAME_OVER)
	end

	setText(findTF(slot0.beatCount, "text"), slot0.lifeCount)
end

slot0.setEmoji = function(slot0, slot1)
	setActive(slot0.emojiTf, false)
	slot0:setChildVisible(findTF(slot0.emojiTf, "ad"), false)

	if slot1 then
		setActive(slot0.emojiTf, true)
		setActive(findTF(slot0.emojiTf, "ad/" .. slot1), true)
	end
end

slot0.setChildVisible = function(slot0, slot1, slot2)
	for slot6 = 1, slot1.childCount do
		setActive(slot1:GetChild(slot6 - 1), slot2)
	end
end

slot0.getCheckDymItem = function(slot0)
	local slot5
	for slot4 = 1, #slot0.dymItems do
		slot5 = slot0.dymItems[slot4]

		if slot5.check and not slot5.trigger then
			return slot5
		end
	end

	return nil
end

slot0.activeDymItem = function(slot0, slot1)
	setActive(slot1.tf, true)

	slot1.active = true

	slot1.anim:Play("item_fly", -1, 0)

	slot1.anim.speed = 1
end

slot0.setCharAnimation = function(slot0, slot1_1, slot2, slot3, slot4_1, slot5_1)
	if slot1_1 then
		slot1_1:SetActionCallBack(nil)
		slot1_1:SetActionCallBack(function (slot0)
			if slot0 == "finish" and slot4_1 then
				slot1_1:SetActionCallBack(nil)
				slot4_1()
			elseif slot0 == "action" and slot5_1 then
				slot5_1()
			end
		end)
	end

	if slot1_1 == slot0.leftSpine then
		print("set action" .. slot2)
	end

	slot1_1:SetAction(slot2, slot3)
end

slot0.onClear = function(slot0)
	for slot4 = 1, #slot0.dymItems do
		if slot0.dymItems[slot4].tf then
			Destroy(slot0.dymItems[slot4].tf)

			slot0.dymItems[slot4].tf = nil
			slot0.dymItems[slot4].anim = nil
		end
	end

	slot0.dymItems = {}
end

slot0.onDispose = function(slot0)
end

return slot0
