slot0 = class("BeachGuardGameUI")

slot0.Ctor = function(slot0_1, slot1, slot2, slot3)
	local slot4
	slot0_1._tf = slot1
	slot0_1._event = slot3
	slot0_1._gameData = slot2
	slot0_1.gameUI = findTF(slot0_1._tf, "ui/gameUI")
	slot0_1.asset = slot0_1._gameData.asset
	slot4 = GameObject.Find("UICamera")
	slot0_1._uiCamera = slot4:GetComponent(typeof(Camera))

	onButton(slot0_1._event, findTF(slot0_1.gameUI, "ad/topRight/btnStop"), function ()
		slot0_1._event:emit(BeachGuardGameView.OPEN_PAUSE_UI)
		slot0_1._event:emit(BeachGuardGameView.PAUSE_GAME, true)
	end)
	onButton(slot0_1._event, findTF(slot0_1.gameUI, "ad/btnLeave"), function ()
		slot0_1._event:emit(BeachGuardGameView.OPEN_LEVEL_UI)
		slot0_1._event:emit(BeachGuardGameView.PAUSE_GAME, true)
	end)

	slot0_1.gameTimeS = findTF(slot0_1.gameUI, "ad/top/time/s")
	slot0_1.scoreTf = findTF(slot0_1.gameUI, "ad/top/score")
	slot0_1.bottom = findTF(slot0_1.gameUI, "bottom")
	slot0_1.goods = findTF(slot0_1.gameUI, "bottom/goods")
	slot0_1.goodsNum = findTF(slot0_1.gameUI, "bottom/goods/num")
	slot0_1.goodsAdd = findTF(slot0_1.gameUI, "bottom/goods/add")
	slot0_1.charContent = findTF(slot0_1.gameUI, "bottom/charContainer/content")
	slot0_1.cardTpl = findTF(slot0_1.gameUI, "bottom/cardTpl")
	slot0_1.dragChar = findTF(slot0_1.gameUI, "bottom/dragChar")

	setActive(slot0_1.dragChar, false)

	slot0_1.cards = {}
	slot0_1.cardPool = {}
	slot0_1.dragData = {}
	slot0_1.recycleFlag = false
	slot0_1.btnRecycle = findTF(slot0_1.gameUI, "bottom/recycles")

	onButton(slot0_1._event, slot0_1.btnRecycle, function ()
		slot0_1.recycleFlag = true

		setActive(slot0_1.btnRecycle, false)
		setActive(slot0_1.btnMask, true)
		slot0_1._event:emit(BeachGuardGameView.RECYCLES_CHAR, true)
	end)

	slot0_1.enemyComming = findTF(slot0_1.gameUI, "enemyComming")
	slot0_1.btnMask = findTF(slot0_1.gameUI, "bottom/recycleMask")

	onButton(slot0_1._event, slot0_1.btnMask, function ()
		slot0_1:cancelRecycle()
	end)

	slot0_1.enemyProgress = findTF(slot0_1.gameUI, "ad/enemyProgress")
	slot0_1.bossRate = findTF(slot0_1.gameUI, "ad/bossRate")
end

slot0.cancelRecycle = function(slot0)
	slot0.recycleFlag = false

	setActive(slot0.btnRecycle, true)
	setActive(slot0.btnMask, false)
	slot0._event:emit(BeachGuardGameView.RECYCLES_CHAR, false)
end

slot0.show = function(slot0, slot1)
	slot0.recycleFlag = false

	setActive(slot0.btnRecycle, true)
	setActive(slot0.btnMask, false)
	setActive(slot0.gameUI, slot1)
end

slot0.firstUpdate = function(slot0, slot1)
	local slot2
	slot2 = slot1.chapter
	slot3 = BeachGuardConst.chapter_data[slot2]
	slot0.enemyTime = BeachGuardConst.chapater_enemy[slot2].time

	if not slot0.enemyTime or slot0.enemyTime == 0 then
		setActive(slot0.enemyProgress, false)
		setActive(slot0.bossRate, false)
	else
		setActive(slot0.enemyProgress, true)
		setActive(slot0.bossRate, true)
	end

	slot0.bossRateNum = BeachGuardConst.chapater_enemy[slot2].boss_rate

	if not slot0.bossRateNum or slot0.bossRateNum == 0 then
		setActive(slot0.bossRate, false)
	else
		setActive(slot0.bossRate, true)
		setSlider(slot0.bossRate, 0, 1, slot0.bossRateNum)
	end

	setActive(slot0.enemyComming, false)

	slot0.showCards = slot3.show_card
	slot0.runningData = slot1
	slot0.recycleFlag = false

	setActive(slot0.btnRecycle, true)
	setActive(slot0.btnMask, false)
	setActive(slot0.goodsAdd, false)
	slot0:resetChaCard()
	slot0:createCharCard()
	slot0:update()
end

slot0.update = function(slot0)
	local slot1, slot8, slot12
	slot1 = slot0.runningData.goodsNum
	slot2 = slot0.runningData.sceneChars

	for slot6 = 1, #slot0.cards do
		slot7 = slot0.cards[slot6].config
		slot8 = slot0.cards[slot6].tf
		slot10 = slot7.once
		slot11 = slot7.char_id
		slot12 = GetComponent(slot8, typeof(CanvasGroup))

		if slot1 < slot7.cost then
			slot12.blocksRaycasts = false
			slot12.interactable = false

			setActive(findTF(slot8, "mask"), true)
		elseif slot10 and table.contains(slot2, slot11) then
			slot12.blocksRaycasts = false
			slot12.interactable = false

			setActive(findTF(slot8, "mask"), true)
		else
			slot12.blocksRaycasts = true
			slot12.interactable = true

			setActive(findTF(slot8, "mask"), false)
		end
	end

	setText(slot0.scoreTf, slot0.runningData.scoreNum)
	setText(slot0.gameTimeS, math.ceil(slot0.runningData.gameTime))

	if slot0.enemyTime and slot0.enemyTime > 0 then
		setSlider(slot0.enemyProgress, 0, 1, (slot0.enemyTime - slot0.runningData.gameStepTime) / slot0.enemyTime)
	end

	setText(slot0.goodsNum, slot1)
end

slot0.updateGoods = function(slot0, slot1, slot2)
	if slot1 and slot1 > 0 then
		setActive(slot0.goodsAdd, false)
		setText(findTF(slot0.goodsAdd, "text"), "+" .. tostring(slot1))
		setActive(slot0.goodsAdd, true)
	end
end

slot0.createCharCard = function(slot0_1)
	local slot5, slot7, slot8, slot9, slot10
	for slot4 = 1, #slot0_1.showCards do
		local slot6_1
		slot5 = slot4
		slot6_1 = BeachGuardConst.char_card[slot0_1.showCards[slot4]]
		slot7 = slot0_1:getCardFromPool(slot6_1.id)
		slot8 = nil

		if not slot7 then
			slot8 = tf(instantiate(slot0_1.cardTpl))

			SetParent(slot8, slot0_1.charContent)

			slot7 = {
				tf = slot8,
				config = slot6_1
			}
		else
			slot8 = slot7.tf
		end

		table.insert(slot0_1.cards, slot7)
		setActive(slot8, true)

		slot9 = GetComponent(findTF(slot8, "icon"), typeof(Image))
		slot9.sprite = BeachGuardAsset.getCardQIcon(slot6_1.icon)

		slot9:SetNativeSize()

		slot10 = GetOrAddComponent(slot8, typeof(EventTriggerListener))

		ClearEventTrigger(slot10)
		slot10:AddBeginDragFunc(function (slot0, slot1)
			local slot2
			if slot0_1.recycleFlag then
				return
			end

			setActive(slot0_1.dragChar, true)

			slot2 = GetComponent(findTF(slot0_1.dragChar, "icon"), typeof(Image))
			slot2.sprite = BeachGuardAsset.getCardIcon(slot6_1.icon)

			slot2:SetNativeSize()

			slot0_1.dragData = {
				flag = true,
				config = slot6_1
			}

			slot0_1._event:emit(BeachGuardGameView.DRAG_CHAR, slot0_1.dragData)
		end)
		slot10:AddDragFunc(function (slot0, slot1)
			local slot2, slot3
			if slot0_1.recycleFlag then
				return
			end

			slot2 = slot1.position
			slot2.y = slot2.y
			slot3 = slot0_1._uiCamera:ScreenToWorldPoint(slot2)
			slot0_1.dragChar.anchoredPosition = slot0_1.bottom:InverseTransformPoint(slot3)

			if not slot0_1.dragData.pos then
				slot0_1.dragData.pos = Vector3(0, 0)
			end

			slot0_1.dragData.pos.x = slot3.x
			slot0_1.dragData.pos.y = slot3.y
			slot0_1.dragData.pos.z = slot3.z
		end)
		slot10:AddDragEndFunc(function (slot0, slot1)
			if slot0_1.recycleFlag then
				return
			end

			setActive(slot0_1.dragChar, false)

			slot0_1.dragData.flag = false
			slot0_1.dragData.pos = nil

			slot0_1._event:emit(BeachGuardGameView.DRAG_CHAR, slot0_1.dragData)
		end)
		setText(findTF(slot8, "cost"), tostring(slot6_1.cost))
	end
end

slot0.getCardFromPool = function(slot0, slot1)
	for slot5 = #slot0.cardPool, 1, -1 do
		if slot0.cardPool[slot5].config.id == slot1 then
			return table.remove(slot0.cardPool, slot5)
		end
	end

	return nil
end

slot0.resetChaCard = function(slot0)
	for slot4 = 1, #slot0.cards do
		slot5 = slot0.cards[slot4].tf

		setActive(findTF(slot5, "mask"), false)

		GetComponent(findTF(slot5, "icon"), typeof(Image)).sprite = nil

		setText(findTF(slot5, "cost"), "0")
		setActive(slot5, false)
		ClearEventTrigger(GetOrAddComponent(slot5, typeof(EventTriggerListener)))
	end

	for slot4 = #slot0.cards, 1, -1 do
		table.insert(slot0.cardPool, table.remove(slot0.cards, slot4))
	end
end

slot0.setEnemyComming = function(slot0)
	setActive(slot0.enemyComming, false)
	setActive(slot0.enemyComming, true)
end

slot0.setDragCallback = function(slot0, slot1)
end

return slot0
