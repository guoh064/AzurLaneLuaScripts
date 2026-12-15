local slot0_0
slot0_0 = class("CastStoryPlayer", import(".StoryPlayer"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.tpls = {
		slot0._tf:Find("resource/text_tpl"),
		slot0._tf:Find("resource/image_tpl"),
		slot0._tf:Find("resource/list_tpl"),
		slot0._tf:Find("resource/cast_tpl")
	}
	slot0.layoutContainer = slot0.castPanel:Find("Image")
end

slot0_0.OnReset = function(slot0, slot1, slot2, slot3)
	setActive(slot0.castPanel, true)
	setAnchoredPosition(slot0.layoutContainer, {
		x = 0,
		y = 0
	})
	slot3()
end

slot0_0.OnEnter = function(slot0_1, slot1_1, slot2, slot3)
	seriesAsync({
		function (slot0)
			slot0_1:SetLayout(slot1_1, slot0)
		end,
		function (slot0)
			onNextTick(slot0)
		end,
		function (slot0)
			slot0_1:StartAnimation(slot1_1, slot0)
		end
	}, slot3)
end

slot0_0.SetLayout = function(slot0, slot1, slot2)
	local slot12
	removeAllChildren(slot0.layoutContainer)

	slot0.layoutContainer:GetComponent(typeof(VerticalLayoutGroup)).spacing = slot1:GetSpacing()

	for slot9, slot10 in pairs(slot1:GetLayout()) do
		slot12 = cloneTplTo(slot0.tpls[slot10.type], slot0.layoutContainer)
		slot13 = "InitLayoutForType" .. slot10.type

		assert(slot0[slot13], "need function >>>" .. slot13)
		slot0[slot13](slot0, slot12, slot10)
	end

	slot2()
end

slot0_0.InitLayoutForType1 = function(slot0, slot1, slot2)
	setText(slot1, slot2.text)
end

slot0_0.InitLayoutForType2 = function(slot0, slot1, slot2)
	local slot4, slot5
	slot4 = slot1:Find("image"):GetComponent(typeof(Image))
	slot5 = slot1:GetComponent(typeof(LayoutElement))
	slot4.sprite = LoadSprite("bg/" .. slot2.path)

	if slot2.size == Vector2.zero then
		slot4:SetNativeSize()

		slot5.preferredHeight = slot4.gameObject.transform.sizeDelta.y
	else
		slot4.gameObject.transform.sizeDelta = slot2.size
		slot5.preferredHeight = slot2.size.y
	end
end

slot0_0.InitLayoutForType3 = function(slot0, slot1, slot2_1)
	local slot4, slot5, slot9, slot3_1, slot8_1
	slot3_1 = slot2_1.names
	slot4 = slot2_1.column
	slot5 = slot1:GetComponent(typeof(GridLayoutGroup))
	slot5.constraintCount = slot4
	slot5.cellSize = Vector2(1920 / slot4 - slot5.spacing.x * (slot4 - 1), 30)
	slot8_1 = slot4 % 2 ~= 0
	slot9 = UIItemList.New(slot1, slot1:Find("1"))

	slot9:make(function (slot0, slot1, slot2)
		local slot3, slot4, slot5
		if slot0 == UIItemList.EventUpdate then
			slot3 = slot2:GetComponent(typeof(Text))
			slot4 = COLOR_WHITE

			if slot8_1 then
				slot3.alignment = TextAnchor.MiddleCenter
			else
				slot5 = slot1 % 2 == 0
				slot3.alignment = slot5 and TextAnchor.MiddleRight or TextAnchor.MiddleLeft

				if slot5 then
					slot4 = slot2_1.evenColumnColor
				end
			end

			slot3.text = setColorStr(slot3_1[slot1 + 1], slot4)
		end
	end)
	slot9:align(#slot3_1)
end

slot0_0.InitLayoutForType4 = function(slot0, slot1, slot2)
end

slot0_0.StartAnimation = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetPlayTime()

	slot0_1:PlayAnimation(slot3_1, slot2_1)
	onButton(slot0_1, slot0_1._tf, function ()
		removeOnButton(slot0_1._tf)
		slot0_1:SpeedUp(slot3_1, slot2_1)
	end, SFX_PANEL)
end

slot0_0.PlayAnimation = function(slot0_1, slot1, slot2_1)
	slot0_1:TweenValue(slot0_1.layoutContainer, getAnchoredPosition(slot0_1.layoutContainer).y, slot0_1.castPanel.rect.height + slot0_1.layoutContainer.sizeDelta.y, slot1, 0, function (slot0)
		setAnchoredPosition(slot0_1.layoutContainer, {
			y = slot0
		})
	end, function ()
		removeOnButton(slot0_1._tf)
		slot2_1()
	end)
end

slot0_0.SpeedUp = function(slot0, slot1, slot2)
	slot0:CancelTween(slot0.layoutContainer)
	slot0:PlayAnimation(slot1 * 0.2, slot2)
end

slot0_0.RegisetEvent = function(slot0, slot1, slot2)
	slot0_0.super.RegisetEvent(slot0, slot1, slot2)
	triggerButton(slot0._go)
end

return slot0_0
