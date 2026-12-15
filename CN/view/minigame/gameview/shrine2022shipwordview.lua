slot0 = class("Shrine2022ShipWordView", import("...base.BaseSubView"))

slot0.getUIName = function(slot0)
	return "Shrine2022ShipWordUI"
end

slot0.OnInit = function(slot0)
	slot0:initData()
	slot0:initUI()
	pg.UIMgr.GetInstance():BlurPanel(slot0._tf)
	slot0:Show()
	slot0:playEnterAni(true)
end

slot0.OnDestroy = function(slot0)
	pg.UIMgr.GetInstance():UnOverlayPanel(slot0._tf)
	slot0:cleanManagedTween()
end

slot0.setUIData = function(slot0)
	slot0.shipWordSpriteList = {}
	slot1 = "shipword_" .. slot0.curSelectShip
	slot0.shipWordSpriteList[slot0.curSelectShip] = LoadSprite("Shrine2022/" .. slot1, slot1)
end

slot0.initData = function(slot0)
	slot0.curSelectShip = slot0.contextData.curSelectShip
end

slot0.initUI = function(slot0_1)
	local slot1
	slot0_1:setUIData()

	slot1 = slot0_1._tf
	slot0_1.bg = slot1:Find("BG")
	slot1 = slot0_1._tf
	slot0_1.wordImg = slot1:Find("Word")
	slot1 = slot0_1._tf
	slot0_1.cloud1 = slot1:Find("Cloud1")
	slot1 = slot0_1._tf
	slot0_1.cloud2 = slot1:Find("Cloud2")

	setImageSprite(slot0_1.wordImg, slot0_1.shipWordSpriteList[slot0_1.curSelectShip], true)
	onButton(slot0_1, slot0_1.bg, function ()
		slot0_1:closeMySelf()
	end, SFX_PANEL)
end

slot0.playEnterAni = function(slot0_1, slot1, slot2_1)
	local slot3_1, slot4_1, slot5_1, slot6_1, slot7_1, slot8_1, slot9_1, slot10_1, slot11_1
	slot3_1 = slot1 and 1000 or 0
	slot4_1 = slot1 and 0 or 1000
	slot5_1 = {
		x = slot3_1,
		y = rtf(slot0_1.cloud1).anchoredPosition.y
	}
	slot6_1 = slot1 and -1000 or 0
	slot7_1 = slot1 and 0 or -1000
	slot8_1 = {
		x = slot6_1,
		y = rtf(slot0_1.cloud2).anchoredPosition.y
	}
	slot9_1 = slot1 and 0 or 1
	slot10_1 = slot1 and 1 or 0
	slot11_1 = {
		x = slot9_1,
		y = slot9_1
	}
	slot0_1.isPlaying = true

	setLocalScale(slot0_1.wordImg, {
		x = 0,
		y = 0
	})
	setActive(slot0_1.wordImg, true)
	slot0_1:managedTween(LeanTween.value, nil, go(slot0_1.cloud1), 0, 1, 0.3):setOnUpdate(System.Action_float(function (slot0)
		local slot3
		slot3 = slot9_1 + (slot10_1 - slot9_1) * slot0
		slot5_1.x = slot3_1 + (slot4_1 - slot3_1) * slot0

		setAnchoredPosition(slot0_1.cloud1, slot5_1)

		slot8_1.x = slot6_1 + (slot7_1 - slot6_1) * slot0

		setAnchoredPosition(slot0_1.cloud2, slot8_1)

		slot11_1.x = slot3
		slot11_1.y = slot3

		setLocalScale(slot0_1.wordImg, slot11_1)
	end)):setOnComplete(System.Action(function ()
		slot0_1.isPlaying = false

		if slot2_1 then
			slot2_1()
		end
	end))
end

slot0.closeMySelf = function(slot0_1)
	if slot0_1.isPlaying then
		return
	end

	slot0_1:playEnterAni(false, function ()
		slot0_1:Destroy()
	end)
end

return slot0
