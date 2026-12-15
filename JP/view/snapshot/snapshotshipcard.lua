local slot0, slot1_0
slot0 = class("SnapshotShipCard")
slot0.TypeCard = 1
slot0.TypeTrans = 2
slot1_0 = pg.ship_data_group

slot0.Ctor = function(slot0, slot1)
	slot0.go = slot1
	slot0.tr = slot1.transform
	slot0.btn = GetOrAddComponent(slot1, "Button")
	slot0.content = findTF(slot0.tr, "content").gameObject

	setActive(findTF(slot0.content, "dockyard"), false)
	setActive(findTF(slot0.content, "collection"), true)

	slot0.shipFrameImg = findTF(slot0.content, "front/frame")
	slot0.iconShip = findTF(slot0.content, "ship_icon"):GetComponent(typeof(Image))
	slot0.imageBg = findTF(slot0.content, "bg"):GetComponent(typeof(Image))
	slot0.labelName = findTF(slot0.content, "info/name_mask/name")
	slot0.iconType = findTF(slot0.content, "info/top/type"):GetComponent(typeof(Image))
	slot0.ringTF = findTF(slot0.content, "front/ring")
	slot0.maskTF = findTF(slot0.content, "collection/mask")
	slot0.heart = findTF(slot0.content, "collection/heart")
	slot0.labelHeart = findTF(slot0.heart, "heart"):GetComponent(typeof(Text))
	slot0.labelHeartIcon = findTF(slot0.heart, "icon"):GetComponent(typeof(Image))
	slot0.labelHeartPlus = findTF(slot0.heart, "heart+"):GetComponent(typeof(Text))
	slot0.imageUnknown = findTF(slot0.tr, "unknown"):GetComponent(typeof(Image))

	ClearTweenItemAlphaAndWhite(slot0.go)
end

slot0.update = function(slot0, slot1, slot2, slot3, slot4, slot5)
	local slot6
	TweenItemAlphaAndWhite(slot0.go)

	slot6 = ShipGroup.getState(slot5, slot2, slot3)

	if slot0.code ~= slot1 or slot0.shipGroup ~= slot2 or slot0.showTrans ~= slot3 or slot0.propose ~= slot4 or slot0.state ~= slot6 then
		slot0.code = slot1
		slot0.shipGroup = slot2
		slot0.showTrans = slot3
		slot0.propose = slot4
		slot0.state = slot6
		slot0.config = slot1_0[slot5]

		slot0:flush()
	end
end

slot0.flush = function(slot0_1)
	local slot1, slot2, slot3
	slot1 = slot0_1.shipGroup

	if slot1 then
		slot2 = slot1:rarity2bgPrint(slot0_1.showTrans)
		slot3 = slot1:getPainting(slot0_1.showTrans)

		GetImageSpriteFromAtlasAsync("bg/star_level_card_" .. slot2, "", slot0_1.imageBg)

		slot0_1.iconShip.sprite = GetSpriteFromAtlas("shipYardIcon/unknown", "")

		LoadSpriteAsync("shipYardIcon/" .. slot3, function (slot0)
			if slot0_1.go then
				slot0_1.iconShip.sprite = slot0
			end
		end)

		slot0_1.iconType.sprite = GetSpriteFromAtlas("shiptype", shipType2print(slot1:getShipType(slot0_1.showTrans)))

		setScrollText(slot0_1.labelName, slot1:getName(slot0_1.showTrans))

		slot0_1.labelHeart.text = slot1.hearts > 999 and "999" or tostring(slot1.hearts)

		setActive(slot0_1.labelHeartPlus, slot1.hearts > 999)

		slot0_1.labelHeart.color = slot1.iheart and Color.New(1, 0.6, 0.6) or Color.New(1, 1, 1)
		slot0_1.labelHeartIcon.color = slot1.iheart and Color.New(1, 0.6, 0.6) or Color.New(1, 1, 1)
		slot0_1.labelHeartPlus.color = slot1.iheart and Color.New(1, 0.6, 0.6) or Color.New(1, 1, 1)

		setShipCardFrame(slot0_1.shipFrameImg, slot2)
	end

	slot0_1.content:SetActive(tobool(slot1))
	slot0_1.imageUnknown.gameObject:SetActive(not slot1)

	slot0_1.btn.targetGraphic = slot1 and slot0_1.imageFrame or slot0_1.imageUnknown

	setActive(slot0_1.ringTF, slot0_1.propose)
end

slot0.clear = function(slot0)
	ClearTweenItemAlphaAndWhite(slot0.go)

	slot0.shipGroup = nil
	slot0.showTrans = nil
	slot0.propose = nil
	slot0.code = nil
end

return slot0
