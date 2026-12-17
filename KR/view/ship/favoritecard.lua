local slot0, slot1_0
slot0 = class("FavoriteCard")

slot0.Ctor = function(slot0, slot1, slot2)
	slot0.go = slot1
	slot0.tr = tf(slot1)
	slot0.charTpl = slot2
	slot0.charContainer = slot0.tr:Find("char_list")
	slot0.isInitChar = false
	slot0.maxStar = 0
	slot0.nameTF = slot0.tr:Find("bonus/name_bg/Text"):GetComponent(typeof(Text))
	slot0.unfinish = slot0.tr:Find("bonus/item_tpl/unfinish")
	slot0.get = slot0.tr:Find("bonus/item_tpl/get")
	slot0.got = slot0.tr:Find("bonus/item_tpl/got")
	slot0.lock = slot0.tr:Find("bonus/item_tpl/lock")
	slot0.tip = slot0.tr:Find("bonus/item_tpl/tip")
	slot0.starCount = slot0.tr:Find("bonus/process"):GetComponent(typeof(Text))
	slot0.awardTF = slot0.tr:Find("bonus/item_tpl")
	slot0.iconTF = slot0.awardTF:Find("icon_bg")
	slot0.box = slot0.tr:Find("box")
end

slot1_0 = function(slot0)
	local slot2, slot1_1
	slot1_1 = {
		go = slot0,
		tr = tf(slot0)
	}
	slot2 = slot1_1.tr
	slot1_1.icon = slot2:Find("icon")
	slot2 = slot1_1.icon
	slot1_1.iconImg = slot2:GetComponent(typeof(Image))
	slot1_1.stars = findTF(slot1_1.tr, "stars")
	slot1_1.starTpl = findTF(slot1_1.stars, "star")
	slot2 = findTF(slot1_1.tr, "name")
	slot1_1.name = slot2:GetComponent(typeof(Text))
	slot1_1.unkonwn = findTF(slot1_1.tr, "unkonwn")

	slot1_1.update = function(slot0_2, slot1, slot2)
		local slot3, slot4, slot5, slot7, slot9
		slot1_1.name.text = slot1:getConfig("name")

		LoadSpriteAsync("shipmodels/" .. Ship.getPaintingName(slot1.configId), "", function (slot0)
			if slot0 then
				rtf(slot0_2.icon).pivot = getSpritePivot(slot0)
				slot1_1.iconImg.sprite = slot0

				slot1_1.iconImg:SetNativeSize()

				slot0_2.icon.localPosition = Vector3(0, -85, 0)

				setActive(slot1_1.iconImg, true)
			end
		end)
		setActive(slot1_1.stars, slot2)

		if slot2 then
			slot7 = 1

			setImageColor(slot0_2.icon, Color.New(1, slot7, 1, 1))

			slot3 = slot1:getMaxStar()

			for slot7 = slot1_1.stars.childCount + 1, slot3 do
				cloneTplTo(slot1_1.starTpl, slot1_1.stars)
			end

			slot4 = {
				[4] = {
					1,
					2,
					3,
					4
				},
				[5] = {
					1,
					2,
					5,
					3,
					4
				},
				[6] = {
					1,
					2,
					5,
					6,
					3,
					4
				}
			}

			for slot8 = 1, 6 do
				slot9 = findTF(slot1_1.stars, "star_" .. slot8)

				setActive(slot9, slot8 <= slot3)
				setActive(slot9:Find("startpl"), false)
			end

			slot5 = slot4[slot3]

			for slot9 = 1, slot3 do
				setActive(findTF(slot1_1.stars, "star_" .. slot5[slot9]):Find("startpl"), slot9 <= slot2.star)
			end
		else
			setImageColor(slot0_2.icon, Color.New(0, 0, 0, 0.7))
		end

		setActive(slot1_1.unkonwn, not slot2)
	end

	return slot1_1
end

slot0.update = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot7, slot10, slot11, slot14
	slot0.favoriteVO = slot1
	slot0.shipGroups = slot2
	slot0.awards = slot3
	slot4 = {}
	slot5 = slot1:getConfig("char_list")

	for slot9 = slot0.charContainer.childCount, #slot5 - 1 do
		cloneTplTo(slot0.charTpl, slot0.charContainer)
	end

	for slot9 = 0, slot0.charContainer.childCount - 1 do
		slot10 = slot0.charContainer:GetChild(slot9)

		setActive(slot10, slot9 < #slot5)

		slot11 = slot5[slot9 + 1]

		if slot9 < #slot5 then
			slot4[slot11] = slot1_0(slot10)
		end
	end

	slot6 = 0
	slot7 = 0

	for slot11, slot12 in pairs(slot4) do
		slot14 = Ship.New({
			configId = slot11 * 10 + 1
		})

		slot12:update(slot14, slot2[slot11])

		slot6 = slot6 + (slot2[slot11] and slot2[slot11].star or 0)
		slot7 = slot7 + slot14:getMaxStar()
	end

	slot0.nameTF.text = slot1:getConfig("name")

	slot0:updateBound()
end

slot0.updateBound = function(slot0)
	local slot1, slot2, slot3, slot4
	slot0.state = slot0.favoriteVO:getState(slot0.shipGroups, slot0.awards)

	setActive(slot0.unfinish, slot0.state == Favorite.STATE_WAIT)
	setActive(slot0.get, slot0.state == Favorite.STATE_AWARD)
	setActive(slot0.got, slot0.state == Favorite.STATE_FETCHED)
	setActive(slot0.lock, slot0.state == Favorite.STATE_LOCK)
	setActive(slot0.tip, slot0.state == Favorite.STATE_AWARD)

	slot1 = slot0.favoriteVO:getNextAwardIndex(slot0.awards)
	slot2 = slot0.favoriteVO:getConfig("award_display")
	slot3 = slot2[slot1] and slot2[slot1]
	slot3 = slot3 or slot2[#slot2]

	updateDrop(slot0.awardTF, {
		type = slot3[1],
		id = slot3[2],
		count = slot3[3]
	})

	slot4 = slot0.favoriteVO:getConfig("level")
	slot0.starCount.text = slot0.favoriteVO:getStarCount(slot0.shipGroups) .. "/" .. (slot4[slot1] or slot4[#slot4])
end

return slot0
