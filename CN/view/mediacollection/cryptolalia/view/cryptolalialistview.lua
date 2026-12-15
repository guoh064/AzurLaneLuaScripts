local slot0_0
slot0_0 = class("CryptolaliaListView", import("view.base.BaseSubView"))

slot0_0.getUIName = function(slot0)
	return "CryptolaliaListui"
end

slot0_0.OnLoaded = function(slot0_1)
	slot0_1.cards = {}
	slot0_1.scrollrect = slot0_1._tf:Find("frame/view"):GetComponent("LScrollRect")

	slot0_1.scrollrect.onInitItem = function(slot0)
		slot0_1:OnInitItem(slot0)
	end

	slot0_1.scrollrect.onUpdateItem = function(slot0, slot1)
		slot0_1:onUpdateItem(slot0, slot1)
	end

	slot0_1.frameTr = slot0_1._tf:Find("frame")
	slot0_1.subTitleTxt = slot0_1._tf:Find("frame/subtitle"):GetComponent(typeof(Text))

	setText(slot0_1._tf:Find("frame/title"), i18n("cryptolalia_list_title"))
end

slot0_0.OnInit = function(slot0)
end

slot0_0.OnInitItem = function(slot0_1, slot1)
	local slot2_1, slot3_1
	slot2_1 = function()
		if not slot0_1.cryptolaliaId then
			return
		end

		for slot3, slot4 in pairs(slot0_1.cards) do
			if slot4.cryptolalia.id == slot0_1.cryptolaliaId then
				slot4:Update(slot4.cryptolalia, slot0_1.langType, false)
			end
		end
	end

	slot3_1 = CryptolaliaCard.New(slot1)

	onButton(slot0_1, slot3_1._go, function ()
		if slot0_1:CanSwitch() then
			slot2_1()

			slot0_1.cryptolaliaId = slot3_1.cryptolalia.id

			slot3_1:Update(slot3_1.cryptolalia, slot0_1.langType, true)
			slot0_1:SelectCard(slot0_1.cryptolaliaId)
		end
	end, SFX_PANEL)

	slot0_1.cards[slot1] = slot3_1
end

slot0_0.CanSwitch = function(slot0)
	return not slot0.scrollRect.inAnimation
end

slot0_0.onUpdateItem = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot0.cards[slot2]

	if not slot3 then
		slot0:OnInitItem(slot2)

		slot3 = slot0.cards[slot2]
	end

	slot4 = slot0.displays[slot1 + 1]

	slot3:Update(slot4, slot0.langType, slot4.id == slot0.cryptolaliaId)
end

slot0_0.Show = function(slot0_1, slot1_1, slot2_1, slot3_1, slot4)
	slot0_1.scrollRect = slot4

	slot0_0.super.Show(slot0_1)
	seriesAsync({
		function (slot0)
			slot0_1:EnterAnimation(slot0)
		end,
		function (slot0)
			slot0_1:InitList(slot1_1, slot2_1, slot3_1)
			slot0_1:RegisterEvent()
			slot0()
		end
	})
end

slot0_0.EnterAnimation = function(slot0_1, slot1)
	local slot2
	slot2 = slot0_1.frameTr.sizeDelta.x

	LeanTween.value(slot0_1._tf.gameObject, slot2, 0, 0.3):setOnUpdate(System.Action_float(function (slot0)
		slot0_1._tf.localPosition = Vector3(slot0, slot0_1._tf.localPosition.y, 0)
	end)):setFrom(slot2):setEase(LeanTweenType.easeInOutSine):setOnComplete(System.Action(slot1))
end

slot0_0.InitList = function(slot0, slot1, slot2, slot3)
	slot0.cryptolaliaId = slot3
	slot0.langType = slot2
	slot0.displays = slot1

	slot0.scrollrect:SetTotalCount(#slot0.displays)

	slot0.subTitleTxt.text = i18n("cryptolalia_list_subtitle", #slot0.displays)
end

slot0_0.RegisterEvent = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:Hide()
	end, SFX_PANEL)
end

slot0_0.Hide = function(slot0)
	slot0_0.super.Hide(slot0)
	removeOnButton(slot0._tf)

	if LeanTween.isTweening(slot0._tf.gameObject) then
		LeanTween.cancel(slot0._tf.gameObject)
	end
end

slot0_0.SelectCard = function(slot0, slot1)
	slot0:emit(CryptolaliaScene.ON_SELECT, slot1)
end

slot0_0.OnDestroy = function(slot0)
	for slot4, slot5 in pairs(slot0.cards) do
		slot5:Dispose()
	end

	slot0.cards = {}

	ClearLScrollrect(slot0.scrollrect)
end

return slot0_0
