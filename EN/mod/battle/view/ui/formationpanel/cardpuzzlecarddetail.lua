local slot1, slot3, slot0_0, slot2_0
ys = ys or {}
slot0_0 = ys
slot1 = slot0_0.Battle.BattleConfig
slot2_0 = slot0_0.Battle.BattleDataFunction
slot0_0.Battle.CardPuzzleCardDetail = class("CardPuzzleCardDetail")
slot3 = slot0_0.Battle.CardPuzzleCardDetail
slot3.__name = "CardPuzzleCardDetail"

slot3.Ctor = function(slot0, slot1)
	slot0._go = slot1
	slot0._tf = slot0._go.transform
	slot0._desc = slot0._tf:Find("Desc")
	slot0._affixList = slot0._tf:Find("affixList")
	slot0._affixContainer = slot0._affixList:Find("container")
	slot0._affixTpl = slot0._tf:Find("tpl")
	slot0._affixViewList = {}
	slot0._bound = 960 - rtf(slot0._tf).rect.width * 0.5
end

slot3.Dispose = function(slot0)
	slot0._affixList = nil
	slot0._affixContainer = nil
	slot0._affixTpl = nil
	slot0._desc = nil
	slot0._tf = nil
	slot0._go = nil
end

slot3.Active = function(slot0, slot1)
	setActive(slot0._go, slot1)
end

slot3.SetReferenceCard = function(slot0, slot1)
	local slot3, slot4, slot5, slot6
	slot3 = slot2_0.GetPuzzleCardDataTemplate(slot1:GetCardInfo():GetCardID())

	setText(slot0._desc, slot3.discript)

	slot4 = #slot3.label
	slot5 = 0

	while slot4 > slot5 do
		slot5 = slot5 + 1
		slot6 = slot0._affixViewList[slot5]

		if slot6 == nil then
			slot6 = slot0_0.Battle.CardPuzzleCardDetailAffix.New(cloneTplTo(slot0._affixTpl, slot0._affixContainer))

			table.insert(slot0._affixViewList, slot6)
		end

		slot6:SetAffixID(slot3.label[slot5])
	end

	for slot9, slot10 in ipairs(slot0._affixViewList) do
		slot10:SetActive(slot9 <= slot5)
	end

	slot0._pos = slot0._pos or Vector3.New(0, 0, 0)
	slot6 = slot1:GetUIPos()

	if slot0._bound < slot6.x then
		slot0._pos.x = slot0._bound
	else
		slot0._pos.x = slot6.x
	end

	slot0._pos.y = slot6.y + 130
	slot0._tf.anchoredPosition = slot0._pos
end
