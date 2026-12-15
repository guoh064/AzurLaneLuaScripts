slot0 = class("CardPairsCard")
slot0.CARD_STATE_BACK = 0
slot0.CARD_STATE_FRONT = 1
slot0.CARD_STATE_HIDE = 2
slot0.ANI_TIME = 0.5

slot0.Ctor = function(slot0_1, slot1, slot2, slot3, slot4_1, slot5, slot6)
	pg.DelegateInfo.New(slot0_1)

	slot0_1.cardTf = slot1
	slot0_1.pics = slot2
	slot0_1.img = findTF(slot0_1.cardTf, "img")
	slot0_1.back = findTF(slot0_1.cardTf, "back")
	slot0_1.front = findTF(slot0_1.cardTf, "front")
	slot0_1.clearSign = findTF(slot0_1.cardTf, "gray")
	slot0_1.outline = GetComponent(slot0_1.front, typeof(Outline))

	slot0_1:setOutline(false)

	slot0_1.cardState = slot0_1.CARD_STATE_BACK
	slot0_1.canClick = true
	slot0_1.enable = true
	slot0_1.aniCallBack = slot6
	slot0_1.aniStartCallBak = slot5

	slot0_1:initCard(slot3)
	onButton(slot0_1, slot0_1.cardTf, function ()
		slot4_1(slot0_1)
	end)
end

slot0.getCardIndex = function(slot0)
	return slot0.cardIndex
end

slot0.setEnable = function(slot0, slot1)
	slot0.enable = slot1
end

slot0.setClear = function(slot0)
	setActive(slot0.clearSign, true)
	slot0:setOutline(false)

	slot0.canClick = false
end

slot0.setOutline = function(slot0, slot1)
	slot0.outline.enabled = slot1
end

slot0.initCard = function(slot0, slot1)
	slot0.cardIndex = slot1

	slot0:setSpriteTo(findTF(slot0.pics, "pic" .. slot1), slot0.img, false)
	setActive(slot0.clearSign, false)
	slot0:showBack()

	slot0.canClick = true
end

slot0.showBack = function(slot0)
	setActive(slot0.back, true)
	setActive(slot0.front, false)
	setActive(slot0.img, false)

	slot0.cardState = slot0.CARD_STATE_BACK

	slot0:setOutline(false)
end

slot0.showFront = function(slot0)
	setActive(slot0.back, false)
	setActive(slot0.front, true)
	setActive(slot0.img, true)

	slot0.cardState = slot0.CARD_STATE_FRONT
end

slot0.aniShowBack = function(slot0_1, slot1_1, slot2_1, slot3)
	local slot4
	slot0_1.canClick = false

	if slot1_1 then
		slot0_1:showBack()
	else
		slot0_1:showFront()
	end

	if not slot2_1 then
		slot0_1:aniStartCallBak(slot1_1)
	end

	slot0_1.cardTf.localScale = Vector3(1, 1, 1)
	slot4 = LeanTween.scale(go(slot0_1.cardTf), Vector3(0, 1, 1), slot0_1.ANI_TIME)
	slot4 = slot4:setDelay(defaultValue(slot3, 0))

	slot4:setOnComplete(System.Action(function ()
		local slot0
		if slot1_1 then
			slot0_1:showFront()
		else
			slot0_1:showBack()
		end

		slot0 = LeanTween.scale(go(slot0_1.cardTf), Vector3(1, 1, 1), slot0_1.ANI_TIME)

		slot0:setOnComplete(System.Action(function ()
			slot0_1.canClick = true

			if not slot2_1 then
				slot0_1:aniCallBack(slot1_1)
			end
		end))
	end))
end

slot0.setSpriteTo = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot2:GetComponent(typeof(Image))
	slot4.sprite = slot1:GetComponent(typeof(Image)).sprite

	if slot3 then
		slot4:SetNativeSize()
	end
end

slot0.clear = function(slot0)
	LeanTween.cancel(go(slot0.cardTf))
end

slot0.destroy = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
	LeanTween.cancel(go(slot0.cardTf))
end

return slot0
