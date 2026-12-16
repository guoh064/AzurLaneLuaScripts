local slot12, slot0_0, slot1_0, slot2_0, slot3_0, slot4_0, slot5_0, slot6_0, slot7_0, slot8_0, slot9_0, slot10_0, slot11_0, slot13_0, slot14_0
slot0_0 = class("DialogueStoryPlayer", import(".StoryPlayer"))
slot1_0 = 159
slot2_0 = 411
slot3_0 = 250

slot0_0.Ctor = function(slot0, slot1)
	slot0_0.super.Ctor(slot0, slot1)

	slot0.actorPanel = slot0._tf:Find("actor")
	slot0.actorLeft = slot0.actorPanel:Find("actor_left")
	slot0.initActorLeftPos = slot0.actorLeft.localPosition
	slot0.actorMiddle = slot0.actorPanel:Find("actor_middle")
	slot0.initActorMiddlePos = slot0.actorMiddle.localPosition
	slot0.actorRgiht = slot0.actorPanel:Find("actor_right")
	slot0.initActorRgihtPos = slot0.actorRgiht.localPosition
	slot0.sortingOrder = slot0._go:GetComponent(typeof(Canvas)).sortingOrder
	slot0.subActorMiddle = UIItemList.New(slot0.actorPanel:Find("actor_middle/sub"), slot0.actorPanel:Find("actor_middle/sub/tpl"))
	slot0.subActorRgiht = UIItemList.New(slot0.actorPanel:Find("actor_right/sub"), slot0.actorPanel:Find("actor_right/sub/tpl"))
	slot0.subActorLeft = UIItemList.New(slot0.actorPanel:Find("actor_left/sub"), slot0.actorPanel:Find("actor_left/sub/tpl"))
	slot0.glitchArtMaterial = slot0._tf:Find("resource/material1"):GetComponent(typeof(Image)).material
	slot0.maskMaterial = slot0._tf:Find("resource/material2"):GetComponent(typeof(Image)).material
	slot0.maskMaterialForWithLayer = slot0._tf:Find("resource/material5"):GetComponent(typeof(Image)).material
	slot0.glitchArtMaterialForPainting = slot0._tf:Find("resource/material3"):GetComponent(typeof(Image)).material
	slot0.glitchArtMaterialForPaintingBg = slot0._tf:Find("resource/material4"):GetComponent(typeof(Image)).material
	slot0.headObjectMat = slot0._tf:Find("resource/material6"):GetComponent(typeof(Image)).material
	slot0.headMaskMat = slot0._tf:Find("resource/material7"):GetComponent(typeof(Image)).material
	slot0.typewriterSpeed = 0
	slot0.contentBgAlpha = 1
	slot0.live2dChars = {}
	slot0.spinePainings = {}
	slot0.paintingMovedFrom = {}
end

slot0_0.OnStart = function(slot0, slot1)
	slot0.paintingMovedFrom = {}
	slot0.nextTr = slot0.dialogueWin:Find("next_container")
	slot0.conentTr = slot0.dialogueWin:Find("content")
	slot0.conentTxt = slot0.dialogueWin:Find("content"):GetComponent(typeof(Text))
	slot0.typewriter = slot0.dialogueWin:Find("content"):GetComponent(typeof(Typewriter))
	slot0.nameTr = slot0.dialogueWin:Find("content/name")
	slot0.tag4Dialog2 = slot0.dialogueWin:Find("content/tag")
	slot0.nameTxt = slot0.nameTr:Find("Text"):GetComponent(typeof(Text))
	slot0.portraitTr = slot0.dialogueWin:Find("portrait")
	slot0.conentLineTr = slot0.dialogueWin:Find("line")
	slot2 = slot0.portraitTr
	slot0.portraitImg = slot2:GetComponent(typeof(Image))
	slot0.nextSignList = {
		slot0.dialogueWin:Find("next_container/0"),
		slot0.dialogueWin:Find("next_container/1")
	}
	slot0.tags = {
		slot0.nameTr:Find("tags/1"),
		slot0.nameTr:Find("tags/2")
	}
	slot0.contentBgs = {
		slot0.nameTr:Find("bg"),
		slot0.dialogueWin:Find("bg")
	}
	slot0.defualtFontSize = slot0.conentTxt.fontSize
end

slot0_0.OnReset = function(slot0, slot1, slot2, slot3)
	local slot4, slot5
	slot0:ResetActorTF(slot1, slot2)
	setActive(slot0.nameTr, false)
	setActive(slot0.nameTr, false)
	setActive(slot0.dialoguePanel, true)
	setActive(slot0.actorPanel, true)
	setActive(slot0.nextTr, false)

	slot0.conentTxt.text = ""
	slot5 = slot1
	slot4 = slot1.ExistPortrait(slot5)
	slot5 = slot2 and slot2:IsDialogueMode() and slot2:ExistPortrait() and slot4

	setActive(slot0.portraitTr, slot5)

	if not slot5 and slot2 and slot2:IsDialogueMode() and slot2:ShouldGlitchArtForPortrait() then
		slot0:ClearGlitchArtForPortrait()
	end

	slot0:UpdateContentPosition(slot1)
	slot0:SetContentBgAlpha(slot1:GetContentBGAlpha())
	slot3()
end

slot0_0.UpdateContentPosition = function(slot0, slot1)
	local slot3, slot4, slot5
	slot3 = slot1:IsMiniPortrait()

	if slot1:ExistPortrait() and slot3 then
		slot4 = slot3_0

		if not slot4 then
			slot4 = slot2_0

			if not slot4 then
				slot4 = slot1_0
			end
		end
	end

	slot0.conentTr.offsetMin = Vector2(slot4, slot0.conentTr.offsetMin.y)
	slot5 = slot3 and slot3_0
	slot0.conentLineTr.offsetMin = Vector2(slot5 or slot1_0, slot0.conentLineTr.offsetMin.y)
end

slot4_0 = function(slot0, slot1)
	local slot2
	if not slot1 then
		return false
	end

	slot2 = nil
	slot2 = (not slot0:IsLive2dPainting() or slot1:Find("live2d")) and (not slot0:IsSpinePainting() or slot1:Find("spine")) and slot1:Find("fitter")

	if slot2.childCount <= 0 then
		return false
	end

	return slot2:GetChild(0).name == slot0:GetPainting()
end

slot0_0.GetRecycleActorList = function(slot0, slot1, slot2)
	local slot3, slot4, slot5
	slot3 = slot1:GetSide()
	slot4 = slot0:GetSideTF(slot3)
	slot5 = {}

	if slot1:HideOtherPainting() then
		slot5 = {
			slot0.actorLeft,
			slot0.actorMiddle,
			slot0.actorRgiht
		}
	else
		if not slot2 or not slot2:IsDialogueMode() or not slot1:IsDialogueMode() or not slot1:IsSameSide(slot2) or not slot1:IsSamePainting(slot2) then
			if not slot4_0(slot1, slot4) then
				table.insert(slot5, slot4)
			end
		end

		if slot3 == DialogueStep.SIDE_MIDDLE then
			table.insert(slot5, slot0.actorLeft)
			table.insert(slot5, slot0.actorRgiht)
		end
	end

	return slot5
end

slot0_0.ResetActorTF = function(slot0, slot1, slot2)
	local slot5, slot4_1
	slot4_1 = slot0:GetSideTF(slot1:GetSide())

	if slot4_1 then
		slot0:CancelTween(slot4_1.gameObject)

		slot4_1.localScale = Vector3(1, 1, 1)
		slot4_1.eulerAngles = Vector3(0, 0, 0)

		if slot4_1 == slot0.actorRgiht then
			slot4_1.localPosition = slot0.initActorRgihtPos
		elseif slot4_1 == slot0.actorMiddle then
			slot4_1.localPosition = slot0.initActorMiddlePos
		elseif slot4_1 == slot0.actorLeft then
			slot4_1.localPosition = slot0.initActorLeftPos
		end
	end

	slot5 = slot0:GetRecycleActorList(slot1, slot2)

	if slot4_1 and _.all(slot5, function (slot0)
		return slot0 ~= slot4_1
	end) then
		slot0.paintingStay = true

		slot0:ResetMeshPainting(slot4_1)

		if slot1:IsSpinePainting() then
			slot0:HideSpineEffect(slot4_1, slot1)
		end
	end

	slot0:RecyclePaintingList(slot5)
	slot0:RecyclesSubPantings(slot0.subActorMiddle)
	slot0:RecyclesSubPantings(slot0.subActorRgiht)
	slot0:RecyclesSubPantings(slot0.subActorLeft)

	for slot9, slot10 in ipairs({
		slot0.actorLeft,
		slot0.actorMiddle,
		slot0.actorRgiht
	}) do
		slot10:GetComponent(typeof(CanvasGroup)).alpha = 1
	end
end

slot0_0.HideSpineEffect = function(slot0_1, slot1)
	local slot2, slot4
	slot0_1.spineEffectOrderCaches = {}

	slot2 = function(slot0)
		local slot7
		for slot5, slot6 in ipairs(slot0:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()) do
			slot7 = slot6.sortingOrder
			slot6.sortingOrder = -1
			slot0_1.spineEffectOrderCaches[slot6] = slot7
		end
	end

	slot4 = slot1:Find("spinebg")

	slot2(slot1:Find("spine"))
	slot2(slot4)
end

slot0_0.RevertSpineEffect = function(slot0, slot1, slot2_1)
	local slot3, slot5
	if not slot2_1 then
		return
	end

	slot3 = function(slot0)
		for slot5, slot6 in ipairs(slot0:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()) do
			slot6.sortingOrder = slot2_1[slot6] or 950
		end
	end

	slot5 = slot1:Find("spinebg")

	slot3(slot1:Find("spine"))
	slot3(slot5)
end

slot0_0.OnInit = function(slot0_1, slot1_1, slot2_1, slot3)
	parallelAsync({
		function (slot0)
			slot0_1:UpdateContent(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:UpdatePortrait(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:UpdateSubPaintings(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:UpdatePainting(slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:GrayingInPainting(slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:StartMovePrevPaintingToSide(slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:GrayingOutPrevPainting(slot2_1, slot1_1, slot0)
		end
	}, slot3)
end

slot0_0.UpdatePortrait = function(slot0_1, slot1_1, slot2_1)
	if not slot1_1:ExistPortrait() then
		slot2_1()

		return
	end

	LoadSpriteAsync("StoryIcon/" .. slot1_1:GetPortrait(), "", function (slot0)
		setImageSprite(slot0_1.portraitTr, slot0, true)
		setActive(slot0_1.portraitTr, true)
		slot0_1:AdjustPortraitPosition(slot1_1)

		if slot1_1:ShouldGlitchArtForPortrait() then
			slot0_1:SetGlitchArtForPortrait()
		else
			slot0_1:ClearGlitchArtForPortrait()
		end

		slot2_1()
	end)
end

slot0_0.AdjustPortraitPosition = function(slot0, slot1)
	local slot3
	if slot1:IsMiniPortrait() then
		setAnchoredPosition3D(slot0.portraitTr, {
			x = 211,
			y = 133
		})
	else
		slot3 = slot0.portraitTr.sizeDelta.x < slot2_0 and slot2_0

		setAnchoredPosition3D(slot0.portraitTr, {
			y = 0,
			x = slot3 or 539
		})
	end
end

slot0_0.SetGlitchArtForPortrait = function(slot0)
	if slot0.portraitImg.material ~= slot0.glitchArtMaterialForPainting then
		slot0.portraitImg.material = slot0.glitchArtMaterialForPainting
	end
end

slot0_0.ClearGlitchArtForPortrait = function(slot0)
	if not slot0.portraitImg then
		return
	end

	if slot0.portraitImg.material ~= slot0.portraitImg.defaultGraphicMaterial then
		slot0.portraitImg.material = slot0.portraitImg.defaultGraphicMaterial
	end
end

slot0_0.UpdateSubPaintings = function(slot0, slot1, slot2)
	slot3, slot4, slot5, slot6 = slot0:GetSideTF(slot1:GetSide())

	if not slot1:ExistPainting() then
		slot2()

		return
	end

	slot0:InitSubPainting(slot6, slot1:GetSubPaintings(), slot1)

	if slot1:NeedDispppearSubPainting() then
		slot0:DisappearSubPainting(slot6, slot1, slot2)
	else
		slot2()
	end
end

slot0_0.OnStartUIAnimations = function(slot0, slot1, slot2)
	if not slot1:ShouldShakeDailogue() then
		slot2()

		return
	end

	slot3 = slot1:GetShakeDailogueData()

	slot0:TweenMovex(slot0.dialogueWin, slot3.x, slot0.dialogueWin.localPosition.x, slot3.speed, slot3.delay, slot3.number, slot2)
end

slot0_0.OnEnter = function(slot0_1, slot1_1, slot2, slot3)
	parallelAsync({
		function (slot0)
			slot0_1:UpdateCanMarkNode(slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:UpdateIcon(slot1_1, slot0)
		end
	}, slot3)
end

slot5_0 = function(slot0, slot1)
	LoadAnyAsync("Story/" .. slot0, "", nil, slot1)
end

slot6_0 = function(slot0, slot1)
	if not slot1 then
		return false
	end

	return slot0:GetCanMarkNodeData().name == slot1.name
end

slot0_0.UpdateCanMarkNode = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1, slot5_1
	slot3 = slot1:ExistCanMarkNode()

	if not slot3 or not slot6_0(slot1, slot0_1.canMarkNode) then
		slot0_1:ClearCanMarkNode(slot0_1.canMarkNode)
	end

	if not slot3 then
		slot2_1()

		return
	end

	slot4_1 = slot1:GetCanMarkNodeData()

	slot5_1 = function(slot0)
		eachChild(slot0, function (slot0)
			local slot1
			slot1 = table.contains(slot4_1.marks, slot0.gameObject.name)

			if slot1 ~= isActive(slot0) then
				setActive(slot0, slot1)
			end
		end)
	end

	if not slot0_1.canMarkNode then
		slot5_0(slot4_1.name, function (slot0)
			if slot0_1.stop or not slot0 then
				slot2_1()

				return
			end

			setParent(slot0, slot0_1.backPanel)

			slot0_1.canMarkNode = {
				name = slot4_1.name,
				go = slot0
			}

			slot5_1(slot0)
			slot2_1()
		end)
	else
		slot5_1(slot0_1.canMarkNode.go)
		slot2_1()
	end
end

slot0_0.ClearCanMarkNode = function(slot0)
	if slot0.canMarkNode then
		Destroy(slot0.canMarkNode.go)

		slot0.canMarkNode = nil
	end
end

slot0_0.GrayingOutPrevPainting = function(slot0, slot1, slot2, slot3)
	local slot4
	if not slot1 or not slot1:IsDialogueMode() then
		slot3()

		return
	end

	slot4 = slot0:GetSideTF(slot2:GetPrevSide(slot1))

	if slot4 and slot2 and slot2:IsDialogueMode() and slot2:ShouldGrayingOutPainting(slot1) then
		slot5 = slot1:GetPaintingData()

		slot0:fadeTransform(slot4, slot1:GetPaintingAlpha() or 1, slot5.alpha, slot5.time, false, slot3)
	else
		slot3()
	end
end

slot0_0.GrayingInPainting = function(slot0, slot1, slot2, slot3)
	local slot4
	if not slot1:ExistPainting() then
		slot3()

		return
	end

	if slot2 and slot2:IsDialogueMode() and slot1:ShouldGrayingPainting(slot2) then
		slot4 = slot0:GetSideTF(slot1:GetSide())
		slot5 = slot1:GetPaintingData()

		if not IsNil(slot4) and not slot1:GetPaintingAlpha() then
			slot0:fadeTransform(slot4, slot5.alpha, 1, slot5.time, false)
		end
	end

	slot3()
end

slot0_0.UpdateTypeWriter = function(slot0_1, slot1, slot2_1)
	local slot3, slot4_1
	slot3 = slot1:GetTypewriter()

	if not slot3 then
		slot2_1()

		return
	end

	slot0_1.typewriter.endFunc = function()
		slot0_1.typewriterSpeed = 0
		slot0_1.typewriter.endFunc = nil

		removeOnButton(slot0_1._tf)
		slot2_1()
	end

	slot0_1.typewriterSpeed = math.max((slot3.speed or 0.1) * slot0_1.timeScale, 0.001)
	slot4_1 = slot3.speedUp
	slot4_1 = slot4_1 or slot0_1.typewriterSpeed

	slot0_1.typewriter:setSpeed(slot0_1.typewriterSpeed)
	slot0_1.typewriter:Play()
	onButton(slot0_1, slot0_1._tf, function ()
		if slot0_1.puase or slot0_1.stop then
			return
		end

		slot0_1.typewriterSpeed = math.min(slot0_1.typewriterSpeed, slot4_1)

		slot0_1.typewriter:setSpeed(slot0_1.typewriterSpeed)
	end, SFX_PANEL)
end

slot0_0.UpdatePainting = function(slot0_1, slot1_1, slot2, slot3)
	local slot6, slot7, slot8, slot4_1, slot5_1, slot10_1, slot9_1
	if not slot1_1:ExistPainting() then
		slot3()

		return
	end

	slot4_1 = not slot0_1.paintingStay

	if slot0_1.paintingStay and slot0_1.spineEffectOrderCaches and slot1_1:IsSpinePainting() then
		slot0_1:RevertSpineEffect(slot0_1:GetSideTF(slot1_1:GetSide()), slot0_1.spineEffectOrderCaches)
	end

	slot0_1.spineEffectOrderCaches = nil
	slot0_1.paintingStay = nil
	slot5_1, slot6, slot7, slot8 = slot0_1:GetSideTF(slot1_1:GetSide())

	if slot2 and slot2:IsDialogueMode() then
		slot10_1 = slot1_1
		slot9_1 = slot1_1.ShouldGrayingOutPainting(slot10_1, slot2)

		if not slot9_1 then
			slot10_1 = slot1_1
			slot9_1 = slot1_1.ShouldGrayingPainting(slot10_1, slot2)

			if not slot9_1 then
				slot10_1 = slot1_1
				slot9_1 = not slot1_1.ShouldFadeInPainting(slot10_1) or not slot4_1
			end
		end
	end

	if slot2 then
		slot10_1 = slot2:IsDialogueMode()
		slot10_1 = slot10_1 and slot1_1:ShouldGrayingPainting(slot2)
	end

	seriesAsync({
		function (slot0)
			if not slot9_1 then
				slot5_1:GetComponent(typeof(CanvasGroup)).alpha = 0
			end

			slot0_1:LoadPainting(slot1_1, slot4_1, slot0)

			if slot10_1 then
				slot0_1:SetFadeColor(slot5_1, slot1_1:GetPaintingData().alpha)
			end
		end,
		function (slot0)
			if slot9_1 then
				slot0()

				return
			end

			slot0_1:FadeInPainting(slot5_1, slot1_1, slot0)
		end,
		function (slot0)
			slot0_1:AnimationPainting(slot1_1, slot0)
		end
	}, slot3)
end

slot0_0.FadeInPainting = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot5, slot6_1
	slot4 = slot1_1:GetComponent(typeof(CanvasGroup))
	slot5 = slot2:GetFadeInPaintingTime()
	slot6_1 = slot2:ShouldAddHeadMaskWhenFade()

	if slot6_1 then
		slot0_1:AddHeadMask(slot1_1)
	end

	slot0_1:TweenValueForcanvasGroup(slot4, 0, 1, slot5, 0, function ()
		if slot6_1 then
			slot0_1:ClearHeadMask(slot1_1)
		end

		slot3_1()
	end)
end

slot0_0.AddHeadMask = function(slot0, slot1)
	local slot2, slot6, slot7
	slot2 = slot1:Find("fitter")

	if not slot2 or slot2.childCount <= 0 then
		return
	end

	slot3 = slot2:GetChild(0)
	slot4 = slot3:Find("face")
	slot5 = cloneTplTo(slot4, slot4.parent, "head_mask")
	slot6 = slot3:Find("layers")
	slot7 = slot1:GetComponentsInChildren(typeof(Image)):ToTable()

	if slot6 then
		for slot11, slot12 in ipairs(slot7) do
			if slot12.gameObject.name == "head_mask" then
				slot12.material = slot0.headMaskMat
			elseif slot12.gameObject.name == "face" then
				-- Nothing
			elseif slot12.gameObject.transform.parent == slot6 then
				slot12.material = slot0.headObjectMat
			end
		end
	else
		for slot11, slot12 in ipairs(slot7) do
			if slot12.gameObject.name == "head_mask" then
				slot12.material = slot0.headMaskMat
			elseif slot12.gameObject.name ~= "face" then
				slot12.material = slot0.headObjectMat
			end
		end
	end
end

slot0_0.ClearHeadMask = function(slot0, slot1)
	local slot2
	slot2 = slot1:Find("fitter")

	if not slot2 or slot2.childCount <= 0 then
		return
	end

	Destroy(slot2:GetChild(0):Find("head_mask").gameObject)

	for slot9, slot10 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
		slot10.material = slot10.defaultGraphicMaterial
	end
end

slot0_0.AnimationPainting = function(slot0, slot1, slot2)
	if slot1:IsLive2dPainting() or slot1:IsSpinePainting() then
		slot2()

		return
	end

	slot3, slot4, slot5, slot6 = slot0:GetSideTF(slot1:GetSide())

	slot0:StartPaintingActions(slot3, slot1, slot2)
end

slot0_0.LoadPainting = function(slot0, slot1, slot2, slot3)
	slot4, slot5, slot6, slot7 = slot0:GetSideTF(slot1:GetSide())
	slot8, slot9 = slot1:GetPaintingAndName()

	if slot1:IsLive2dPainting() and checkABExist("live2d/" .. slot9) and not Live2dConst.GetLive2DArm32MatchAble() then
		slot0:UpdateLive2dPainting(slot1, slot4, slot2, slot3)
	elseif slot1:IsSpinePainting() and checkABExist("spinepainting/" .. slot9) then
		slot0:UpdateSpinePainting(slot1, slot4, slot2, slot3)
	else
		slot0:UpdateMeshPainting(slot1, slot4, slot7, slot2, slot3)
	end
end

slot0_0.UpdateLive2dPainting = function(slot0_1, slot1_1, slot2_1, slot3, slot4_1)
	local slot5, slot6
	slot5 = function(slot0_2)
		local slot1, slot3, slot4_2
		slot1 = slot1_1:GetVirtualShip()
		slot3 = Live2DPainting.GenerateData({
			ship = slot1,
			offset = slot1:GetSkinConfig().live2d_offset,
			position = slot1_1:GetLive2dPos() or Vector3(0, 0, 0),
			parent = slot2_1:Find("live2d")
		})
		slot4_2 = GetOrAddComponent(slot0_1._go, typeof(CanvasGroup))
		slot4_2.blocksRaycasts = false
		slot0_1.live2dChars[slot2_1] = Live2DPainting.New(slot3, function (slot0)
			local slot1, slot2, slot3
			slot0._go.name = slot1_1:GetPainting()
			slot1 = slot0._go:GetComponent(typeof(CubismRenderController))
			slot2 = slot0_1.sortingOrder + 1
			slot1.SortingOrder = slot2
			slot1.SortingMode = CubismSortingMode.BackToFrontOrder
			slot3 = GetOrAddComponent(slot0_1.front, typeof(Canvas))

			GetOrAddComponent(slot0_1.front, typeof(GraphicRaycaster))

			slot3.overrideSorting = true
			slot3.sortingOrder = slot2 + slot0._tf:Find("Drawables").childCount
			slot4_2.blocksRaycasts = true

			if slot0_2 then
				slot0_2(slot0)
			end
		end)
	end

	slot6 = function(slot0)
		local slot1, slot2, slot3
		if slot0 then
			slot1 = slot1_1:GetL2dIdleIndex()

			if slot1 and slot1 ~= "" and slot1 >= 0 then
				slot0:changeIdleIndex(slot1, true)
			end

			slot2 = slot1_1:GetLive2dAction()

			if slot2 and slot2 ~= "" then
				slot0:TriggerAction(slot2)
			end

			slot3 = slot1_1:GetL2dParams()

			if slot3 then
				slot0:changeDragParameter(slot3.name, slot3.value)
			end
		end

		slot4_1()
	end

	if not slot3 and slot0_1.live2dChars[slot2_1] then
		slot6(slot0_1.live2dChars[slot2_1])
	else
		slot5(slot6)
	end
end

slot7_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot9, slot12, slot15, slot16, slot17
	slot3 = slot0:GetComponentsInChildren(typeof(Canvas)):ToTable()
	slot4 = nil

	for slot8, slot9 in ipairs(slot3) do
		slot4 = slot9.sortingOrder
	end

	slot5 = math.huge
	slot6 = slot1:GetComponentsInChildren(typeof(Canvas)):ToTable()

	if #slot6 == 0 then
		slot5 = 0
	else
		for slot10, slot11 in ipairs(slot6) do
			slot12 = slot11.sortingOrder - slot4

			if slot5 > slot12 then
				slot5 = slot12
			end
		end
	end

	slot7 = slot1:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()
	slot8 = {}

	for slot12, slot13 in ipairs(slot7) do
		slot14 = slot13.sortingOrder
		slot8[slot12] = slot14
		slot15 = slot14 - slot4

		if slot5 > slot15 then
			slot5 = slot15
		end
	end

	slot9 = slot2 - slot5 + 1

	for slot13, slot14 in ipairs(slot3) do
		slot14.sortingOrder = slot9 + slot13 - 1
	end

	slot10 = slot9 + 1

	for slot14, slot15 in ipairs(slot6) do
		slot16 = slot9 + slot15.sortingOrder - slot4
		slot15.sortingOrder = slot16

		if slot9 < slot16 then
			slot10 = slot16
		end
	end

	for slot14, slot15 in ipairs(slot7) do
		slot17 = slot9 + slot8[slot14] - slot4
		slot15.sortingOrder = slot17

		if slot9 < slot17 then
			slot10 = slot17
		end
	end

	return slot10 + 10
end

slot8_0 = function(slot0, slot1, slot2)
	local slot3, slot4, slot6, slot7, slot8, slot11, slot12, slot14, slot15
	slot3 = slot0:GetComponentsInChildren(typeof(Canvas)):ToTable()
	slot4 = slot0:GetComponentsInChildren(typeof("UnityEngine.ParticleSystemRenderer")):ToTable()
	slot5 = math.huge

	if #slot3 == 0 then
		slot5 = 0
	else
		for slot9, slot10 in ipairs(slot3) do
			slot11 = slot10.sortingOrder

			if slot11 < slot5 then
				slot5 = slot11
			end
		end
	end

	slot6 = {}

	for slot10, slot11 in ipairs(slot4) do
		slot12 = slot11.sortingOrder
		slot6[slot10] = slot12

		if slot12 < slot5 then
			slot5 = slot12
		end
	end

	slot7 = slot2 + 1
	slot8 = slot7 - slot5

	for slot12, slot13 in ipairs(slot3) do
		slot14 = slot8 + slot13.sortingOrder
		slot13.sortingOrder = slot14

		if slot7 < slot14 then
			slot7 = slot14
		end
	end

	for slot12, slot13 in ipairs(slot4) do
		slot15 = slot8 + slot6[slot12]
		slot13.sortingOrder = slot15

		if slot7 < slot15 then
			slot7 = slot15
		end
	end

	return slot7 + 10
end

slot0_0.UpdateSpinePainting = function(slot0_1, slot1_1, slot2_1, slot3, slot4)
	local slot5
	slot5 = function(slot0_2)
		local slot3, slot4, slot6, slot7, slot1_2, slot2_2
		slot1_2 = slot2_1
		slot1_2 = slot1_2:Find("spine")
		slot2_2 = slot2_1
		slot2_2 = slot2_2:Find("spinebg")
		slot3 = slot1_1
		slot6 = slot1_1
		slot4 = SpinePainting.GenerateData({
			ship = slot3:GetVirtualShip(),
			position = slot6:GetSpinePosition(),
			parent = slot1_2,
			effectParent = slot2_2
		})
		slot7 = slot1_1

		setActive(slot2_2, not slot7:IsHideSpineBg())

		slot0_1.spinePainings[slot2_1] = SpinePainting.New(slot4, function (slot0)
			local slot1, slot2, slot3
			slot0._go.name = slot1_1:GetPainting()
			slot1 = slot0_1.sortingOrder
			slot2 = slot1_1:GetSpineOrderIndex()
			slot3 = GetOrAddComponent(slot0_1.front, typeof(Canvas))

			GetOrAddComponent(slot0_1.front, typeof(GraphicRaycaster))

			slot3.overrideSorting = true
			slot3.sortingOrder = ((slot2 or slot7_0(slot1_2, slot2_2, slot0_1.sortingOrder)) and slot8_0(slot1_2, slot2, slot0_1.sortingOrder)) + 1

			slot0_1:UpdateSpineExpression(slot0, slot1_1)

			if slot0_2 then
				slot0_2()
			end
		end)
	end

	if not slot3 and slot0_1.spinePainings[slot2_1] then
		slot0_1:UpdateSpineExpression(slot0_1.spinePainings[slot2_1], slot1_1)
		slot4()
	else
		slot5(slot4)
	end
end

slot0_0.UpdateSpineExpression = function(slot0, slot1, slot2)
	local slot3
	slot3 = slot2:GetSpineExPression()

	if slot3 then
		slot1:SetAction(slot3, 1)
	else
		slot1:SetEmptyAction(1)
	end
end

slot0_0.UpdateMeshPainting = function(slot0_1, slot1_1, slot2_1, slot3, slot4, slot5)
	local slot7, slot8, slot9, slot10, slot11, slot13, slot14, slot15, slot6_1
	slot6_1 = slot1_1:GetPainting()
	slot7 = false

	slot8 = function()
		local slot0
		if slot1_1:IsShowNPainting() and checkABExist("painting/" .. slot6_1 .. "_n") then
			slot6_1 = slot6_1 .. "_n"
		end

		if slot1_1:IsShowWJZPainting() and checkABExist("painting/" .. slot6_1 .. "_wjz") then
			slot6_1 = slot6_1 .. "_wjz"
		end

		slot0 = slot0_1:GetLoader()

		slot0:GetPaintingPrefab({
			slot2_1,
			slot6_1,
			"duihua"
		}, false, nil)
	end

	if slot6_1 then
		slot9 = findTF(slot2_1, "fitter").childCount

		if slot4 or slot9 <= 0 then
			slot0_1:ClearMovedPainting(slot2_1)
			slot8()
		end

		slot10 = slot1_1:GetPaintingDir()
		slot11 = math.abs(slot10)

		if slot1_1:ShouldFlipPaintingY() then
			slot11 = -slot11
		end

		slot2_1.localEulerAngles = Vector3(0, 0, slot1_1:GetPaintingZRotation())
		slot2_1.localScale = Vector3(slot10, slot11, 1)
		slot13 = findTF(slot2_1, "fitter"):GetChild(0)
		slot13.name = slot6_1

		slot0_1:UpdateActorPostion(slot2_1, slot1_1)
		slot0_1:UpdateExpression(slot13, slot1_1)
		slot0_1:AddGlitchArtEffectForPating(slot2_1, slot13, slot1_1)
		slot2_1:SetAsLastSibling()

		if slot1_1:ShouldGrayPainting() then
			setGray(slot13, true, true)
		end

		slot14 = findTF(slot13, "shadow")

		if slot14 then
			setActive(slot14, slot1_1:ShouldFaceBlack())
		end

		slot15 = slot1_1:GetPaintingAlpha()

		if slot15 then
			slot0_1:setPaintingAlpha(slot2_1, slot15)
		end
	end

	slot5()
end

slot9_0 = function(slot0)
	local slot1
	slot1 = slot0.name

	if slot0.showNPainting and checkABExist("painting/" .. slot1 .. "_n") then
		slot1 = slot1 .. "_n"
	end

	return slot1
end

slot0_0.InitSubPainting = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4_1
	slot4_1 = function(slot0, slot1)
		local slot2, slot3, slot4, slot5
		slot2 = slot9_0(slot0)
		slot3 = slot0_1:GetLoader()

		slot3:GetPaintingPrefab({
			slot1,
			slot2,
			"duihua"
		}, false, nil)

		slot3 = findTF(slot1, "fitter"):GetChild(0)
		slot4 = findTF(slot3, "face")
		slot5 = slot0.expression

		if not slot0.expression and slot0.name and ShipExpressionHelper.DefaultFaceless(slot0.name) then
			slot5 = ShipExpressionHelper.GetDefaultFace(slot0.name)
		end

		if slot5 then
			setActive(slot4, true)
			setImageSprite(slot4, LoadSprite("paintingface/" .. slot0.name, slot0.expression))
		end

		if slot0.pos then
			setAnchoredPosition(slot1, slot0.pos)
		end

		if slot0.dir then
			slot1.transform.localScale = Vector3(slot0.dir, 1, 1)
		end

		if slot0.paintingNoise then
			slot0_1:AddGlitchArtEffectForPating(slot1, slot3, slot3_1)
		end
	end

	slot1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			slot4_1(slot2_1[slot1 + 1], slot2)
		end
	end)
	slot1:align(#slot2_1)
end

slot0_0.DisappearSubPainting = function(slot0_1, slot1_1, slot2_1, slot3_1)
	local slot5, slot7, slot10, slot6_1, slot8_1, slot9_1
	slot5, slot6_1 = slot2_1:GetDisappearTime()
	slot7 = slot2_1:GetDisappearSeq()
	slot8_1 = {}
	slot9_1 = {}

	for slot13, slot14 in ipairs(slot2_1:GetSubPaintings()) do
		table.insert(slot9_1, slot14)
	end

	for slot13, slot14 in ipairs(slot7) do
		local slot15_1
		slot15_1 = slot14

		table.insert(slot8_1, function (slot0)
			for slot4, slot5 in ipairs(slot9_1) do
				if slot5.actor == slot15_1 then
					table.remove(slot9_1, slot4)

					break
				end
			end

			slot0_1:InitSubPainting(slot1_1, slot9_1, slot2_1)
			slot0_1:DelayCall(slot6_1, slot0)
		end)
	end

	slot10 = slot1_1.container

	slot10:SetAsFirstSibling()
	slot0_1:DelayCall(slot5, function ()
		seriesAsync(slot8_1, function ()
			slot1_1.container:SetAsLastSibling()
			slot3_1()
		end)
	end)
end

slot0_0.UpdateActorPostion = function(slot0, slot1, slot2)
	local slot3, slot4
	slot3 = slot2:GetPaitingOffst()

	if slot3 then
		slot4 = slot1.localPosition
		slot1.localPosition = Vector3(slot4.x + (slot3.x or 0), slot4.y + (slot3.y or 0), 0)
	end
end

slot0_0.UpdateExpression = function(slot0, slot1, slot2)
	local slot3, slot4, slot6
	slot3 = slot2:GetExPression()
	slot4 = findTF(slot1, "face")

	if slot3 then
		slot6 = LoadSprite("paintingface/" .. slot2:GetPainting(), slot3)

		setActive(slot4, true)
		setImageSprite(slot4, slot6)
	else
		setActive(slot4, false)
	end
end

slot0_0.StartPaintingActions = function(slot0_1, slot1_1, slot2_1, slot3_1)
	parallelAsync({
		function (slot0)
			slot0_1:StartPatiningMoveAction(slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:StartPatiningShakeAction(slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:StartPatiningZoomAction(slot1_1, slot2_1, slot0)
		end,
		function (slot0)
			slot0_1:StartPatiningRotateAction(slot1_1, slot2_1, slot0)
		end
	}, function ()
		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.StartPatiningShakeAction = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot6, slot5_1
	slot4 = slot2:GetPaintingAction(DialogueStep.PAINTING_ACTION_SHAKE)

	if not slot4 then
		slot3_1()

		return
	end

	slot5_1 = function(slot0, slot1)
		local slot7
		slot7 = tf(slot1_1).localPosition

		slot0_1:TweenMove(slot1_1, Vector3(slot7.x + (slot0.x or 0), slot7.y + (slot0.y or 10), 0), slot0.dur or 1, slot0.number or 1, slot0.delay or 0, slot1)
	end

	slot6 = {}

	for slot10, slot11_1 in pairs(slot4) do
		table.insert(slot6, function (slot0)
			slot5_1(slot11_1, slot0)
		end)
	end

	parallelAsync(slot6, function ()
		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.StartPatiningZoomAction = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot6, slot5_1
	slot4 = slot2:GetPaintingAction(DialogueStep.PAINTING_ACTION_ZOOM)

	if not slot4 then
		slot3_1()

		return
	end

	slot5_1 = function(slot0, slot1)
		local slot2, slot3
		slot2 = slot0.from or {
			0,
			0,
			0
		}
		slot3 = slot0.to
		slot3 = slot3 or {
			1,
			1,
			1
		}

		slot0_1:TweenScale(slot1_1, Vector3(slot3[1], slot3[2], slot3[3]), slot0.dur or 0, slot0.delay or 0, slot1)
	end

	slot6 = {}

	for slot10, slot11_1 in pairs(slot4) do
		table.insert(slot6, function (slot0)
			slot5_1(slot11_1, slot0)
		end)
	end

	parallelAsync(slot6, function ()
		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.StartPatiningRotateAction = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot6, slot5_1
	slot4 = slot2:GetPaintingAction(DialogueStep.PAINTING_ACTION_ROTATE)

	if not slot4 then
		slot3_1()

		return
	end

	slot5_1 = function(slot0, slot1)
		slot0_1:TweenRotate(slot1_1, slot0.value, slot0.dur or 1, slot0.number or 1, slot0.delay or 0, slot1)
	end

	slot6 = {}

	for slot10, slot11_1 in pairs(slot4) do
		table.insert(slot6, function (slot0)
			slot5_1(slot11_1, slot0)
		end)
	end

	parallelAsync(slot6, function ()
		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.StartPatiningMoveAction = function(slot0_1, slot1_1, slot2, slot3_1)
	local slot4, slot6, slot5_1
	slot4 = slot2:GetPaintingAction(DialogueStep.PAINTING_ACTION_MOVE)

	if not slot4 then
		slot3_1()

		return
	end

	slot5_1 = function(slot0, slot1)
		local slot6
		slot6 = tf(slot1_1).localPosition

		slot0_1:TweenMove(slot1_1, Vector3(slot6.x + (slot0.x or 0), slot6.y + (slot0.y or 0), 0), slot0.dur or 1, 1, slot0.delay or 0, slot1)
	end

	slot6 = {}

	for slot10, slot11_1 in pairs(slot4) do
		table.insert(slot6, function (slot0)
			slot5_1(slot11_1, slot0)
		end)
	end

	parallelAsync(slot6, function ()
		if slot3_1 then
			slot3_1()
		end
	end)
end

slot0_0.StartMovePrevPaintingToSide = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot9, slot10, slot8_1
	slot4 = slot1:GetPaintingMoveToSide()

	if not slot4 or not slot2 then
		slot3()

		return
	end

	slot5 = slot0:GetSideTF(slot2:GetSide())

	if not slot5 then
		slot3()

		return
	end

	slot6 = slot4.time
	slot8_1 = slot0:GetSideTF(slot4.side)

	if not slot8_1 then
		slot3()

		return
	end

	if slot1.side ~= slot2.side then
		if slot8_1 ~= slot5 and slot5:Find("fitter").childCount > 0 then
			slot9 = slot5:Find("fitter"):GetChild(0)

			if slot8_1:Find("fitter").childCount > 0 then
				slot0:ClearMeshPainting(slot8_1)
			end

			removeAllChildren(slot8_1:Find("fitter"))
			setParent(slot9, slot8_1:Find("fitter"))

			slot0.paintingMovedFrom[slot8_1] = slot0.paintingMovedFrom[slot5] or slot5
			slot0.paintingMovedFrom[slot5] = nil
			slot10 = slot2:GetPaintingDir()
			slot8_1.localScale = Vector3(slot10, math.abs(slot10), 1)
		end
	else
		slot9 = slot2:GetPainting()

		if slot9 then
			slot0:ClearMovedPainting(slot8_1)

			slot10 = slot0:GetLoader()

			slot10:GetPaintingPrefab({
				slot8_1,
				slot9,
				"duihua"
			}, false, nil)
		end
	end

	slot0:TweenValue(slot8_1, slot5.localPosition.x, tf(slot8_1).localPosition.x, slot6, 0, function (slot0)
		setAnchoredPosition(slot8_1, {
			x = slot0
		})
	end, slot3)

	slot8_1.localPosition = Vector2(slot5.localPosition.x, slot8_1.localPosition.y, 0)
end

slot10_0 = function(slot0, slot1, slot2, slot3, slot4)
	for slot9, slot10 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
		if slot10.gameObject.name == "temp_mask" then
			slot10.material = slot4 and slot0.maskMaterial or slot0.maskMaterialForWithLayer
		elseif slot10.gameObject.name == "face" then
			slot10.material = slot0.glitchArtMaterial
		elseif slot3.hasPaintbg and slot10.gameObject == slot2.gameObject then
			slot10.material = slot0.glitchArtMaterialForPaintingBg
		else
			slot10.material = slot0.glitchArtMaterialForPainting
		end
	end
end

slot11_0 = function(slot0, slot1, slot2, slot3, slot4)
	local slot6, slot7
	slot5 = slot1:GetComponentsInChildren(typeof(Image)):ToTable()
	slot6 = {}
	slot7 = slot2:GetComponent(typeof(Image))

	if slot7 then
		table.insert(slot6, slot7.gameObject)
	end

	for slot11 = 1, slot3 - 1 do
		table.insert(slot6, slot4:GetChild(slot11 - 1).gameObject)
	end

	for slot11, slot12 in ipairs(slot5) do
		if slot12.gameObject.name == "temp_mask" then
			slot12.material = slot0.maskMaterial
		elseif slot12.gameObject.name == "face" then
			slot12.material = slot0.glitchArtMaterial
		elseif table.contains(slot6, slot12.gameObject) then
			slot12.material = slot0.glitchArtMaterialForPaintingBg
		else
			slot12.material = slot0.glitchArtMaterialForPainting
		end
	end
end

slot0_0.AddGlitchArtEffectForPating = function(slot0, slot1, slot2, slot3)
	local slot4, slot5, slot6, slot8, slot9
	slot4 = slot3:ShouldAddGlitchArtEffect()
	slot5 = slot3:IsNoHeadPainting()

	if slot4 and slot3:GetExPression() ~= nil and not slot5 then
		slot6 = slot2:Find("face")

		cloneTplTo(slot6, slot6.parent, "temp_mask"):SetAsFirstSibling()

		slot8 = slot2:Find("layers")
		slot9 = IsNil(slot8)

		if not slot9 and slot3:GetPaintingRwIndex() > 0 then
			slot11_0(slot0, slot1, slot2, slot3:GetPaintingRwIndex(), slot8)
		else
			slot10_0(slot0, slot1, slot2, slot3, slot9)
		end
	elseif slot4 then
		for slot10, slot11 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
			slot11.material = slot0.glitchArtMaterial
		end
	end

	if slot4 then
		slot6 = GameObject.Find("/OverlayCamera/Overlay/UIMain/AwardInfoUI(Clone)/items/SpriteMask")

		if slot6 and slot6.activeInHierarchy then
			setActive(slot6, false)

			slot0.spriteMask = slot6
		end
	end
end

slot0_0.UpdateContent = function(slot0_1, slot1, slot2_1)
	local slot3, slot4, slot5, slot6, slot7, slot8, slot9, slot10, slot11, slot12
	slot3 = function()
		setActive(slot0_1.nextTr, true)
		slot2_1()
	end

	slot7 = slot1

	setActive(slot0_1.dialoguePanel, not slot1.ShouldHideDialogue(slot7))

	for slot7, slot8 in ipairs(slot0_1.tags) do
		setActive(slot8, slot7 == slot1:GetTag())
	end

	slot0_1.conentTxt.fontSize = slot1:GetFontSize() or slot0_1.defualtFontSize
	slot4 = slot1:GetContent()
	slot0_1.conentTxt.text = slot4
	slot0_1.conentTxt.color = Color.NewHex(slot1:GetContentColor())
	slot5 = 999

	if slot4 and slot4 ~= "" then
		slot5 = System.String.New(slot4).Length
	end

	if slot4 and slot4 ~= "" and slot4 ~= "…" and #slot4 > 1 and slot5 > 1 then
		slot0_1:UpdateTypeWriter(slot1, slot3)
	else
		slot3()
	end

	slot6 = false
	slot7, slot8, slot9, slot10 = slot0_1:GetSideTF(slot1:GetSide())

	if slot8 then
		slot12 = slot1
		slot11 = slot1.GetNameWithColor(slot12)
		slot12 = slot11 and slot11 ~= ""
		slot6 = slot12

		setActive(slot8, slot12)

		if slot12 then
			slot8:Find("Text"):GetComponent(typeof(Outline)).effectColor = Color.NewHex(slot1:GetNameColorCode())
		end

		slot9.text = slot11

		setText(slot9.gameObject.transform:Find("subText"), slot1:GetSubActorName())
	end

	if slot0_1.script:IsDialogueStyle2() then
		setActive(slot0_1.tag4Dialog2, not slot6)
	end

	for slot14, slot15 in ipairs(slot0_1.nextSignList) do
		setActive(slot15, slot14 - 1 == slot1:GetNextIcon())
	end
end

slot0_0.SetContentBgAlpha = function(slot0, slot1)
	if slot0.contentBgAlpha ~= slot1 then
		for slot5, slot6 in ipairs(slot0.contentBgs) do
			GetOrAddComponent(slot6, typeof(CanvasGroup)).alpha = slot1
		end

		slot0.contentBgAlpha = slot1
	end
end

slot0_0.GetSideTF = function(slot0, slot1)
	slot2, slot3, slot4, slot5 = nil

	if DialogueStep.SIDE_LEFT == slot1 then
		slot5 = slot0.subActorLeft
		slot4 = slot0.nameTxt
		slot3 = slot0.nameTr
		slot2 = slot0.actorLeft
	elseif DialogueStep.SIDE_RIGHT == slot1 then
		slot5 = slot0.subActorRgiht
		slot4 = slot0.nameTxt
		slot3 = slot0.nameTr
		slot2 = slot0.actorRgiht
	elseif DialogueStep.SIDE_MIDDLE == slot1 then
		slot5 = slot0.subActorMiddle
		slot4 = slot0.nameTxt
		slot3 = slot0.nameTr
		slot2 = slot0.actorMiddle
	end

	return slot2, slot3, slot4, slot5
end

slot0_0.RecyclesSubPantings = function(slot0_1, slot1)
	slot1:each(function (slot0, slot1)
		slot0_1:RecyclePainting(slot1)
	end)
end

slot12 = function(slot0)
	local slot1, slot2, slot4
	if slot0:Find("fitter").childCount == 0 then
		return
	end

	slot1 = slot0:Find("fitter"):GetChild(0)

	if slot1 then
		slot2 = findTF(slot1, "shadow")

		if slot2 then
			setActive(slot2, false)
		end

		for slot7, slot8 in ipairs(slot0:GetComponentsInChildren(typeof(Image)):ToTable()) do
			slot9 = Color.white

			if slot8.material ~= slot8.defaultGraphicMaterial then
				slot8.material = slot8.defaultGraphicMaterial
			end

			slot8.material:SetColor("_Color", slot9)
		end

		setGray(slot1, false, true)
		self:GetLoader():RemoveInst(slot0)

		slot4 = slot1:Find("temp_mask")

		if slot4 then
			Destroy(slot4.gameObject)
		end
	end
end

slot0_0.ClearMeshPainting = function(slot0, slot1)
	slot0:ResetMeshPainting(slot1)

	slot0.paintingMovedFrom[slot1] = nil

	slot0:GetLoader():RemoveInst(slot0.paintingMovedFrom[slot1] or slot1)
end

slot0_0.ClearMovedPainting = function(slot0, slot1)
	local slot2
	slot2 = slot0.paintingMovedFrom[slot1]

	if not slot2 then
		return
	end

	slot0.paintingMovedFrom[slot1] = nil

	slot0:GetLoader():RemoveInst(slot2)
end

slot0_0.ResetMeshPainting = function(slot0, slot1)
	local slot2, slot3, slot5
	if slot1:Find("fitter").childCount == 0 then
		return
	end

	slot2 = slot1:Find("fitter"):GetChild(0)

	if slot2 then
		slot3 = findTF(slot2, "shadow")

		if slot3 then
			setActive(slot3, false)
		end

		for slot8, slot9 in ipairs(slot1:GetComponentsInChildren(typeof(Image)):ToTable()) do
			slot10 = Color.white

			if slot9.material ~= slot9.defaultGraphicMaterial then
				slot9.material = slot9.defaultGraphicMaterial

				slot9.material:SetColor("_Color", slot10)
			else
				slot9.material = nil
			end
		end

		setGray(slot2, false, true)

		slot5 = slot2:Find("temp_mask")

		if slot5 then
			Destroy(slot5.gameObject)
		end
	end
end

slot13_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0.live2dChars[slot1]
	slot3 = false

	if slot2 and slot2._go then
		slot2._go:GetComponent(typeof(CubismRenderController)).SortingOrder = 0

		slot2:Dispose()

		slot0.live2dChars[slot1] = nil
		slot3 = true
	end

	slot4 = table.getCount(slot0.live2dChars) <= 0

	if slot3 and slot4 then
		RemoveComponent(slot0.front, "GraphicRaycaster")
		RemoveComponent(slot0.front, "Canvas")
	end
end

slot14_0 = function(slot0, slot1)
	local slot2
	slot2 = slot0.spinePainings[slot1]
	slot3 = false

	if slot2 then
		slot2:Dispose()

		slot0.spinePainings[slot1] = nil
		slot3 = true
	end

	slot4 = table.getCount(slot0.spinePainings) <= 0

	if slot3 and slot4 then
		RemoveComponent(slot0.front, "GraphicRaycaster")
		RemoveComponent(slot0.front, "Canvas")
	end
end

slot0_0.RecyclePainting = function(slot0_1, slot1)
	if type(slot1) == "table" then
		slot0_1:RecyclePaintingList(_.map(slot1, function (slot0)
			return slot0_1[slot0]
		end))
	else
		slot0_1:ClearMeshPainting(slot1)
		slot13_0(slot0_1, slot1)
		slot14_0(slot0_1, slot1)
	end
end

slot0_0.RecyclePaintingList = function(slot0, slot1)
	for slot5, slot6 in ipairs(slot1) do
		slot0:ClearMeshPainting(slot6)
		slot13_0(slot0, slot6)
		slot14_0(slot0, slot6)
	end
end

slot0_0.Resume = function(slot0)
	slot0_0.super.Resume(slot0)

	if slot0.typewriterSpeed ~= 0 then
		slot0.typewriter:setSpeed(slot0.typewriterSpeed)
	end
end

slot0_0.Pause = function(slot0)
	slot0_0.super.Pause(slot0)

	if slot0.typewriterSpeed ~= 0 then
		slot0.typewriter:setSpeed(100000000)
	end
end

slot0_0.OnClear = function(slot0)
	if slot0.spriteMask then
		setActive(slot0.spriteMask, true)

		slot0.spriteMask = nil
	end
end

slot0_0.FadeOutPainting = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot4, slot5, slot6_1
	slot4 = slot2_1:GetComponent(typeof(CanvasGroup))
	slot5 = slot1:GetFadeOutPaintingTime()

	if slot5 <= 0 then
		slot3_1()

		return
	end

	slot6_1 = slot1:ShouldAddHeadMaskWhenFade()

	if slot6_1 then
		slot0_1:AddHeadMask(slot2_1)
	end

	slot0_1:TweenValueForcanvasGroup(slot4, 1, 0, slot5, 0, function ()
		if slot6_1 then
			slot0_1:ClearHeadMask(slot2_1)
		end

		slot3_1()
	end)
end

slot0_0.OnWillExit = function(slot0_1, slot1_1, slot2, slot3)
	local slot4, slot5, slot6
	if not slot2 or not slot2:IsDialogueMode() then
		slot3()

		return
	end

	slot4 = slot0_1:GetRecycleActorList(slot2, slot1_1)
	slot5 = nil

	if slot2:ShouldMoveToSide() then
		slot5 = slot0_1:GetSideTF(slot1_1:GetSide())
	end

	slot6 = {}

	for slot10, slot11_1 in pairs(slot4) do
		if (not slot5 or slot11_1 ~= slot5) and slot11_1:Find("fitter").childCount > 0 then
			table.insert(slot6, function (slot0)
				slot0_1:FadeOutPainting(slot1_1, slot11_1, slot0)
			end)
		end
	end

	parallelAsync(slot6, slot3)
end

slot0_0.OnEnd = function(slot0)
	if slot0.conentTxt then
		slot0.conentTxt.fontSize = slot0.defualtFontSize
		slot0.conentTxt.text = ""
	end

	if slot0.nameTxt then
		slot0.nameTxt.text = ""
	end

	slot0:ClearGlitchArtForPortrait()
	slot0:ClearCanMarkNode()
	slot0:RecyclePainting({
		"actorLeft",
		"actorMiddle",
		"actorRgiht"
	})

	for slot5, slot6 in ipairs({
		"actorLeft",
		"actorMiddle",
		"actorRgiht"
	}) do
		slot0[slot6]:GetComponent(typeof(CanvasGroup)).alpha = 1
	end
end

return slot0_0
