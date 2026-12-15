local slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot12_0, slot13_0, slot14_0, slot15_0, slot16_0, slot17_0, slot18_0, slot19_0, slot20_0, slot21_0, slot22_0, slot23_0, slot24_0, slot25_0, slot26_0, slot27_0, slot28_0, slot29_0, slot30_0, slot31_0, slot32_0, slot33_0, slot34_0, slot35_0, slot36_0, slot37_0, slot38_0, slot39_0, slot40_0, slot41_0
slot0_0 = class("IdolMasterView", import("..BaseMiniGameView"))
slot1_0 = {
	"idom-THEIDOLM@STER",
	"idom-GOMYWAY"
}
slot2_0 = "event:/ui/ddldaoshu2"
slot3_0 = 120
slot4_0 = 100
slot5_0 = 15
slot6_0 = {
	{
		30,
		1
	},
	{
		60,
		1
	},
	{
		90,
		3
	},
	{
		120,
		4
	}
}
slot7_0 = {
	"OUXIANGDASHIRICHANG1",
	"",
	"OUXIANGDASHIRICHANG2",
	"",
	"OUXIANGDASHIRICHANG3",
	"",
	"OUXIANGDASHIRICHANG4"
}
slot8_0 = false
slot9_0 = {
	{
		10700011,
		10700010
	},
	{
		10700021,
		10700020
	},
	{
		10700031,
		10700030
	},
	{
		10700041,
		10700040
	},
	{
		10700051,
		10700050
	}
}
slot10_0 = {
	{
		10700061,
		10700060
	},
	{
		10700071,
		10700070
	}
}
slot11_0 = "EVENT_SEND_GIFT"
slot12_0 = "EVENT_FANS_ACTION"
slot13_0 = {
	1,
	2,
	3,
	4,
	5,
	6
}
slot14_0 = {
	1,
	2
}
slot15_0 = {
	3,
	4,
	5,
	6
}
slot16_0 = 3
slot17_0 = "event_bow"
slot18_0 = "event_hello"
slot19_0 = "event_stand"
slot20_0 = "normal"
slot21_0 = "work"
slot22_0 = "wrong"
slot23_0 = "end1"
slot24_0 = "end2"
slot25_0 = "gift"
slot26_0 = "normal"
slot27_0 = "walk"
slot28_0 = 3
slot29_0 = "type_fans_fail"
slot30_0 = "type_fans_success"
slot31_0 = 4
slot32_0 = {
	Vector3(160, 160),
	Vector3(160, -30),
	Vector3(160, -210),
	Vector3(160, -400)
}
slot33_0 = 200
slot34_0 = "是否继续游戏？"
slot35_0 = "是否退出游戏?"
slot36_0 = "本次得分 :"
slot37_0 = "最高得分 :"
slot38_0 = "分数 :"

slot39_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		Ctor = function (slot0_2)
			local slot5, slot7, slot8, slot1_2
			slot0_2._giftTf = slot0_1
			slot0_2._event = slot2_1
			slot0_2._workerTf = slot1_1
			slot1_2 = "jiu-work"
			slot5 = true
			slot0_2.requestGift = slot0_2._loader:GetSpineChar(slot1_2, slot5, function (slot0)
				local slot1
				slot0.transform.localScale = Vector3.one
				slot0.transform.localPosition = Vector3.zero

				slot0.transform:SetParent(slot0_2._workerTf, false)

				slot1 = slot0:GetComponent(typeof(SpineAnimUI))
				slot0_2.wokerSpine = {
					model = slot0,
					anim = slot1,
					name = slot1_2
				}

				slot0_2:changeWorkerAction(slot20_0, 0, nil)
			end)
			slot0_2.selectedGifts = {}
			slot0_2.gifts = {}
			slot0_2.delegateGifts = {}

			for slot5 = 1, #slot13_0 do
				local slot6_2
				slot6_2 = slot5
				slot7 = findTF(slot0_2._giftTf, slot13_0[slot5])

				table.insert(slot0_2.gifts, {
					tf = slot7,
					index = slot5
				})

				slot8 = GetOrAddComponent(slot7, "EventTriggerListener")

				slot8:AddPointDownFunc(function (slot0, slot1)
					slot0_2:selectGift(slot6_2)
				end)
				table.insert(slot0_2.delegateGifts, slot8)
			end

			slot0_2:updateSelected()
		end,
		changeWorkerAction = function (slot0_2, slot1, slot2_2, slot3_2)
			slot0_2.wokerSpine.anim:SetActionCallBack(nil)
			slot0_2.wokerSpine.anim:SetAction(slot1, 0)
			slot0_2.wokerSpine.anim:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					if slot2_2 == 1 then
						slot0_2.wokerSpine.anim:SetActionCallBack(nil)
						slot0_2.wokerSpine.anim:SetAction(slot20_0, 0)
					end

					if slot3_2 then
						slot3_2()
					end
				end
			end)

			if slot2_2 ~= 1 and slot3_2 then
				slot3_2()
			end
		end,
		selectGift = function (slot0_2, slot1)
			local slot2, slot6
			if table.contains(slot14_0, slot1) then
				for slot5 = #slot0_2.selectedGifts, 1, -1 do
					slot6 = slot0_2.selectedGifts[slot5]

					if table.contains(slot14_0, slot6) and slot6 ~= slot1 then
						table.remove(slot0_2.selectedGifts, slot5)
					end
				end
			elseif #slot0_2.selectedGifts == 2 and not table.contains(slot0_2.selectedGifts, slot1) then
				slot2 = false

				for slot6 = 1, #slot0_2.selectedGifts do
					if table.contains(slot14_0, slot0_2.selectedGifts[slot6]) then
						slot2 = true

						break
					end
				end

				if not slot2 then
					table.remove(slot0_2.selectedGifts, 1)
				end
			end

			slot2 = 0

			for slot6 = 1, #slot0_2.selectedGifts do
				if slot0_2.selectedGifts[slot6] == slot1 then
					slot2 = slot6
				end
			end

			if slot2 == 0 then
				table.insert(slot0_2.selectedGifts, slot1)
				slot0_2:moveJiujiu(slot1)
				slot0_2:changeWorkerAction(slot21_0, 1)
			else
				table.remove(slot0_2.selectedGifts, slot2)
			end

			if slot16_0 <= #slot0_2.selectedGifts then
				slot0_2._event:emit(slot11_0, Clone(slot0_2.selectedGifts), function (slot0, slot1)
					if not slot0 then
						slot0_2:changeWorkerAction(slot22_0, 1)
					else
						slot0_2:changeWorkerAction(slot20_0, 0, nil)
					end

					slot0_2:moveJiujiu(-1, slot1)
				end)

				slot0_2.selectedGifts = {}
			end

			slot0_2:updateSelected()
		end,
		start = function (slot0)
			slot0.selectedGifts = {}

			slot0:updateSelected()
		end,
		updateSelected = function (slot0)
			for slot4 = 1, #slot0.gifts do
				if table.contains(slot0.selectedGifts, slot0.gifts[slot4].index) then
					setActive(findTF(slot0.gifts[slot4].tf, "selected"), true)
				else
					setActive(findTF(slot0.gifts[slot4].tf, "selected"), false)
				end
			end
		end,
		moveJiujiu = function (slot0, slot1, slot2)
			local slot3, slot4
			if slot1 == -1 then
				slot0._workerTf.localScale = Vector3.New(-1, 1, 1)

				if slot2 and slot2 > 0 then
					slot3 = Clone(slot32_0[slot2])
					slot3.x = -100
					slot0._workerTf.anchoredPosition = slot3
				else
					slot0._workerTf.anchoredPosition = Vector3.New(-290, 30, 0)
				end
			else
				slot4 = slot0._workerTf.parent:InverseTransformPoint(slot0.gifts[slot1].tf.position)
				slot4.x = slot4.x + 150
				slot4.y = slot4.y - 50
				slot0._workerTf.anchoredPosition = slot4
				slot0._workerTf.localScale = Vector3.New(1, 1, 1)
			end
		end,
		destroy = function (slot0)
			if slot0.delegateGifts and #slot0.delegateGifts > 0 then
				for slot4 = 1, #slot0.delegateGifts do
					ClearEventTrigger(slot0.delegateGifts[slot4])
				end

				slot0.delegateGifts = {}
			end

			if slot0.requestGift then
				slot0._loader:CancelRequest(slot0.requestGift)

				slot0.requestGift = nil
			end
		end
	}

	slot3:Ctor()

	return slot3
end

slot40_0 = function(slot0_1, slot1_1, slot2_1)
	local slot3
	slot3 = {
		Ctor = function (slot0)
			slot0._groupTf = slot0_1
			slot0._groupIndex = slot1_1
			slot0._groupTf.anchoredPosition = slot32_0[slot1_1]
			slot0._event = slot2_1
			slot0.modelData = {}

			SetActive(slot0._groupTf, true)

			slot0.fans = {}
			slot0.wantedData = {}
		end,
		createIdol = function (slot0_2, slot1_2, slot2_2)
			if slot0_2.requestIdol then
				slot0_2._loader:CancelRequest(slot0_2.requestIdol)

				slot0_2.requestIdol = nil
			end

			slot0_2.requestIdol = slot0_2._loader:GetSpineChar(Ship.New({
				configId = slot1_2,
				skin_id = slot2_2
			}):getPrefab(), true, function (slot0)
				local slot1
				slot0.transform.localScale = Vector3.one
				slot0.transform.localPosition = Vector3.zero

				slot0.transform:SetParent(findTF(slot0_2._groupTf, "idolPos"), false)

				slot1 = slot0:GetComponent(typeof(SpineAnimUI))
				slot0_2.modelData = {
					model = slot0,
					id = slot1_2,
					skinId = slot2_2,
					anim = slot1
				}

				slot0_2:changeCharAction(slot19_0, 0, nil)
			end)
		end,
		getFansAmount = function (slot0)
			return #slot0.fans
		end,
		changeCharAction = function (slot0_2, slot1, slot2_2, slot3_2)
			if slot0_2.modelData.actionName == slot1 then
				return
			end

			slot0_2.modelData.actionName = slot1

			slot0_2.modelData.anim:SetActionCallBack(nil)
			slot0_2.modelData.anim:SetAction(slot1, 0)
			slot0_2.modelData.anim:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					if slot2_2 == 1 then
						slot0_2.modelData.anim:SetActionCallBack(nil)
						slot0_2.modelData.anim:SetAction(slot19_0, 0)
					end

					if slot3_2 then
						slot3_2()
					end
				end
			end)

			if slot2_2 ~= 1 and slot3_2 then
				slot3_2()
			end
		end,
		createFans = function (slot0, slot1)
			local slot2_2, slot3_2
			SetActive(slot1, true)
			SetParent(slot1, findTF(slot0._groupTf, "fansPos"))

			if #slot0.fans > 0 then
				slot2_2 = slot0.fans[#slot0.fans].tf.anchoredPosition
				slot2_2.x = slot2_2.x + slot33_0 + math.random() * 200 + 150
				slot1.anchoredPosition = Vector3.New(slot2_2.x, slot2_2.y, slot2_2.z)
			else
				slot1.anchoredPosition = Vector3.New((#slot0.fans + 1) * slot33_0 + 200, 0, 0)
			end

			setActive(findTF(slot1, "wanted"), false)
			table.insert(slot0.fans, {
				tf = slot1,
				speed = math.random() * 50 + 200
			})

			slot2_2 = slot0.fans[#slot0.fans]
			slot3_2 = "jiu-fan" .. math.random(1, 4)
			slot2_2.request = slot0._loader:GetSpineChar(slot3_2, true, function (slot0)
				local slot1
				slot0.transform.localScale = Vector3.one
				slot0.transform.localPosition = Vector3.zero

				slot0.transform:SetParent(findTF(slot2_2.tf, "spinePos"), false)

				slot1 = slot0:GetComponent(typeof(SpineAnimUI))
				slot2_2.modelData = {
					model = slot0,
					anim = slot1,
					modelName = slot3_2
				}
			end)
		end,
		changeFansAction = function (slot0, slot1_2, slot2, slot3_2, slot4_2)
			if not slot1_2.modelData or slot1_2.modelData.actionName == slot2 then
				return
			end

			slot1_2.modelData.actionName = slot2

			slot1_2.modelData.anim:SetActionCallBack(nil)
			slot1_2.modelData.anim:SetAction(slot2, 0)
			slot1_2.modelData.anim:SetActionCallBack(function (slot0)
				if slot0 == "finish" then
					if slot3_2 == 1 then
						slot1_2.modelData.anim:SetActionCallBack(nil)
						slot1_2.modelData.anim:SetAction(slot26_0, 0)
					end

					if slot4_2 then
						slot4_2()
					end
				end
			end)

			if slot3_2 ~= 1 and slot4_2 then
				slot4_2()
			end
		end,
		getWantedGifts = function (slot0)
			if #slot0.fans > 0 and slot0.fans[1].gifts and not slot0.fans[1].leave then
				return slot0.fans[1].gifts
			end

			return nil
		end,
		clearFans = function (slot0)
			for slot4, slot5 in ipairs(slot0.fans) do
				if slot5.request then
					slot0._loader:CancelRequest(slot5.request)

					slot5.request = nil
				end

				Destroy(slot5.tf)
			end

			slot0.fans = {}
		end,
		start = function (slot0)
		end,
		step = function (slot0_2, slot1)
			local slot2, slot6, slot7, slot8
			slot0_2.stepTime = slot1

			for slot5 = #slot0_2.fans, 1, -1 do
				slot6 = slot0_2.fans[slot5]
				slot7 = slot6.tf
				slot8 = slot6.tf.anchoredPosition

				if slot8.x > (slot5 - 1) * slot33_0 then
					slot8.x = slot8.x - slot6.speed * Time.deltaTime
					slot6.tf.anchoredPosition = slot8

					slot0_2:changeFansAction(slot6, slot27_0, 0, nil)
				elseif slot5 == 1 and not slot6.leave then
					if slot6.gifts == nil then
						slot6.gifts = slot0_2:createWantedGifts()
						slot6.time = slot1 + slot5_0

						setImageSprite(findTF(slot6.tf, "score/pack"), LoadSprite("ui/minigameui/idolmasterui_atlas", "pack" .. slot6.gifts[1]))
						slot0_2:changeFansAction(slot6, slot25_0, 0, nil)
						slot0_2:changeCharAction(slot18_0, 1, function ()
							slot0_2:changeCharAction(slot19_0, 0, nil)
						end)
					end
				elseif not slot6.leave then
					slot0_2:changeFansAction(slot6, slot26_0, 0, nil)
				end
			end

			if #slot0_2.fans > 0 then
				slot2 = slot0_2.fans[1]

				if slot2.time and slot2.time < slot1 and not slot2.leave then
					slot2.leave = true

					slot0_2:fanLeave(slot2, slot29_0, function ()
						table.remove(slot0_2.fans, 1)
					end)
				else
					slot0_2:showFansWanted(slot2)
				end

				slot2.tf:SetSiblingIndex(#slot0_2.fans - 1)
			end
		end,
		showFansWanted = function (slot0, slot1)
			local slot2, slot3, slot4, slot5
			if slot1.leave then
				return
			end

			slot2 = slot1.time

			if not slot2 then
				return
			end

			slot3 = math.ceil(slot2 - slot0.stepTime) < 0 and 0 or slot2 - slot0.stepTime
			slot4 = slot1.gifts
			slot5 = slot3 <= 5

			setActive(findTF(slot1.tf, "wanted"), true)
			setActive(findTF(slot1.tf, "wanted/bg1"), not slot5)
			setActive(findTF(slot1.tf, "wanted/bgTime1"), not slot5)
			setActive(findTF(slot1.tf, "wanted/time1"), not slot5)
			setActive(findTF(slot1.tf, "wanted/bg2"), slot5)
			setActive(findTF(slot1.tf, "wanted/bgTime2"), slot5)
			setActive(findTF(slot1.tf, "wanted/time2"), slot5)

			if slot3 < 0 then
				slot3 = 0
			end

			setText(findTF(slot1.tf, "wanted/time1"), math.abs(math.ceil(slot3)) .. "S")

			slot9 = "S"

			setText(findTF(slot1.tf, "wanted/time2"), math.abs(math.ceil(slot3)) .. slot9)

			for slot9 = 1, #slot4 do
				setImageSprite(findTF(slot1.tf, "wanted/item" .. slot9), LoadSprite("ui/minigameui/idolmasterui_atlas", "wantItem" .. slot4[slot9]), true)
			end
		end,
		checkGifts = function (slot0, slot1)
			local slot2
			slot2 = slot0:getWantedGifts()

			if slot2 then
				for slot6 = 1, #slot1 do
					if not table.contains(slot2, slot1[slot6]) then
						return false
					end
				end

				return true
			end

			return false
		end,
		getGiftTime = function (slot0)
			if #slot0.fans > 0 and slot0.fans[1] and slot0.fans[1].time then
				return slot0.fans[1].time
			end

			return nil
		end,
		finishGift = function (slot0_2)
			local slot1
			if slot0_2:getWantedGifts() then
				slot1 = slot0_2.fans[1]
				slot1.leave = true

				slot0_2:fanLeave(slot1, slot30_0, function ()
					table.remove(slot0_2.fans, 1)
				end)
				slot0_2:changeCharAction(slot17_0, 1, function ()
					slot0_2:changeCharAction(slot19_0, 0, nil)
				end)
			end
		end,
		createWantedGifts = function (slot0)
			local slot1, slot2, slot6
			slot1 = Clone(slot15_0)
			slot2 = {}
			slot6 = math.random(1, #slot14_0)

			table.insert(slot2, slot14_0[slot6])

			for slot6 = 1, 2 do
				table.insert(slot2, table.remove(slot1, math.random(1, #slot1)))
			end

			return slot2
		end,
		fanLeave = function (slot0_2, slot1_2, slot2_2, slot3_2)
			local slot4
			setActive(findTF(slot1_2.tf, "wanted"), false)

			slot4 = nil

			if slot29_0 == slot2_2 then
				slot4 = slot24_0
			elseif slot30_0 then
				slot4 = slot23_0

				setText(findTF(slot1_2.tf, "score"), "+" .. slot4_0)
				setActive(findTF(slot1_2.tf, "score"), true)
			end

			slot0_2:changeFansAction(slot1_2, slot4, 1, function ()
				if slot1_2.request then
					slot0_2._loader:CancelRequest(slot1_2.request)

					slot1_2.request = nil
				end

				slot0_2._event:emit(slot12_0, slot2_2)
				Destroy(slot1_2.tf)
				slot3_2()
			end)
		end,
		reset = function (slot0)
			slot0:clearFans()

			slot0.wantedData = {}
		end,
		destroy = function (slot0)
			if slot0.requestIdol then
				slot0._loader:CancelRequest(slot0.requestIdol)

				slot0.requestIdol = nil
			end
		end
	}

	slot3:Ctor()

	return slot3
end

slot41_0 = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4_1)
	local slot5
	slot5 = {
		Ctor = function (slot0)
			local slot5
			slot0._containerTf = slot0_1
			slot0._tplGroup = slot1_1
			slot0._tplIdol = slot2_1
			slot0._tplFans = slot3_1
			slot0._event = slot4_1
			slot0.groups = {}

			for slot4 = 1, slot31_0 do
				slot5 = tf(Instantiate(slot0._tplGroup))

				SetParent(slot5, slot0._containerTf)
				table.insert(slot0.groups, slot40_0(slot5, slot4, slot0._event))
			end
		end,
		createIdols = function (slot0)
			slot1 = slot0:getRandomIdols()

			for slot5 = 1, #slot0.groups do
				slot0.groups[slot5]:createIdol(slot1[slot5][1], slot1[slot5][2])
			end
		end,
		receiveGift = function (slot0, slot1, slot2)
			slot3 = false
			slot4, slot5 = nil

			for slot9 = 1, #slot0.groups do
				if slot0.groups[slot9]:checkGifts(slot1) then
					slot3 = true

					if not slot4 then
						slot4 = slot0.groups[slot9]
						slot5 = slot9
					elseif slot0.groups[slot9]:getGiftTime() < slot4:getGiftTime() then
						slot4 = slot0.groups[slot9]
						slot5 = slot9
					end
				end
			end

			if slot4 then
				slot4:finishGift()
			end

			if slot2 then
				slot2(slot3, slot5)
			end
		end,
		getRandomIdols = function (slot0)
			local slot1, slot2, slot3, slot4
			slot1 = {}
			slot2 = Clone(slot9_0)

			if math.random() > 0.6 then
				slot1 = Clone(slot10_0)
			end

			slot3 = #slot1 + 1

			for slot7 = slot3, slot31_0 do
				table.insert(slot1, table.remove(slot2, math.random(1, #slot2)))
			end

			slot4 = {}

			for slot8 = 1, slot31_0 do
				table.insert(slot4, table.remove(slot1, math.random(1, #slot1)))
			end

			return slot4
		end,
		getApearTime = function (slot0)
			if slot0.lastTime and slot0.lastTime > 0 then
				for slot4 = 1, #slot6_0 do
					if slot0.lastTime < slot6_0[slot4][1] then
						return slot6_0[slot4][2]
					end
				end
			end

			return slot6_0[#slot6_0][2]
		end,
		getFansAmount = function (slot0)
			local slot1
			slot1 = 0

			for slot5 = 1, #slot0.groups do
				slot1 = slot1 + slot0.groups[slot5]:getFansAmount()
			end

			return slot1
		end,
		start = function (slot0)
			slot0:reset()

			slot0.createFansTime = nil
			slot0.lastTime = slot3_0

			for slot4 = 1, 3 do
				slot0.groups[math.random(1, #slot0.groups)]:createFans(tf(instantiate(slot0._tplFans)))
			end

			for slot4 = 1, #slot0.groups do
				slot0.groups[slot4]:start()
			end
		end,
		step = function (slot0, slot1)
			local slot2
			slot0.lastTime = slot0.lastTime - Time.deltaTime

			if not slot0.createFansTime then
				slot0.createFansTime = slot1 + slot0:getApearTime() + math.random() * 1
			elseif slot0.createFansTime < slot1 and slot0:getFansAmount() <= 10 then
				slot2 = slot0:getApearTime()

				slot0.groups[math.random(1, #slot0.groups)]:createFans(tf(instantiate(slot0._tplFans)))

				slot0.createFansTime = slot1 + slot2 + math.random() * 1
			end

			for slot5 = 1, #slot0.groups do
				slot0.groups[slot5]:step(slot1)
			end
		end,
		reset = function (slot0)
			for slot4 = 1, #slot0.groups do
				slot0.groups[slot4]:reset()
			end
		end,
		destroy = function (slot0)
			for slot4 = 1, #slot0.groups do
				slot0.groups[slot4]:destroy()
			end
		end
	}

	slot5:Ctor()

	return slot5
end

slot0_0.getUIName = function(slot0)
	return "IdolMasterGameUI"
end

slot0_0.getBGM = function(slot0)
	return slot1_0[math.random(1, #slot1_0)]
end

slot0_0.didEnter = function(slot0)
	slot0:initEvent()
	slot0:initData()
	slot0:initUI()
	slot0:initGameUI()
	slot0:initTextTip()
	slot0:updateMenuUI()
	slot0:openMenuUI()
end

slot0_0.initEvent = function(slot0_1)
	slot0_1:bind(slot11_0, function (slot0, slot1, slot2)
		if slot0_1.idolGroupUI then
			slot0_1.idolGroupUI:receiveGift(slot1, slot2)
		end
	end)
	slot0_1:bind(slot12_0, function (slot0, slot1, slot2)
		if slot0_1.gameStartFlag then
			if slot1 == slot29_0 then
				slot0_1:loseHeart()
			elseif slot1 == slot30_0 then
				slot0_1:addScore(100)
			end
		end
	end)
end

slot0_0.initData = function(slot0_1)
	slot0_1.timer = Timer.New(function ()
		slot0_1:onTimer()
	end, 1 / (Application.targetFrameRate or 60), -1)
end

slot0_0.initUI = function(slot0_1)
	local slot2, slot8
	slot0_1.sceneTf = findTF(slot0_1._tf, "scene")
	slot0_1.clickMask = findTF(slot0_1._tf, "clickMask")
	slot0_1.countUI = findTF(slot0_1._tf, "pop/CountUI")
	slot0_1.countAnimator = GetComponent(findTF(slot0_1.countUI, "count"), typeof(Animator))
	slot0_1.countDft = GetComponent(findTF(slot0_1.countUI, "count"), typeof(DftAniEvent))

	slot0_1.countDft:SetTriggerEvent(function ()
	end)
	slot0_1.countDft:SetEndEvent(function ()
		setActive(slot0_1.countUI, false)
		slot0_1:gameStart()
	end)

	slot0_1.leaveUI = findTF(slot0_1._tf, "pop/LeaveUI")

	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnOk"), function ()
		slot0_1:resumeGame()
		slot0_1:onGameOver()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.leaveUI, "ad/btnCancel"), function ()
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.pauseUI = findTF(slot0_1._tf, "pop/pauseUI")

	onButton(slot0_1, findTF(slot0_1.pauseUI, "ad/btnOk"), function ()
		setActive(slot0_1.pauseUI, false)
		slot0_1:resumeGame()
	end, SFX_CANCEL)

	slot0_1.settlementUI = findTF(slot0_1._tf, "pop/SettleMentUI")

	onButton(slot0_1, findTF(slot0_1.settlementUI, "ad/btnOver"), function ()
		setActive(slot0_1.settlementUI, false)
		slot0_1:openMenuUI()
	end, SFX_CANCEL)

	slot0_1.menuUI = findTF(slot0_1._tf, "pop/menuUI")
	slot0_1.battleScrollRect = GetComponent(findTF(slot0_1.menuUI, "battList"), typeof(ScrollRect))
	slot0_1.totalTimes = slot0_1:getGameTotalTime()

	scrollTo(slot0_1.battleScrollRect, 0, 1 - (slot0_1:getGameUsedTimes() - 4 < 0 and 0 or slot0_1:getGameUsedTimes() - 4) / (slot0_1.totalTimes - 4))
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowUp"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y + 1 / (slot0_1.totalTimes - 4)

		if slot0 > 1 then
			slot0 = 1
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "rightPanelBg/arrowDown"), function ()
		local slot0
		slot0 = slot0_1.battleScrollRect.normalizedPosition.y - 1 / (slot0_1.totalTimes - 4)

		if slot0 < 0 then
			slot0 = 0
		end

		scrollTo(slot0_1.battleScrollRect, 0, slot0)
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnBack"), function ()
		slot0_1:closeView()
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnRule"), function ()
		local slot0
		slot0 = pg.MsgboxMgr.GetInstance()

		slot0:ShowMsgBox({
			type = MSGBOX_TYPE_HELP,
			helps = pg.gametip.handshake_game_help.tip
		})
	end, SFX_CANCEL)
	onButton(slot0_1, findTF(slot0_1.menuUI, "btnStart"), function ()
		if slot0_1:getGameUsedTimes() == 0 and not slot8_0 then
			slot8_0 = true

			setActive(slot0_1.helpUI, true)
		else
			setActive(slot0_1.menuUI, false)
			slot0_1:readyStart()
		end
	end, SFX_CANCEL)

	slot2 = findTF(slot0_1.menuUI, "tplBattleItem")
	slot0_1.battleItems = {}

	for slot6 = 1, slot0_1.totalTimes do
		local slot7_1
		slot7_1 = tf(instantiate(slot2))
		slot7_1.name = "battleItem_" .. slot6

		setParent(slot7_1, findTF(slot0_1.menuUI, "battList/Viewport/Content"))

		slot8 = slot6

		LoadSpriteAsync("ui/minigameui/idolmasterui_atlas", "tx_" .. slot8, function (slot0)
			setImageSprite(findTF(slot7_1, "state_open/icon"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_clear/icon"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_current/icon"), slot0, true)
		end)
		LoadSpriteAsync("ui/minigameui/idolmasterui_atlas", "battleDesc" .. slot8, function (slot0)
			setImageSprite(findTF(slot7_1, "state_open/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_clear/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_current/buttomDesc"), slot0, true)
			setImageSprite(findTF(slot7_1, "state_closed/buttomDesc"), slot0, true)
		end)
		setActive(slot7_1, true)
		table.insert(slot0_1.battleItems, slot7_1)
	end

	slot0_1.helpUI = findTF(slot0_1._tf, "pop/HelpUI")

	onButton(slot0_1, findTF(slot0_1.helpUI, "close"), function ()
		setActive(slot0_1.helpUI, false)
		setActive(slot0_1.menuUI, false)
		slot0_1:readyStart()
	end, SFX_CANCEL)

	if not slot0_1.handle then
		slot0_1.handle = UpdateBeat:CreateListener(slot0_1.Update, slot0_1)
	end

	UpdateBeat:AddListener(slot0_1.handle)
end

slot0_0.initGameUI = function(slot0_1)
	local slot4
	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")
	slot0_1.textScore = findTF(slot0_1.gameUI, "top/score")

	onButton(slot0_1, findTF(slot0_1.gameUI, "topRight/btnStop"), function ()
		slot0_1:stopGame()
		setActive(slot0_1.pauseUI, true)
	end)

	slot4 = function()
		slot0_1:stopGame()
		setActive(slot0_1.leaveUI, true)
	end

	onButton(slot0_1, findTF(slot0_1.gameUI, "btnLeave"), slot4)

	slot0_1.gameTimeM = findTF(slot0_1.gameUI, "topRight/time/m")
	slot0_1.gameTimeS = findTF(slot0_1.gameUI, "topRight/time/s")
	slot0_1.heartTfs = {}

	for slot4 = 1, slot28_0 do
		table.insert(slot0_1.heartTfs, findTF(slot0_1.gameUI, "top/heart" .. slot4 .. "/full"))
	end

	slot0_1.scoreTf = findTF(slot0_1.gameUI, "top/score")
	slot0_1.giftUI = slot39_0(findTF(slot0_1._tf, "scene/gift"), findTF(slot0_1._tf, "scene/jiujiuWorker"), slot0_1)
	slot0_1.idolGroupUI = slot41_0(findTF(slot0_1._tf, "scene/IdolContainer"), findTF(slot0_1._tf, "scene/group"), findTF(slot0_1._tf, "scene/Idol"), findTF(slot0_1._tf, "scene/fans"), slot0_1)
end

slot0_0.initTextTip = function(slot0)
	slot34_0 = i18n("idolmaster_game_tip1") or slot34_0
	slot35_0 = i18n("idolmaster_game_tip2") or slot35_0
	slot36_0 = i18n("idolmaster_game_tip3") or slot36_0
	slot37_0 = i18n("idolmaster_game_tip4") or slot37_0
	slot38_0 = i18n("idolmaster_game_tip5") or slot38_0

	setText(findTF(slot0.settlementUI, "ad/currentTextDesc"), slot36_0)
	setText(findTF(slot0.settlementUI, "ad/highTextDesc"), slot37_0)
	setText(findTF(slot0.gameUI, "top/scoreImg/socre"), slot38_0)
	setText(findTF(slot0.pauseUI, "ad/tip"), slot34_0)
	setText(findTF(slot0.leaveUI, "ad/tip"), slot35_0)
end

slot0_0.Update = function(slot0)
	slot0:AddDebugInput()
end

slot0_0.AddDebugInput = function(slot0)
	if slot0.gameStop or slot0.settlementFlag then
		return
	end

	if IsUnityEditor then
		-- Nothing
	end
end

slot0_0.updateMenuUI = function(slot0)
	local slot1, slot2, slot4
	slot1 = slot0:getGameUsedTimes()
	slot2 = slot0:getGameTimes()

	for slot6 = 1, #slot0.battleItems do
		setActive(findTF(slot0.battleItems[slot6], "state_open"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_closed"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_clear"), false)
		setActive(findTF(slot0.battleItems[slot6], "state_current"), false)

		if slot6 <= slot1 then
			setActive(findTF(slot0.battleItems[slot6], "state_clear"), true)
		elseif slot6 == slot1 + 1 and slot2 >= 1 then
			setActive(findTF(slot0.battleItems[slot6], "state_current"), true)
		elseif slot1 < slot6 and slot6 <= slot1 + slot2 then
			setActive(findTF(slot0.battleItems[slot6], "state_open"), true)
		else
			setActive(findTF(slot0.battleItems[slot6], "state_closed"), true)
		end
	end

	slot0.totalTimes = slot0:getGameTotalTime()
	slot4 = 1 - (slot0:getGameUsedTimes() - 3 < 0 and 0 or slot0:getGameUsedTimes() - 3) / (slot0.totalTimes - 4)

	if slot4 > 1 then
		slot4 = 1
	end

	scrollTo(slot0.battleScrollRect, 0, slot4)
	setActive(findTF(slot0.menuUI, "btnStart/tip"), slot2 > 0)
	slot0:CheckGet()
end

slot0_0.CheckGet = function(slot0)
	setActive(findTF(slot0.menuUI, "got"), false)

	if slot0:getUltimate() and slot0:getUltimate() ~= 0 then
		setActive(findTF(slot0.menuUI, "got"), true)
	end

	if slot0:getUltimate() == 0 then
		if slot0:getGameUsedTimes() < slot0:getGameTotalTime() then
			return
		end

		pg.m02:sendNotification(GAME.SEND_MINI_GAME_OP, {
			hubid = slot0:GetMGHubData().id,
			cmd = MiniGameOPCommand.CMD_ULTIMATE,
			args1 = {}
		})
		setActive(findTF(slot0.menuUI, "got"), true)
	end
end

slot0_0.openMenuUI = function(slot0)
	local slot1
	setActive(findTF(slot0._tf, "scene_front"), false)
	setActive(findTF(slot0._tf, "scene_background"), false)
	setActive(findTF(slot0._tf, "scene"), false)
	setActive(slot0.gameUI, false)
	setActive(slot0.menuUI, true)

	if slot0.storyIndex and slot7_0[slot0.storyIndex] ~= "" and slot0:getGameUsedTimes() == slot0.storyIndex then
		slot1 = pg.NewStoryMgr.GetInstance()

		slot1:Play(slot7_0[slot0.storyIndex], function ()
		end, true)

		slot0.storyIndex = nil
	end

	slot0:updateMenuUI()
end

slot0_0.clearUI = function(slot0)
	setActive(slot0.sceneTf, false)
	setActive(slot0.settlementUI, false)
	setActive(slot0.countUI, false)
	setActive(slot0.menuUI, false)
	setActive(slot0.gameUI, false)
end

slot0_0.readyStart = function(slot0)
	setActive(slot0.countUI, true)
	slot0.countAnimator:Play("count")
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(slot2_0)
	slot0.idolGroupUI:createIdols()
end

slot0_0.gameStart = function(slot0)
	setActive(findTF(slot0._tf, "scene_front"), true)
	setActive(findTF(slot0._tf, "scene_background"), true)
	setActive(findTF(slot0._tf, "scene"), true)
	setActive(slot0.gameUI, true)

	slot0.gameStartFlag = true
	slot0.scoreNum = 0
	slot0.playerPosIndex = 2
	slot0.gameStepTime = 0
	slot0.heart = slot28_0
	slot0.gameTime = slot3_0

	slot0.idolGroupUI:start()
	slot0.giftUI:start()
	slot0:updateGameUI()
	slot0:timerStart()
end

slot0_0.getGameTimes = function(slot0)
	return slot0:GetMGHubData().count
end

slot0_0.getGameUsedTimes = function(slot0)
	return slot0:GetMGHubData().usedtime
end

slot0_0.getUltimate = function(slot0)
	return slot0:GetMGHubData().ultimate
end

slot0_0.getGameTotalTime = function(slot0)
	return slot0:GetMGHubData():getConfig("reward_need")
end

slot0_0.changeSpeed = function(slot0, slot1)
end

slot0_0.onTimer = function(slot0)
	slot0:gameStep()
end

slot0_0.gameStep = function(slot0)
	slot0.gameTime = slot0.gameTime - Time.deltaTime

	if slot0.gameTime < 0 then
		slot0.gameTime = 0
	end

	slot0.gameStepTime = slot0.gameStepTime + Time.deltaTime

	if slot0.idolGroupUI then
		slot0.idolGroupUI:step(slot0.gameStepTime)
	end

	slot0:updateGameUI()

	if slot0.gameTime <= 0 then
		slot0:onGameOver()

		return
	end
end

slot0_0.timerStart = function(slot0)
	if not slot0.timer.running then
		slot0.timer:Start()
	end
end

slot0_0.timerStop = function(slot0)
	if slot0.timer.running then
		slot0.timer:Stop()
	end
end

slot0_0.updateGameUI = function(slot0)
	local slot1, slot2
	setText(slot0.textScore, slot0.scoreNum)

	slot1 = math.floor(math.ceil(slot0.gameTime) / 60)

	if slot1 < 10 then
		slot1 = "0" .. slot1
	end

	slot2 = math.floor(math.ceil(slot0.gameTime) % 60)

	if slot2 < 10 then
		slot2 = "0" .. slot2
	end

	for slot6 = 1, #slot0.heartTfs do
		if slot6 <= slot0.heart then
			setActive(slot0.heartTfs[slot6], true)
		else
			setActive(slot0.heartTfs[slot6], false)
		end
	end

	setText(slot0.scoreTf, slot0.scoreNum)
	setText(slot0.gameTimeM, slot1)
	setText(slot0.gameTimeS, slot2)
end

slot0_0.loseHeart = function(slot0)
	if slot0.heart <= 0 then
		return
	end

	slot0.heart = slot0.heart - 1

	slot0:updateGameUI()

	if slot0.heart <= 0 then
		slot0.heart = 0

		slot0:onGameOver()
	end
end

slot0_0.addScore = function(slot0, slot1)
	slot0.scoreNum = slot0.scoreNum + slot1

	if slot0.scoreNum < 0 then
		slot0.scoreNum = 0
	end
end

slot0_0.onGameOver = function(slot0_1)
	if slot0_1.settlementFlag then
		return
	end

	slot0_1:timerStop()

	slot0_1.settlementFlag = true

	setActive(slot0_1.clickMask, true)
	LeanTween.delayedCall(go(slot0_1._tf), 2, System.Action(function ()
		slot0_1.settlementFlag = false
		slot0_1.gameStartFlag = false

		setActive(slot0_1.clickMask, false)
		slot0_1:showSettlement()
	end))
end

slot0_0.showSettlement = function(slot0)
	local slot2, slot3, slot4, slot6
	setActive(slot0.settlementUI, true)
	GetComponent(findTF(slot0.settlementUI, "ad"), typeof(Animator)):Play("settlement", -1, 0)

	slot2 = slot0:GetMGData():GetRuntimeData("elements")
	slot3 = slot0.scoreNum

	if slot2 and true then
		slot4 = #slot2 > 0 and slot2[1]

		if not slot4 then
			slot4 = 0
		end
	end

	setActive(findTF(slot0.settlementUI, "ad/new"), slot4 < slot3)

	if slot4 <= slot3 then
		slot4 = slot3

		slot0:StoreDataToServer({
			slot4
		})
	end

	slot6 = findTF(slot0.settlementUI, "ad/currentText")

	setText(findTF(slot0.settlementUI, "ad/highText"), slot4)
	setText(slot6, slot3)

	if slot0:getGameTimes() and slot0:getGameTimes() > 0 then
		slot0.sendSuccessFlag = true
		slot0.storyIndex = slot0:getGameUsedTimes() + 1

		slot0:SendSuccess(0)
	end
end

slot0_0.resumeGame = function(slot0)
	slot0.gameStop = false

	setActive(slot0.leaveUI, false)
	slot0:changeSpeed(1)
	slot0:timerStart()
end

slot0_0.stopGame = function(slot0)
	slot0.gameStop = true

	slot0:timerStop()
	slot0:changeSpeed(0)
end

slot0_0.onBackPressed = function(slot0)
	if not slot0.gameStartFlag then
		slot0:emit(slot0_0.ON_BACK_PRESSED)
	else
		if slot0.settlementFlag then
			return
		end

		if isActive(slot0.pauseUI) then
			setActive(slot0.pauseUI, false)
		end

		slot0:stopGame()
		setActive(slot0.leaveUI, true)
	end
end

slot0_0.willExit = function(slot0)
	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)
	end

	if slot0._tf and LeanTween.isTweening(go(slot0._tf)) then
		LeanTween.cancel(go(slot0._tf))
	end

	if slot0.timer and slot0.timer.running then
		slot0.timer:Stop()
	end

	Time.timeScale = 1
	slot0.timer = nil
end

return slot0_0
