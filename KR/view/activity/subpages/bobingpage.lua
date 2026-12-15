slot0 = class("BobingPage", import("...base.BaseActivityPage"))

slot0.OnInit = function(slot0_1)
	if PLATFORM_CODE == PLATFORM_CHT or PLATFORM_CODE == PLATFORM_CH then
		setActive(findTF(slot0_1._tf, "bobing"), true)
		setActive(findTF(slot0_1._tf, "lottery"), false)
	else
		setActive(findTF(slot0_1._tf, "bobing"), false)
		setActive(findTF(slot0_1._tf, "lottery"), true)
	end

	slot0_1:bind(ActivityMediator.ON_BOBING_RESULT, function (slot0, slot1_2, slot2)
		local slot3
		if PLATFORM_CODE == PLATFORM_CHT or PLATFORM_CODE == PLATFORM_CH then
			slot3 = slot0_1

			slot3:displayBBResult(slot1_2.awards, slot1_2.numbers, function ()
				slot1_2.callback()
			end)
		else
			slot3 = slot0_1

			slot3:displayLotteryAni(slot1_2.awards, slot1_2.numbers, function ()
				slot1_2.callback()
			end)
		end
	end)
end

slot0.OnUpdateFlush = function(slot0)
	if PLATFORM_CODE == PLATFORM_CHT or PLATFORM_CODE == PLATFORM_CH then
		slot0:bobingUpdate()
	else
		slot0:lotteryUpdate()
	end
end

slot0.lotteryUpdate = function(slot0_1)
	local slot1, slot2, slot3, slot4, slot5
	slot1 = slot0_1.activity
	slot2 = findTF(slot0_1._tf, "lottery/layer")
	slot3 = slot0_1.lotteryWrap

	if not slot3 then
		slot3 = {
			btnLotteryBtn = findTF(slot2, "lottery_btn"),
			phase = findTF(slot2, "phase"),
			nums = findTF(slot2, "nums")
		}
		slot0_1.lotteryWrap = slot3
	end

	slot4 = slot1:getConfig("config_id")

	if slot4 <= slot1.data1 then
		setActive(findTF(slot3.phase, "bg"), false)
		setActive(findTF(slot3.phase, "Text"), false)
		setActive(findTF(slot3.phase, "finish"), true)
	else
		setActive(findTF(slot3.phase, "bg"), true)
		setActive(findTF(slot3.phase, "Text"), true)
		setText(findTF(slot3.phase, "Text"), setColorStr(slot1.data1, "FFD43F") .. "/" .. slot4)
		setActive(findTF(slot3.phase, "finish"), false)
	end

	if slot1.data2 < 1 then
		slot5 = LeanTween.alpha(slot3.btnLotteryBtn, 1, 1)

		slot5:setLoopPingPong()
		setActive(findTF(slot3.btnLotteryBtn, "mask"), false)
		onButton(slot0_1, slot3.btnLotteryBtn, function ()
			if slot0_1.activity.data2 < 1 then
				slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.activity.id
				})
				slot0_1:emit(ActivityMainScene.LOCK_ACT_MAIN, true)
			end
		end, SFX_PANEL)
	else
		LeanTween.cancel(slot3.btnLotteryBtn.gameObject)
		setActive(findTF(slot3.btnLotteryBtn, "mask"), true)

		slot5 = slot0_1:getIndexByNumbers(slot1.data1_list)

		setActive(findTF(slot3.btnLotteryBtn, "mask/1"), slot5 == 1)
		setActive(findTF(slot3.btnLotteryBtn, "mask/2"), slot5 == 2)
		setActive(findTF(slot3.btnLotteryBtn, "mask/3"), slot5 == 3)
		onButton(slot0_1, slot3.btnLotteryBtn, function ()
			if slot0_1.activity.data2 < 1 then
				slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
					cmd = 1,
					activity_id = slot0_1.activity.id
				})
				slot0_1:emit(ActivityMainScene.LOCK_ACT_MAIN, true)
			end
		end, SFX_PANEL)
	end

	setText(findTF(slot3.nums, "text"), string.format("<color=#%s>%s</color> / %s", slot1.data2 == 0 and "FFD43F" or "d2d4db", 1 - slot1.data2, 1))
end

slot0.getIndexByNumbers = function(slot0, slot1)
	local slot2
	slot2 = ActivityConst.BBRule(slot1)
	slot3 = 3

	if slot2 and slot2 >= 1 and slot2 <= 2 then
		slot3 = 1
	end

	if slot2 and slot2 >= 3 and slot2 <= 4 then
		slot3 = 2
	end

	return slot3
end

slot0.displayLotteryAni = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4_1, slot5_1, slot6_1
	slot4_1 = slot0_1:getIndexByNumbers(slot2)
	slot5_1 = findTF(slot0_1._tf, "lottery")
	slot6_1 = slot5_1:Find("omikuji_anim")
	slot6_1 = slot6_1:GetComponent(typeof(DftAniEvent))

	slot6_1:SetEndEvent(function (slot0)
		local slot2, slot6, slot7, slot8, slot13, slot1_2
		setActive(slot6_1.gameObject, false)

		slot1_2 = slot5_1:Find("omikuji_result")

		setActive(slot1_2, true)

		slot2 = slot1_2:Find("title")

		for slot6 = 1, slot2.childCount do
			setActive(slot2:GetChild(slot6 - 1), slot6 == slot4_1)
		end

		setText(slot1_2:Find("desc"), i18n("draw_" .. ({
			"big",
			"medium",
			"little"
		})[slot4_1] .. "_luck_" .. math.random(1, 3)))

		slot6 = slot1_2:Find("award")
		slot7 = slot1_2:Find("award_list")

		setActive(slot6, false)
		removeAllChildren(slot7)

		if slot1_1 then
			for slot11, slot12 in ipairs(slot1_1) do
				local slot14_2
				slot13 = cloneTplTo(slot6, slot7)
				slot14_2 = {
					type = slot12.type,
					id = slot12.id,
					count = slot12.count
				}

				updateDrop(slot13, slot14_2)
				onButton(slot0_1, slot13, function ()
					slot0_1:emit(BaseUI.ON_DROP, slot14_2)
				end, SFX_PANEL)
			end
		end

		slot8 = slot0_1

		slot8:emit(ActivityMainScene.LOCK_ACT_MAIN, false)
		onButton(slot0_1, slot1_2, function ()
			setActive(slot1_2, false)
			slot3_1()
		end)
	end)
	setActive(slot6_1.gameObject, true)
end

slot0.bobingUpdate = function(slot0_1)
	local slot2, slot4, slot7, slot8, slot1_1, slot3_1
	slot1_1 = slot0_1.activity
	slot2 = findTF(slot0_1._tf, "bobing")
	slot3_1 = slot0_1.bobingWrap

	if not slot3_1 then
		local slot5_1, slot6_1
		slot3_1 = {}
		slot4 = slot0_1._tf
		slot3_1.bg = slot4:Find("AD")
		slot3_1.progress = slot2:Find("award/nums")
		slot3_1.get = slot2:Find("award/get")
		slot3_1.nums = slot2:Find("nums/text")
		slot3_1.bowlDisable = slot2:Find("bowl_disable")
		slot3_1.bowlEnable = slot2:Find("bowl_enable")
		slot4 = slot3_1.bowlEnable
		slot3_1.bowlShine = slot4:Find("bowl_shine")
		slot3_1.btnRule = slot2:Find("btnRule")
		slot3_1.layerRule = slot2:Find("rule")
		slot4 = slot3_1.layerRule
		slot3_1.btnReturn = slot4:Find("btnReturn")
		slot4 = slot3_1.layerRule
		slot3_1.item = slot4:Find("item")
		slot4 = slot3_1.layerRule
		slot3_1.top = slot4:Find("top")
		slot4 = slot3_1.layerRule
		slot3_1.itemRow = slot4:Find("row")
		slot4 = slot3_1.layerRule
		slot3_1.itemColumn = slot4:Find("column")

		setActive(slot3_1.layerRule, false)
		setActive(slot3_1.item, false)
		setActive(slot3_1.itemRow, false)
		setActive(slot3_1.itemColumn, true)

		slot4 = pg.gameset.bb_front_awards.description
		slot5_1 = slot4[1]
		slot6_1 = _.slice(slot4, 2, #slot4 - 1)
		slot7 = UIItemList.New(slot3_1.top, slot3_1.item)

		slot7:make(function (slot0, slot1, slot2)
			if slot0 == UIItemList.EventUpdate then
				local slot3_2
				slot3_2 = {
					type = slot5_1[slot1 + 1][1],
					id = slot5_1[slot1 + 1][2],
					count = slot5_1[slot1 + 1][3]
				}

				updateDrop(slot2, slot3_2)
				onButton(slot0_1, slot2, function ()
					slot0_1:emit(BaseUI.ON_DROP, slot3_2)
				end, SFX_PANEL)
			end
		end)
		slot7:align(#slot5_1)

		slot8 = UIItemList.New(slot3_1.itemColumn, slot3_1.itemRow)

		slot8:make(function (slot0, slot1, slot2)
			local slot4
			if slot0 == UIItemList.EventUpdate then
				local slot3_2
				slot3_2 = slot6_1[slot1 + 1]
				slot4 = UIItemList.New(slot2, slot3_1.item)

				slot4:make(function (slot0, slot1, slot2)
					if slot0 == UIItemList.EventUpdate then
						local slot3_3
						slot3_3 = {
							type = slot3_2[slot1 + 1][1],
							id = slot3_2[slot1 + 1][2],
							count = slot3_2[slot1 + 1][3]
						}

						updateDrop(slot2, slot3_3)
						onButton(slot0_1, slot2, function ()
							slot0_1:emit(BaseUI.ON_DROP, slot3_3)
						end, SFX_PANEL)
					end
				end)
				slot4:align(#slot3_2)
			end
		end)
		slot8:align(#slot6_1)
		onButton(slot0_1, slot3_1.btnRule, function ()
			setActive(slot3_1.layerRule, true)
		end, SFX_PANEL)
		onButton(slot0_1, slot3_1.btnReturn, function ()
			setActive(slot3_1.layerRule, false)
		end, SFX_CANCEL)
		onButton(slot0_1, slot3_1.bowlEnable, function ()
			local slot0
			slot0 = slot0_1

			slot0:emit(ActivityMainScene.LOCK_ACT_MAIN, true)

			slot0 = slot0_1

			slot0:displayBBAnim(function ()
				slot0_1:emit(ActivityMediator.EVENT_OPERATION, {
					cmd = 1,
					activity_id = slot1_1.id
				})
			end)
		end, SFX_PANEL)

		slot0_1.bobingWrap = slot3_1
	end

	slot4 = slot1_1:getConfig("config_id")

	setActive(slot3_1.layerRule, false)
	setActive(slot3_1.get, slot4 <= slot1_1.data1)
	setActive(slot3_1.bowlDisable, slot1_1.data2 == 0)
	setActive(slot3_1.bowlEnable, slot1_1.data2 > 0)

	if slot1_1.data2 < 1 then
		LeanTween.alpha(slot3_1.bowlShine, 1, 1):setLoopPingPong()
	else
		LeanTween.cancel(slot3_1.bowlShine.gameObject)
	end

	setText(slot3_1.progress, string.format("<color=#%s>%s</color> %s", "FFD43F", math.min(slot1_1.data1, slot4) .. "/", slot4))
	setActive(slot3_1.progress, slot1_1.data1 < slot4)
	setText(slot3_1.nums, string.format("<color=#%s>%s</color>", slot1_1.data2 == 0 and "FFD43F" or "d2d4db", slot1_1.data2))
end

slot0.displayBBAnim = function(slot0_1, slot1_1)
	local slot2, slot6, slot8, slot9, slot10, slot3_1, slot4_1, slot5_1
	slot2 = slot0_1._tf:Find("bobing/bb_anim")
	slot3_1 = slot2:Find("ship")
	slot4_1 = slot2:Find("bowl")

	if not slot0_1.animBowl then
		slot0_1.animBowl = slot4_1:GetComponent(typeof(SpineAnimUI))
		slot5_1 = slot0_1.animBowl

		slot5_1:SetAction("bobing", 0)

		slot5_1 = slot0_1.animBowl

		slot5_1:SetActionCallBack(function (slot0)
			if slot0 == "finsih" then
				setActive(slot3_1, false)
				setActive(slot4_1, false)
				slot1_1()
			end
		end)
	end

	slot5_1 = function()
		setActive(slot3_1, true)
		setActive(slot4_1, true)
		slot0_1.model:GetComponent(typeof(SpineAnimUI)):SetAction("victory", 0)
	end

	if not slot0_1.model then
		slot6 = getProxy(PlayerProxy)
		slot8 = getProxy(BayProxy)
		slot9 = slot8:getShipById(slot6:getRawData().character)
		slot10 = PoolMgr.GetInstance()

		slot10:GetSpineChar(slot9:getPrefab(), false, function (slot0)
			slot0_1.model = slot0
			slot0_1.model.transform.localScale = Vector3(0.5, 0.5, 1)

			slot0_1.model.transform:SetParent(slot3_1, false)
			slot5_1()
		end)
	else
		slot5_1()
	end

	setActive(slot2, true)
end

slot0.displayBBResult = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot5, slot6, slot8, slot9, slot10, slot12, slot14, slot16, slot4_1, slot7_1, slot11_1, slot13_1
	slot0_1.animation = findTF(slot0_1._tf, "bobing")

	setActive(slot0_1.animation:Find("bb_anim"), false)

	slot4_1 = slot0_1.animation:Find("bb_result")
	slot5 = slot4_1:Find("numbers")
	slot6 = slot4_1:Find("number")
	slot7_1 = slot4_1:Find("rank")
	slot8 = slot4_1:Find("bgRank")

	setActive(slot6, false)

	slot9 = slot4_1:Find("award")
	slot10 = slot4_1:Find("award_list")

	setActive(slot9, false)
	removeAllChildren(slot10)

	if slot1 then
		for slot14, slot15_1 in ipairs(slot1) do
			local slot17_1
			slot16 = cloneTplTo(slot9, slot10)
			slot17_1 = {
				type = slot15_1.type,
				id = slot15_1.id,
				count = slot15_1.count
			}

			updateDrop(slot16, slot17_1)
			onButton(slot0_1, slot16, function ()
				slot0_1:emit(BaseUI.ON_DROP, slot17_1)
			end, SFX_PANEL)
		end
	end

	slot11_1 = UIItemList.New(slot5, slot6)

	slot11_1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot0_1:setSpriteTo("bobing/bb_icon/dice" .. slot2_1[slot1 + 1], slot2)
			setImageAlpha(slot2, 0)
		end
	end)
	slot11_1:align(#slot2_1)

	slot12 = ActivityConst.BBRule(slot2_1)

	setActive(slot7_1, slot12 < 7)
	setActive(slot8, slot12 < 7)

	if slot12 < 7 then
		slot0_1:setSpriteTo("bobing/bb_icon/rank" .. slot12, slot7_1)
		setImageAlpha(slot7_1, 0)
	end

	slot13_1 = false
	slot14 = LeanTween.value(go(slot5), 0, 1, 1)
	slot14 = slot14:setOnUpdate(System.Action_float(function (slot0_2)
		local slot1
		slot1 = slot11_1

		slot1:each(function (slot0, slot1)
			setImageAlpha(slot1, slot0_2)
		end)
	end))

	if slot12 == 7 then
		slot14:setOnComplete(System.Action(function ()
			slot0_1:emit(ActivityMainScene.LOCK_ACT_MAIN, false)

			slot13_1 = true
		end))
	else
		local slot15_1
		LeanTween.value(go(slot7_1), 0, 1, 0.2):setDelay(1):setOnUpdate(System.Action_float(function (slot0)
			setImageAlpha(slot7_1, slot0)

			slot7_1.localScale = Vector3.Lerp(Vector3(2, 2, 2), Vector3.one, slot0)
		end))

		slot15_1 = slot4_1:Find("rank_p")
		slot15_1 = slot15_1 or cloneTplTo(slot7_1, slot4_1, "rank_p")

		slot0_1:setSpriteTo("bobing/bb_icon/rank" .. slot12, slot15_1)
		slot0_1:setSpriteTo("bobing/bb_icon/rank" .. slot12, slot7_1)
		LeanTween.value(go(slot15_1), 1, 0, 0.3):setDelay(1.5):setOnUpdate(System.Action_float(function (slot0)
			setImageAlpha(slot15_1, slot0)

			slot15_1.localScale = Vector3.Lerp(Vector3(2, 2, 2), Vector3.one, slot0)
		end)):setOnComplete(System.Action(function ()
			slot0_1:emit(ActivityMainScene.LOCK_ACT_MAIN, false)

			slot13_1 = true
		end))
	end

	setActive(slot4_1, true)
	onButton(slot0_1, slot4_1, function ()
		if slot13_1 then
			setActive(slot4_1, false)
			slot3_1()
		end
	end)
end

slot0.setSpriteTo = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot2:GetComponent(typeof(Image))
	slot4.sprite = slot0._tf:Find(slot1):GetComponent(typeof(Image)).sprite

	if slot3 then
		slot4:SetNativeSize()
	end
end

slot0.OnDestroy = function(slot0)
	if slot0.bobingWrap then
		clearImageSprite(slot0.bobingWrap.bg)
		LeanTween.cancel(slot0.bobingWrap.bowlShine.gameObject)
	end
end

return slot0
