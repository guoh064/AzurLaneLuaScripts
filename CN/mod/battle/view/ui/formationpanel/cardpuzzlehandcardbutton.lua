ys = ys or {}
slot0 = ys
slot1 = slot0.Battle.BattleConfig
slot0.Battle.CardPuzzleHandCardButton = class("CardPuzzleHandCardButton")
slot2 = slot0.Battle.CardPuzzleHandCardButton
slot2.__name = "CardPuzzleHandCardButton"

slot2.Ctor = function(slot0, slot1)
	slot0._go = slot1

	slot0:init()
end

slot2.SetCardInfo = function(slot0, slot1)
	slot0._cardInfo = slot1

	slot0:updateCardView()
end

slot2.UpdateTotalCost = function(slot0)
	if slot0._cardInfo then
		setText(slot0._costTxt, slot0._cardInfo:GetTotalCost())
	end
end

slot2.ConfigCallback = function(slot0, slot1)
	slot0._callback = slot1
end

slot2.init = function(slot0_1)
	slot0_1._btnTF = slot0_1._go.transform
	slot0_1._icon = slot0_1._btnTF:Find("skill_icon/unfill")
	slot0_1._costTxt = slot0_1._btnTF:Find("cost/cost_label")
	slot0_1._cardName = slot0_1._btnTF:Find("name")
	slot0_1._cardType = slot0_1._btnTF:Find("icon_bg")
	slot0_1._cardTypeList = {}

	for slot4 = 1, 3 do
		table.insert(slot0_1._cardTypeList, slot0_1._cardType:Find("card_type_" .. slot4))
	end

	slot0_1._cardRarity = slot0_1._btnTF:Find("bg")
	slot0_1._cardRarityList = {}

	for slot4 = 0, 4 do
		table.insert(slot0_1._cardRarityList, slot0_1._cardRarity:Find("rarity_" .. slot4))
	end

	slot0_1._tag = slot0_1._btnTF:Find("tag")

	GetComponent(slot0_1._btnTF, "EventTriggerListener"):AddPointUpFunc(function ()
		if slot0_1._cardInfo then
			slot0_1._callback(slot0_1._cardInfo)
		end
	end)
end

slot2.updateCardView = function(slot0)
	if slot0._cardInfo then
		setActive(slot0._btnTF, true)
		setText(slot0._costTxt, slot0._cardInfo:GetTotalCost())
		setText(slot0._cardName, slot0._cardInfo:GetCardTemplate().name)
		setText(slot0._tag, "词缀功能TODO")

		slot1 = slot0._cardInfo:GetRarity()
		slot2 = slot0._cardInfo:GetCardType()

		for slot6, slot7 in ipairs(slot0._cardRarityList) do
			setActive(slot7, slot6 == slot1 + 1)
		end

		for slot6, slot7 in ipairs(slot0._cardTypeList) do
			setActive(slot7, slot6 == slot2)
		end

		GetImageSpriteFromAtlasAsync("skillicon/" .. slot0._cardInfo:GetIconID(), "", slot0._icon)
	else
		setActive(slot0._btnTF, false)
	end
end

slot2.Dispose = function(slot0)
end
