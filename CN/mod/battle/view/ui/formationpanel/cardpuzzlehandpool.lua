local slot1, slot3, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleCardPuzzleEvent
slot0_0.Battle.CardPuzzleHandPool = class("CardPuzzleHandPool")
slot3 = slot0_0.Battle.CardPuzzleHandPool
slot3.__name = "CardPuzzleHandPool"

slot3.Ctor = function(slot0, slot1)
	slot0._go = slot1

	slot0:init()
	pg.DelegateInfo.New(slot0)
end

slot3.SetCardPuzzleComponent = function(slot0, slot1)
	slot0._cardPuzzleInfo = slot1
	slot0._hand = slot0._cardPuzzleInfo:GetHand()

	for slot5 = 1, slot0_0.Battle.BattleFleetCardPuzzleHand.MAX_HAND do
		slot0:instCardView()
	end

	slot0._hand:RegisterEventListener(slot0, slot2_0.UPDATE_CARDS, slot0.onUpdateCards)
	slot0._cardPuzzleInfo:RegisterEventListener(slot0, slot2_0.UPDATE_FLEET_ATTR, slot0.onUpdateFleetAttr)
	slot0:onUpdateCards()
end

slot3.onUpdateCards = function(slot0, slot1)
	slot2 = slot0._hand:GetCardList()

	for slot6 = 1, slot0._hand.MAX_HAND do
		slot0._cardList[slot6]:SetCardInfo(slot2[slot6])
	end
end

slot3.onUpdateFleetAttr = function(slot0, slot1)
	for slot5 = 1, slot0._hand.MAX_HAND do
		slot0._cardList[slot5]:UpdateTotalCost()
	end
end

slot3.init = function(slot0)
	slot0_0.EventListener.AttachEventListener(slot0)

	slot0._cardList = {}
	slot0._cardContainer = slot0._go.transform:Find("card_container")
	slot0._cardTpl = slot0._go.transform:Find("card_tpl")
end

slot3.updateHandCard = function(slot0)
	for slot4, slot5 in ipairs(slot0._cardList) do
		slot5:updateCardView()
	end
end

slot3.sort = function(slot0)
end

slot3.instCardView = function(slot0_1)
	local slot2
	slot2 = slot0_0.Battle.CardPuzzleHandCardButton.New(go(cloneTplTo(slot0_1._cardTpl, slot0_1._cardContainer)))

	table.insert(slot0_1._cardList, slot2)
	slot2:ConfigCallback(function (slot0)
		slot0_1._cardPuzzleInfo:PlayCard(slot0)
	end)

	return slot2
end

slot3.test = function(slot0_1, slot1)
	slot0_1._testContainer = slot1

	LoadAnyAsync("ui/CardTowerCardCombat", "", typeof(GameObject), function (slot0)
		local slot7, slot8, slot9
		slot0_1._cardPool = pg.Pool.New(slot0_1._testContainer, slot0, 7, 20, false, false):InitSize()

		for slot5, slot6 in ipairs(slot0_1._hand:GetCardList()) do
			slot7 = slot0_1._cardPool:GetObject()
			slot8 = slot7.transform
			slot8.localScale = Vector3(0.57, 0.57, 0)
			slot9 = slot0_0.Battle.CardPuzzleCombatCard.New(slot8)

			slot9:SetCardInfo(slot6)
			slot9:UpdateView()

			slot0_1._modelClick = GetOrAddComponent(slot7, "ModelDrag")
			slot0_1._modelPress = GetOrAddComponent(slot7, "UILongPressTrigger")
			slot0_1._dragDelegate = GetOrAddComponent(slot7, "EventTriggerListener")

			pg.DelegateInfo.Add(slot0_1, slot0_1._modelClick.onModelClick)
			slot0_1._modelClick.onModelClick:AddListener(function ()
			end)
			pg.DelegateInfo.Add(slot0_1, slot0_1._modelPress.onLongPressed)

			slot0_1._modelPress.longPressThreshold = 1

			slot0_1._modelPress.onLongPressed:RemoveAllListeners()
			slot0_1._modelPress.onLongPressed:AddListener(function ()
			end)
		end
	end, true, true)
end

slot3.Dispose = function(slot0)
	slot0._cardTpl = nil
	slot0._cardContainer = nil
	slot0._cardList = nil

	pg.DelegateInfo.Dispose(slot0)
end
