slot0 = class("IslandQTEMiniGameLayer", import("..base.BaseUI"))

slot0.getUIName = function(slot0)
	return "IslandQTEGameUI"
end

slot0.init = function(slot0_1)
	local slot1
	slot1 = pg.UIMgr.GetInstance()

	slot1:BlurPanel(slot0_1._tf)
	eachChild(slot0_1._tf, function (slot0)
		setActive(slot0, slot0.name == slot0_1.contextData.mark)

		if slot0.name == slot0_1.contextData.mark then
			slot0_1.rtGame = slot0
		end
	end)
end

slot0.didEnter = function(slot0_1)
	switch(slot0_1.contextData.mark, {
		Qgame1 = function ()
			local slot3, slot4, slot6, slot7, slot12, slot0_2, slot1_2, slot2_2
			slot0_2 = slot0_1.rtGame:Find("content")
			slot1_2 = math.random(3, 7)
			slot2_2 = {}
			slot3 = {}

			for slot7 = slot0_2.childCount, 1, -1 do
				table.insert(slot3, slot7)
			end

			slot4 = slot0_1.rtGame:Find("res")

			for slot8 = 1, slot1_2 do
				local slot9_2, slot10_2, slot11_2
				slot9_2 = table.remove(slot3, math.random(#slot3))

				table.insert(slot2_2, slot9_2)

				slot10_2 = cloneTplTo(slot4:Find(math.random(slot4.childCount)), slot0_2:GetChild(slot9_2 - 1))
				slot11_2 = slot10_2:Find("Image")
				slot12 = slot11_2:GetComponent(typeof(DftAniEvent))

				slot12:SetEndEvent(function (slot0)
					slot1_2 = slot1_2 - 1

					table.removebyvalue(slot2_2, slot9_2)
					Destroy(slot10_2)

					if slot1_2 == 0 then
						if slot0_1.timer then
							slot0_1.timer:Stop()

							slot0_1.timer = nil
						end

						slot0_1:finishGame()
					end
				end)
				onButton(slot0_1, slot11_2, function ()
					SetCompomentEnabled(slot11_2, typeof(Animator), true)
				end, SFX_PANEL)
			end

			slot6 = slot0_1.rtGame

			setText(slot6:Find("btn_hint/Text"), i18n("islandnode_tips2"))

			slot7 = slot0_1.rtGame

			onButton(slot0_1, slot7:Find("btn_hint"), function ()
				local slot0_3
				slot0_3 = 10
				slot0_1.timer = Timer.New(function ()
					if slot0_3 == 0 then
						setText(slot0_1.rtGame:Find("btn_hint/Text"), i18n("islandnode_tips2"))
						setButtonEnabled(slot0_1.rtGame:Find("btn_hint"), true)

						slot0_1.timer = nil
					else
						setText(slot0_1.rtGame:Find("btn_hint/Text"), setColorStr(i18n("islandnode_tips2") .. string.format("(%ds)", slot0_3), "#4E4E4EFF"))

						slot0_3 = slot0_3 - 1
					end
				end, 1, slot0_3)

				slot0_1.timer.func()
				slot0_1.timer:Start()
				setButtonEnabled(slot0_1.rtGame:Find("btn_hint"), false)
				setActive(slot0_2:GetChild(slot2_2[1] - 1):GetChild(0):Find("light"), true)
			end, SFX_CONFIRM)
		end,
		Qgame2 = function ()
			local slot2, slot10, slot0_2, slot1_2, slot3_2, slot4_2, slot5_2, slot6_2, slot7_2
			slot0_2 = 1
			slot1_2 = 0
			slot2 = slot0_1.rtGame:Find("char")
			slot3_2 = slot2:GetChild(math.random(slot2.childCount) - 1)

			eachChild(slot2, function (slot0)
				setActive(slot0, slot0 == slot3_2)
			end)

			slot4_2 = {
				slot0_1.rtGame:Find("vine"),
				slot0_1.rtGame:Find("vine_f"),
				slot3_2
			}

			for slot8, slot9 in ipairs(slot4_2) do
				SetActionCallback(slot9, function (slot0)
					if slot0 == "finish" and slot0_2 == 3 then
						slot1_2 = slot1_2 - 1

						if slot1_2 == 0 then
							slot0_1:finishGame(0)
						end
					end
				end)
			end

			slot5_2 = 0
			slot6_2 = 0

			slot7_2 = function()
				local slot3
				if (slot5_2 - slot6_2) * (slot5_2 - slot6_2) < 0.010000000000000002 then
					slot1_2 = slot1_2 + 1

					if slot1_2 >= 3 then
						setButtonEnabled(slot0_1.rtGame:Find("btn_l"), false)

						slot3 = "btn_r"

						setButtonEnabled(slot0_1.rtGame:Find(slot3), false)

						slot0_2 = 3

						for slot3, slot4 in ipairs(slot4_2) do
							SetAction(slot4, "hd_action" .. slot0_2)
						end
					end
				end
			end

			slot10 = slot0_1.rtGame

			onButton(slot0_1, slot10:Find("btn_l"), function ()
				if slot0_2 == 1 then
					slot0_2 = 2

					for slot3, slot4 in ipairs(slot4_2) do
						SetAction(slot4, "hd_action" .. slot0_2)
					end
				end

				slot5_2 = Time.realtimeSinceStartup

				slot7_2()
			end, SFX_PANEL)

			slot10 = slot0_1.rtGame

			onButton(slot0_1, slot10:Find("btn_r"), function ()
				if slot0_2 == 1 then
					slot0_2 = 2

					for slot3, slot4 in ipairs(slot4_2) do
						SetAction(slot4, "hd_action" .. slot0_2)
					end
				end

				slot6_2 = Time.realtimeSinceStartup

				slot7_2()
			end, SFX_PANEL)

			slot10 = slot0_1.rtGame

			onButton(slot0_1, slot10:Find("btn_back"), function ()
				slot0_1:closeView()
			end, SFX_CANCEL)

			if IsUnityEditor and not slot0_1.handle then
				slot0_1.handle = UpdateBeat:CreateListener(function (slot0)
					if Input.GetKeyUp(KeyCode.F) and slot0.rtGame:Find("btn_l"):GetComponent(typeof(Button)).interactable then
						triggerButton(slot0.rtGame:Find("btn_l"))
					end

					if Input.GetKeyUp(KeyCode.J) and slot0.rtGame:Find("btn_r"):GetComponent(typeof(Button)).interactable then
						triggerButton(slot0.rtGame:Find("btn_r"))
					end
				end, slot0_1)

				UpdateBeat:AddListener(slot0_1.handle)
			end
		end,
		Qgame3 = function ()
			local slot0_2, slot1_2, slot2_2, slot3_2, slot4_2, slot5_2, slot6_2, slot7_2, slot8_2, slot9_2
			slot0_2 = 0.5
			slot1_2 = {
				{
					1,
					2,
					3
				},
				{
					1,
					3,
					2
				},
				{
					2,
					1,
					3
				},
				{
					2,
					3,
					1
				},
				{
					3,
					1,
					2
				},
				{
					3,
					2,
					1
				}
			}
			slot2_2 = math.random(3)
			slot3_2 = 3
			slot4_2 = 0
			slot5_2 = nil
			slot6_2 = 0
			slot7_2 = 1
			slot8_2 = nil
			slot9_2 = {}

			for slot13_2 = 1, 3 do
				table.insert(slot9_2, slot0_1.rtGame:Find(slot13_2))
				onButton(slot0_1, slot9_2[slot13_2]:Find("click"), function ()
					if slot8_2 then
						LeanTween.cancel(slot8_2)
					end

					setCanvasGroupAlpha(slot0_1.rtGame:Find("Image"), 1)
					setActive(slot0_1.rtGame:Find("Text"), true)

					slot5_2 = slot13_2

					if slot13_2 == slot2_2 then
						SetAction(slot9_2[slot13_2], "action3")
						setText(slot0_1.rtGame:Find("Text"), i18n("islandnode_tips4"))
					else
						SetAction(slot9_2[slot13_2], "action4")
						setText(slot0_1.rtGame:Find("Text"), i18n("islandnode_tips5"))
					end

					for slot3, slot4 in ipairs(slot9_2) do
						setButtonEnabled(slot4:Find("click"), false)
					end
				end, SFX_PANEL)
				setButtonEnabled(slot9_2[slot13_2]:Find("click"), false)
				SetActionCallback(slot9_2[slot13_2], function (slot0)
					local slot1
					if slot0 == "finish" then
						if slot13_2 == slot5_2 then
							slot0_1:finishGame(slot2_2 == slot5_2 and 1 or 0)
						elseif slot6_2 > 0 or slot4_2 == 5 then
							return
						elseif slot3_2 > 1 then
							slot3_2 = slot3_2 - 1
						else
							slot4_2 = slot4_2 + 1
							slot3_2 = 3

							slot1 = function()
								local slot0, slot6
								slot0 = slot7_2
								slot7_2 = (slot7_2 + math.random(#slot1_2 - 1) - 1) % #slot1_2 + 1

								for slot4_4, slot5_4 in ipairs(slot1_2[slot7_2]) do
									slot6_2 = slot6_2 + 1
									slot6 = {}

									if slot5_4 ~= slot1_2[slot0][slot4_4] then
										SetAction(slot9_2[slot4_4], slot1_2[slot0][slot4_4] < slot5_4 and "move_right" or "move_left")
										table.insert(slot6, function (slot0)
											LeanTween.moveX(slot9_2[slot4_4], (slot5_4 - 2) * 350, slot0_2):setOnComplete(System.Action(slot0))
										end)
									end

									seriesAsync(slot6, function ()
										SetAction(slot9_2[slot4_4], "normal1")

										slot6_2 = slot6_2 - 1
									end)
								end
							end

							switch(slot4_2, {
								function ()
									for slot3 = 1, 3 do
										SetAction(slot9_2[slot3], slot3 == slot2_2 and "action1" or "action2", false)
									end
								end,
								slot1,
								slot1,
								slot1,
								function ()
									for slot3 = 1, 3 do
										setButtonEnabled(slot9_2[slot3]:Find("click"), true)
									end

									slot8_2 = LeanTween.alphaCanvas(slot0_1.rtGame:Find("Image"):GetComponent(typeof(CanvasGroup)), 1, 0.5).uniqueId
								end
							})
						end
					end
				end)
				SetAction(slot9_2[slot13_2], slot13_2 == slot2_2 and "normal2" or "normal1")
			end

			setText(slot0_1.rtGame:Find("Image/Text"), i18n("islandnode_tips3"))
			setCanvasGroupAlpha(slot0_1.rtGame:Find("Image"), 0)
			setActive(slot0_1.rtGame:Find("Text"), false)
		end,
		Qgame4 = function ()
			local slot2, slot6, slot0_2, slot1_2, slot3_2
			slot0_2 = 5
			slot1_2 = 0
			slot2 = slot0_1.rtGame
			slot2 = slot2:Find("vine")
			slot3_2 = slot2:GetChild(math.random(slot2.childCount) - 1)

			eachChild(slot2, function (slot0)
				setActive(slot0, slot0 == slot3_2)
			end)
			SetAction(slot3_2, "action1")
			SetActionCallback(slot3_2, function (slot0)
				if slot0 == "finish" and slot0_2 == 0 then
					slot0_1:finishGame(0)
				end
			end)

			slot6 = slot0_1.rtGame

			onButton(slot0_1, slot6:Find("btn"), function ()
				local slot0
				slot0 = Time.realtimeSinceStartup

				if slot0 - slot1_2 < 1 then
					slot0_2 = slot0_2 - 1

					if slot0_2 <= 0 then
						setButtonEnabled(slot0_1.rtGame:Find("btn"), false)
						SetAction(slot3_2, "action2")
					end
				else
					slot0_2 = 4
				end

				slot1_2 = slot0
			end, SFX_PANEL)
		end,
		Qgame5 = function ()
			local slot4, slot9, slot11, slot0_2, slot1_2, slot2_2, slot3_2, slot5_2, slot6_2, slot7_2, slot8_2, slot10_2, slot12_2, slot13_2, slot14_2
			slot0_2 = 10
			slot1_2 = 3
			slot2_2 = 30
			slot3_2 = 60
			slot5_2 = slot0_1.rtGame
			slot5_2 = slot5_2:Find("hitter/hit_prefect")

			setLocalEulerAngles(slot5_2, {
				z = slot2_2 / 2
			})

			slot4 = slot0_1.rtGame
			slot4 = slot4:Find("hitter/hit_prefect")
			slot4:GetComponent(typeof(Image)).fillAmount = slot2_2 / 360
			slot5_2 = slot0_1.rtGame
			slot5_2 = slot5_2:Find("hitter/hit_good")

			setLocalEulerAngles(slot5_2, {
				z = slot3_2 / 2
			})

			slot4 = slot0_1.rtGame
			slot4 = slot4:Find("hitter/hit_good")
			slot4:GetComponent(typeof(Image)).fillAmount = slot3_2 / 360
			slot4 = slot0_1.rtGame
			slot4 = slot4:Find("char")
			slot5_2 = slot4:GetChild(math.random(slot4.childCount) - 1)

			eachChild(slot4, function (slot0)
				setActive(slot0, slot0 == slot5_2)
			end)
			SetAction(slot5_2, "kaorouaction1")

			slot6_2 = 3
			slot7_2 = {
				[0] = 0
			}

			for slot11 = 1, slot6_2 do
				table.insert(slot7_2, slot7_2[slot11 - 1] + slot0_2 / 3 - 0.1)
			end

			slot8_2 = slot0_1.rtGame:Find("Slider")
			slot9 = slot8_2:Find("content")
			slot10_2 = slot9.rect.width
			slot11 = UIItemList.New(slot9, slot9:Find("mark"))

			slot11:make(function (slot0, slot1, slot2)
				slot1 = slot1 + 1

				if slot0 == UIItemList.EventUpdate then
					slot2.name = slot1

					setAnchoredPosition(slot2, {
						x = slot10_2 * slot7_2[slot1] / slot0_2
					})
				end
			end)
			slot11:align(#slot7_2)

			slot12_2 = 0
			slot13_2, slot14_2 = nil
			slot13_2 = LeanTween.value(go(slot5_2), 0, slot0_2, slot0_2):setOnUpdate(System.Action_float(function (slot0)
				setSlider(slot8_2, 0, slot0_2, slot0)

				if slot7_2[1] and slot7_2[1] <= slot0 then
					local slot1_3, slot2_3
					table.remove(slot7_2, 1)
					LeanTween.pause(slot13_2)

					slot1_3 = function(slot0)
						if slot14_2 then
							LeanTween.cancel(slot14_2)

							slot14_2 = nil
						end

						setActive(slot0_1.rtGame:Find("hitter"), false)
						setActive(slot0_1.rtGame:Find("click"), false)

						slot12_2 = slot12_2 + slot0

						LeanTween.resume(slot13_2)
					end

					setActive(slot0_1.rtGame:Find("hitter"), true)

					slot2_3 = slot0_1.rtGame:Find("hitter/pointer")
					slot14_2 = LeanTween.value(go(slot2_3), 73.44, -73.44, slot1_2):setOnUpdate(System.Action_float(function (slot0)
						setLocalEulerAngles(slot2_3, {
							z = slot0
						})
					end)):setOnComplete(System.Action(function ()
						slot1_3(0)
					end)).uniqueId

					setActive(slot0_1.rtGame:Find("click"), true)
					onButton(slot0_1, slot0_1.rtGame:Find("click"), function ()
						local slot0
						slot0 = math.min(math.abs(slot2_3.localEulerAngles.z), math.abs(slot2_3.localEulerAngles.z - 360))

						if slot0 > slot3_2 / 2 then
							slot1_3(0)
						elseif slot0 > slot2_2 / 2 then
							slot1_3(1)
						else
							slot1_3(2)
						end
					end, SFX_PANEL)
				end
			end)):setOnComplete(System.Action(function ()
				local slot0_3
				slot0_3 = 2 * math.floor(slot12_2 / (slot6_2 + slot6_2)) + (slot12_2 % (slot6_2 + slot6_2) > 0 and 1 or 0)

				SetAction(slot5_2, "kaorouaction" .. 4 - slot0_3, false)
				SetActionCallback(slot5_2, function (slot0)
					if slot0 == "finish" then
						slot0_1:finishGame(slot0_3)
					end
				end)
			end)).uniqueId

			setActive(slot0_1.rtGame:Find("hitter"), false)
			setActive(slot0_1.rtGame:Find("click"), false)
		end
	})
end

slot0.finishGame = function(slot0, slot1)
	slot0:emit(IslandQTEMiniGameMediator.GAME_FINISH, slot1 or 0)
	slot0:closeView()
end

slot0.onBackPressed = function(slot0)
end

slot0.willExit = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)

	if slot0.handle then
		UpdateBeat:RemoveListener(slot0.handle)

		slot0.handle = nil
	end
end

return slot0
