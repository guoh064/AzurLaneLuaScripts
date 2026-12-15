local slot0_0
slot0_0 = class("AsideStoryPlayer", import(".StoryPlayer"))

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.hrzList = UIItemList.New(slot0.asidePanel:Find("aside"), slot0.asidePanel:Find("aside/aside_txt_tpl"))
	slot0.vetList = UIItemList.New(slot0.asidePanel:Find("aside_2"), slot0.asidePanel:Find("aside_2/aside_txt_tpl_2"))
	slot0.leftBotomVetList = UIItemList.New(slot0.asidePanel:Find("aside_3"), slot0.asidePanel:Find("aside_3/aside_txt_tpl"))
	slot0.centerWithFrameVetList = UIItemList.New(slot0.asidePanel:Find("aside_4"), slot0.asidePanel:Find("aside_4/aside_txt_tpl"))
	slot0.centerWithFrameVetListMargin = UIItemList.New(slot0.asidePanel:Find("aside_4_1"), slot0.asidePanel:Find("aside_4_1/aside_txt_tpl"))
	slot0.dataTxt = slot0.asidePanel:Find("aside_sign_date")
	slot0.meshImagePaintingContainer = slot0.asidePanel:Find("actor_middle")
end

slot0_0.OnReset = function(slot0, slot1, slot2, slot3)
	setActive(slot0.asidePanel, true)
	setActive(slot0.curtain, true)
	setActive(slot0.hrzList.container, false)
	setActive(slot0.vetList.container, false)
	setActive(slot0.leftBotomVetList.container, false)
	setActive(slot0.centerWithFrameVetList.container, false)
	setActive(slot0.centerWithFrameVetListMargin.container, false)
	setActive(slot0.actorPanel, false)

	slot0.curtainCg.alpha = 1

	setText(slot0.dataTxt, "")
	slot3()
end

slot0_0.OnInit = function(slot0_1, slot1_1, slot2, slot3)
	if slot1_1:ShouldHideBGAlpha() then
		slot0_1.color = slot0_1.mainImg.color
		slot0_1.mainImg.color = Color.New(1, 1, 1, 0)
	end

	seriesAsync({
		function (slot0)
			slot0_1:LoadPainting(slot1_1, slot0)
		end,
		function (slot0)
			if slot1_1:GetShowMode() == AsideStep.SHOW_MODE_DEFAUT then
				slot0_1:PlayAside(slot1_1, slot0)
			else
				slot0_1:PlayBubbleAside(slot1_1, slot0)
			end
		end,
		function (slot0)
			slot0_1:PlayDateSign(slot1_1, slot0)
		end
	}, slot3)
end

slot0_0.LoadPainting = function(slot0_1, slot1, slot2_1)
	local slot3_1
	slot3_1 = slot1:GetPainting()

	if not slot3_1 or slot3_1 == "" then
		slot2_1()

		return
	end

	slot0_1.paitingName = slot3_1

	setPaintingPrefabAsync(slot0_1.meshImagePaintingContainer, slot3_1, "duihua", function (slot0)
		slot0_1.rtPaint = slot0

		if slot0_1.paitingName == nil then
			retPaintingPrefab(slot0_1.rtPaint, slot3_1)

			return
		end

		slot2_1()
	end)
end

slot0_0.GetAsideList = function(slot0, slot1, slot2)
	slot3 = nil

	if slot1 == AsideStep.ASIDE_TYPE_HRZ then
		slot3 = slot0.hrzList
	elseif slot1 == AsideStep.ASIDE_TYPE_VEC then
		slot3 = slot0.vetList
	elseif slot1 == AsideStep.ASIDE_TYPE_LEFTBOTTOMVEC then
		slot3 = slot0.leftBotomVetList
	elseif slot1 == AsideStep.ASIDE_TYPE_CENTERWITHFRAME then
		slot3 = (not slot2:ShouldUpdateMargin() or slot0.centerWithFrameVetListMargin) and slot0.centerWithFrameVetList
	end

	return slot3
end

slot0_0.PlayAside = function(slot0_1, slot1_1, slot2)
	local slot4, slot3_1, slot5_1, slot6_1
	slot3_1 = {}
	slot4 = slot0_1:GetAsideList(slot1_1:GetAsideType(), slot1_1)

	slot0_1:UpdateLayoutPaddingAndSpacing(slot1_1, slot4.container)

	slot5_1 = Mathf.Sign(slot4.container.localScale.x)

	setActive(slot4.container, true)

	slot6_1 = slot1_1:GetSequence()

	slot4:make(function (slot0, slot1, slot2)
		local slot3
		if slot0 == UIItemList.EventUpdate then
			local slot5_2, slot6_2
			slot3 = slot6_1[slot1 + 1]
			slot5_2 = slot3[2]

			setText(slot2, HXSet.hxLan(slot3[1]))

			slot6_2 = GetOrAddComponent(slot2, typeof(CanvasGroup))
			slot6_2.alpha = 0

			table.insert(slot3_1, function (slot0)
				slot0_1:TweenValueForcanvasGroup(slot6_2, 0, 1, slot1_1.sequenceSpd or 1, slot5_2, slot0)
			end)

			if slot5_1 ~= Mathf.Sign(slot2.localScale.x) then
				slot2.localScale = Vector3(slot5_1 * slot2.localScale.x, slot2.localScale.y, 1)
			end
		end
	end)
	slot4:align(#slot6_1)
	parallelAsync(slot3_1, slot2)
end

slot0_0.PlayBubbleAside = function(slot0, slot1_1, slot2)
	local slot4, slot6, slot7, slot10, slot3_1, slot5_1
	slot3_1 = slot0:GetAsideList(slot1_1:GetAsideType(), slot1_1)

	slot0:UpdateLayoutPaddingAndSpacing(slot1_1, slot3_1.container)

	slot4 = Mathf.Sign(slot3_1.container.localScale.x)
	slot5_1 = slot1_1:GetSequence()

	setActive(slot3_1.container, true)

	for slot9 = slot3_1.container.childCount, 1, -1 do
		slot10 = slot3_1.container:GetChild(slot9 - 1)

		if slot10 ~= slot3_1.item then
			local slot11_1
			slot11_1 = Object.Destroy

			slot11_1(slot10.gameObject)
		end
	end

	slot6 = {}
	slot7 = 0

	for slot11_1 = 1, #slot5_1 do
		table.insert(slot6, function (slot0_2)
			local slot1, slot2
			slot1 = cloneTplTo(slot3_1.item, slot3_1.container, slot11_1)

			setText(slot1, HXSet.hxLan(slot5_1[slot11_1][1]))

			slot2 = GetOrAddComponent(slot1, typeof(Typewriter))

			slot2.endFunc = function()
				slot0_2()
			end

			slot2:setSpeed(slot1_1:GetTypewriterSpeed())
			slot2:Play()
		end)
	end

	seriesAsync(slot6, slot2)
end

slot0_0.UpdateLayoutPaddingAndSpacing = function(slot0, slot1, slot2)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11
	slot3 = slot1:ShouldUpdateSpacing()
	slot4 = slot1:ShouldUpdatePadding()
	slot5 = slot1:ShouldUpdateMargin()

	if (slot3 or slot4) and not slot5 then
		slot6 = slot2:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))

		if slot3 then
			slot7 = slot1:GetSpacing()
			slot0.spacing = slot6.spacing
			slot6.spacing = slot7
		end

		if slot4 then
			slot7, slot8, slot9, slot10 = slot1:GetPadding()
			slot11 = UnityEngine.RectOffset.New()
			slot11.bottom = slot8
			slot11.left = slot9
			slot11.right = slot10
			slot11.top = slot7
			slot0.padding = slot6.padding
			slot6.padding = slot11
		end
	elseif slot5 then
		local slot12_1
		slot6 = 0
		slot7 = slot2:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))

		if slot3 then
			slot6 = slot1:GetSpacing()
		end

		slot7.spacing = slot6
		slot8, slot9, slot10, slot11 = slot1:GetMargin()
		slot12_1 = rtf(slot2)
		slot12_1.offsetMin = Vector2(slot10, slot9)
		slot12_1.offsetMax = Vector2(-slot11, -slot8)

		eachChild(slot2, function (slot0)
			GetOrAddComponent(slot0, typeof(LayoutElement)).preferredWidth = slot12_1.rect.width - 50
		end)
	end

	slot0:UpdateRectAlhpa(slot1, slot2)
end

slot0_0.UpdateRectAlhpa = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot2:GetComponent(typeof(Image))

	if not slot3 then
		return
	end

	slot3.color = Color.New(1, 1, 1, slot1:GetRectAlpha())
end

slot0_0.PlayDateSign = function(slot0, slot1, slot2)
	local slot3, slot6
	slot3 = slot1:GetDateSign()

	if not slot3 then
		slot2()

		return
	end

	slot6 = slot3[3]
	slot6 = slot6 or {}

	setText(slot0.dataTxt, HXSet.hxLan(slot3[1]))

	slot7 = GetOrAddComponent(slot0.dataTxt, typeof(CanvasGroup))
	slot7.alpha = 0

	slot0:TweenValueForcanvasGroup(slot7, 1, 0, slot1.sequenceSpd or 1, slot3[2], slot2)
	setAnchoredPosition(slot0.dataTxt, Vector3(slot6[1], slot6[2], 0))
end

slot0_0.OnWillClear = function(slot0, slot1, slot2, slot3)
	if slot0.color then
		slot0.mainImg.color = slot0.color
	end

	slot0.color = nil

	if slot0.padding or slot0.spacing then
		slot0:ResetPaddingAndSpacing(slot0:GetAsideList(slot1:GetAsideType(), slot1).container, slot0.padding, slot0.spacing)
	end

	slot0.padding = nil
	slot0.spacing = nil

	if slot0.paitingName and slot0.rtPaint then
		retPaintingPrefab(slot0.meshImagePaintingContainer, slot0.paitingName)
	end

	slot0.paitingName = nil
	slot0.rtPaint = nil
end

slot0_0.ResetPaddingAndSpacing = function(slot0, slot1, slot2, slot3)
	local slot4
	slot4 = slot1:GetComponent(typeof(UnityEngine.UI.HorizontalOrVerticalLayoutGroup))

	if slot2 then
		slot4.padding = slot2
	end

	if slot3 then
		slot4.spacing = slot3
	end
end

slot0_0.OnEnd = function(slot0)
end

return slot0_0
