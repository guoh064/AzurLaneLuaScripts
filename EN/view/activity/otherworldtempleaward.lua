local slot0, slot1_0, slot5_0
slot0 = class("OtherWorldTempleAward")
slot1_0 = "other_world_temple_award_last"
slot5_0 = {
	"other_world_temple_award_title_1",
	"other_world_temple_award_title_2",
	"other_world_temple_award_title_3"
}

slot0.Ctor = function(slot0_1, slot1, slot2)
	slot0_1._tf = slot1
	slot0_1._event = slot2

	onButton(slot0_1._event, findTF(slot0_1._tf, "ad/btnClose"), function ()
		slot0_1:setActive(false)
	end, SFX_CANCEL)
	onButton(slot0_1._event, findTF(slot0_1._tf, "ad/clickClose"), function ()
		slot0_1:setActive(false)
	end, SFX_CANCEL)

	slot0_1._awardTpl = findTF(slot0_1._tf, "ad/awards/content/awardTpl")

	setActive(slot0_1._awardTpl, false)

	slot0_1._awardItems = {}
	slot0_1._awardContent = findTF(slot0_1._tf, "ad/awards/content")
end

slot0.setData = function(slot0, slot1, slot2)
	slot0.templeIds = slot1
	slot0.shopDatasList = slot2
end

slot0.updateActivityPool = function(slot0, slot1)
	slot0.activityPools = slot1
end

slot0.updateSelect = function(slot0, slot1)
	local slot2, slot7
	slot2 = slot0.shopDatasList[slot1]

	slot0:updateItemsCount(#slot2)

	slot0.selectPool = slot0.activityPools[slot0.templeIds[slot1]]

	for slot6 = 1, #slot0._awardItems do
		slot7 = slot0._awardItems[slot6]

		setActive(slot7, false)

		if slot6 <= #slot2 then
			setActive(slot7, true)
			slot0:setItemData(slot7, slot2[slot6])
		end
	end

	setText(findTF(slot0._tf, "ad/title/text"), i18n(slot5_0[slot1]))
end

slot0.setItemData = function(slot0_1, slot1, slot2)
	local slot3, slot4, slot7, slot8, slot9_1
	slot3 = slot2.id
	slot4 = slot2.count
	slot7 = slot4 - (slot0_1.selectPool.awards[slot3] or 0)
	slot8 = pg.activity_random_award_item[slot3]
	slot9_1 = Drop.New({
		type = slot8.resource_category,
		id = slot8.commodity_id,
		count = slot8.num
	})

	updateDrop(findTF(slot1, "ad/icon/IconTpl"), slot9_1)
	onButton(slot0_1._event, slot1, function ()
		slot0_1._event:emit(BaseUI.ON_DROP, slot9_1)
	end, SFX_PANEL)
	setScrollText(findTF(slot1, "ad/name/text"), slot9_1:getName())
	setText(findTF(slot1, "ad/amount/text"), i18n(slot1_0, slot7, slot4))
	setActive(findTF(slot1, "ad/soldOut"), slot7 == 0)
end

slot0.updateItemsCount = function(slot0, slot1)
	slot2 = 0

	if slot1 > #slot0._awardItems then
		slot2 = slot1 - #slot0._awardItems
	end

	for slot6 = 1, slot2 do
		slot7 = tf(instantiate(slot0._awardTpl))

		SetParent(slot7, slot0._awardContent)
		table.insert(slot0._awardItems, slot7)
	end
end

slot0.setActive = function(slot0, slot1)
	setActive(slot0._tf, slot1)
end

return slot0
