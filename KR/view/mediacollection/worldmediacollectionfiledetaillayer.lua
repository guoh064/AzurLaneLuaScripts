local slot0_0, slot1_0
slot0_0 = class("WorldMediaCollectionFileDetailLayer", import(".WorldMediaCollectionSubLayer"))

slot0_0.getUIName = function(slot0)
	return "WorldMediaCollectionFileDetailUI"
end

slot0_0.OnInit = function(slot0_1)
	local slot1
	assert(slot0_1.viewParent, "Need assign ViewParent for " .. slot0_1.__cname)
	onButton(slot0_1, slot0_1._tf:Find("Buttom"), function ()
		slot0_1.viewParent:Backward()
	end)

	slot0_1.anim = slot0_1._tf:GetComponent(typeof(Animation))
	slot0_1.canvasGroup = slot0_1._tf:GetComponent(typeof(CanvasGroup))

	slot0_1:InitDocument()

	slot1 = slot0_1._tf:Find("ArchiveList")
	slot0_1.scrollComp = slot1:GetComponent("LScrollRect")
	slot0_1.fileChild = {}
	slot0_1.fileChildIndex = {}

	slot0_1.scrollComp.onUpdateItem = function(slot0, ...)
		slot0_1:OnUpdateFile(slot0 + 1, ...)
	end

	setActive(slot1:Find("Item"), false)

	slot0_1.loader = AutoLoader.New()

	setText(slot0_1._tf:Find("ArchiveList/ProgressDesc"), i18n("world_collection_1"))
end

slot0_0.InitDocument = function(slot0)
	slot0.document = slot0._tf:Find("Document")
	slot0.documentContentTF = slot0.document:Find("Viewport/Content")
	slot0.documentHead = slot0.documentContentTF:Find("Head")
	slot0.documentBody = slot0.documentContentTF:Find("Body")
	slot0.documentTitle = slot0.documentHead:Find("Title")
	slot0.documentRect = slot0.documentBody:Find("Rect")
	slot0.documentTip = slot0.documentRect:Find("SubTitle")
	slot0.documentText = slot0.documentRect:Find("Text")
	slot0.documentImage = slot0.documentRect:Find("Image")
	slot0.documentStamp = slot0.documentImage:Find("ClassifiedStamp")
end

slot0_0.Openning = function(slot0)
	slot0.anim:Play("Enter")
	slot0:Enter()
end

slot0_0.Enter = function(slot0_1)
	slot0_1.contextData.SelectedFile = nil

	slot0_1:UpdateView()
	slot0_1:SwitchFileIndex(slot0_1.contextData.SelectedFile or (function ()
		local slot0
		slot0 = nowWorld():GetCollectionProxy()

		for slot5, slot6 in ipairs(WorldCollectionProxy.GetCollectionFileGroupTemplate(slot0_1.contextData.FileGroupIndex).child) do
			if slot0:IsUnlock(slot6) then
				return slot5
			end
		end
	end)())
end

slot0_0.Hide = function(slot0)
	slot0.canvasGroup.alpha = 1

	slot0_0.super.Hide(slot0)
end

slot0_0.UpdateView = function(slot0)
	local slot3
	assert(slot0.contextData.FileGroupIndex, "Not Initialize FileGroupIndex")

	slot0.archiveList = _.map(WorldCollectionProxy.GetCollectionFileGroupTemplate(slot0.contextData.FileGroupIndex).child, function (slot0)
		return WorldCollectionProxy.GetCollectionTemplate(slot0)
	end)
	slot1 = nowWorld():GetCollectionProxy()
	slot2 = WorldCollectionProxy.GetCollectionFileGroupTemplate(slot0.contextData.FileGroupIndex)
	slot3 = 0
	slot4 = #slot2.child

	for slot8, slot9 in ipairs(slot2.child) do
		if slot1:IsUnlock(slot9) then
			slot3 = slot3 + 1
		end
	end

	setText(slot0._tf:Find("ArchiveList/ProgressDesc/ProgressText"), slot3 .. "/" .. slot4)
	slot0.scrollComp:SetTotalCount(#slot0.archiveList)
end

slot1_0 = function(slot0)
	return string.char(226, 133, 160 + slot0 - 1)
end

slot0_0.OnUpdateFile = function(slot0_1, slot1_1, slot2)
	local slot5, slot6, slot7, slot8, slot3_1
	if slot0_1.exited then
		return
	end

	slot3_1 = slot0_1.archiveList[slot1_1]

	if slot0_1.fileChildIndex[slot2] and slot0_1.fileChildIndex[slot2] ~= slot1_1 then
		slot0_1.fileChild[slot0_1.fileChildIndex[slot2]] = nil
	end

	slot0_1.fileChildIndex[slot2] = slot1_1
	slot0_1.fileChild[slot1_1] = slot2
	slot5 = tf(slot2)
	slot6 = WorldCollectionProxy.GetCollectionFileGroupTemplate(slot0_1.contextData.FileGroupIndex)
	slot7 = nowWorld():GetCollectionProxy():IsUnlock(slot3_1.id)
	slot8 = slot1_1 == slot0_1.contextData.SelectedFile

	setActive(slot5:Find("Selected"), slot8)
	setText(slot5:Find("Desc"), setColorStr(string.format("%s %s", shortenString(slot6.name or "", 6), slot1_0(slot3_1.group_ID)), slot8 and "#000" or COLOR_WHITE))
	setActive(slot5:Find("Desc"), slot7)
	setActive(slot5:Find("Icon"), slot7)
	setActive(slot5:Find("Cover"), slot7)
	setActive(slot5:Find("Locked"), not slot7)
	slot0_1.loader:GetSprite("ui/WorldMediaCollectionFileDetailUI_atlas", "cover" .. slot6.type, slot5:Find("Cover"))
	onButton(slot0_1, slot5, function ()
		if not nowWorld():GetCollectionProxy():IsUnlock(slot3_1.id) then
			return
		end

		slot0_1:SwitchFileIndex(slot1_1)
	end, SFX_PANEL)
end

slot0_0.SwitchFileIndex = function(slot0, slot1)
	local slot2, slot4, slot5
	slot2 = slot0.contextData.SelectedFile

	if slot2 then
		slot2 = slot0.contextData.SelectedFile

		if slot2 == slot1 then
			return
		end
	end

	slot2 = slot1 and slot0.archiveList[slot1]

	if slot2 and nowWorld():GetCollectionProxy():IsUnlock(slot2.id) then
		slot4 = slot0.contextData.SelectedFile
		slot5 = slot0.fileChild[slot4]
		slot0.contextData.SelectedFile = slot1

		if slot5 then
			slot0:OnUpdateFile(slot4, slot5)
		end

		if slot0.fileChild[slot1] then
			slot0:OnUpdateFile(slot1, slot0.fileChild[slot1])
		end

		setActive(slot0.document, true)
		setText(slot0.document:Find("Head/Title"), slot2.name)
		slot0:SetDocument(slot2)
	else
		setActive(slot0.document, false)
	end
end

slot0_0.SetDocument = function(slot0, slot1, slot2)
	local slot3
	setText(slot0.documentTitle, slot1.name)

	slot3 = slot1.pic

	if slot3 and #slot3 > 0 then
		slot4 = LoadSprite("CollectionFileIllustration/" .. slot3, "")

		setImageSprite(slot0.documentImage, slot4, true)
		setActive(slot0.documentImage, slot4)

		if slot4 then
			setActive(slot0.documentStamp, slot1.is_classified == 1)

			if slot1.is_classified == 1 then
				slot0.loader:GetSprite("ui/WorldMediaCollectionFileDetailUI_atlas", "stamp" .. WorldCollectionProxy.GetCollectionFileGroupTemplate(WorldCollectionProxy.GetCollectionGroup(slot1.id)).type, slot0.documentStamp)
			end
		end
	else
		setActive(slot0.documentImage, false)
	end

	slot0:SetDocumentText(slot1.content, slot1.subTitle, slot2)
end

slot0_0.getTextPreferredHeight = function(slot0, slot1, slot2)
	local slot4, slot6
	slot4 = slot0:GetGenerationSettings(Vector2(slot1, 0))
	slot6 = typeof("UnityEngine.TextGenerator")

	return ReflectionHelp.RefCallMethod(slot6, "GetPreferredHeight", slot0.cachedTextGeneratorForLayout, {
		typeof("System.String"),
		typeof("UnityEngine.TextGenerationSettings")
	}, {
		slot2,
		slot4
	}) / slot0.pixelsPerUnit
end

slot0_0.SetDocumentText = function(slot0_1, slot1, slot2_1, slot3_1)
	local slot7, slot9, slot12, slot17, slot18, slot19, slot20, slot21, slot23, slot24, slot4_1, slot5_1, slot10_1, slot11_1, slot13_1, slot14_1, slot15_1, slot16_1
	slot4_1 = slot0_1.documentRect.rect.width
	slot5_1 = isActive(slot0_1.documentImage)
	slot7 = math.max(slot4_1 - (slot5_1 and slot0_1.documentImage.rect.width or 0), 0)
	slot9 = slot5_1 and slot0_1.documentImage.rect.height + 100 or 0
	slot10_1 = slot0_1.documentText:GetComponent(typeof(Text))
	slot10_1.text = ""
	slot11_1 = ""

	slot12 = function()
		local slot0, slot1, slot3, slot4, slot5, slot8, slot9, slot11, slot7_2
		slot0 = 0

		if isActive(slot0_1.documentHead) then
			slot0 = slot0 + slot0_1.documentHead:GetComponent(typeof(LayoutElement)).preferredHeight
		end

		slot1 = slot0_1.documentBody:GetComponent("LayoutGroup")
		slot0 = slot0 + slot1.padding.top + slot1.padding.bottom
		slot5 = slot2_1

		setActive(slot0_1.documentTip, slot5 and #slot2_1 > 0)

		slot3 = 0

		if slot2_1 and #slot2_1 > 0 then
			slot4 = slot0_1.documentTip:Find("Text"):GetComponent(typeof(Text))
			slot4.text = slot2_1
			slot3 = slot0_0.getTextPreferredHeight(slot4, slot4_1, slot2_1) + slot0_1.documentRect:GetComponent(typeof(VerticalLayoutGroup)).spacing
			slot0 = slot0 + slot3
		end

		if slot5_1 then
			slot0_1.documentImage.anchoredPosition = Vector2(0, -50 - slot3)
		end

		slot4 = slot0_0.getTextPreferredHeight(slot10_1, slot4_1, slot11_1)
		slot0 = slot0 + slot4
		slot5 = slot0_1.documentContentTF.sizeDelta
		slot5.y = slot0
		slot0_1.documentContentTF.sizeDelta = slot5
		slot7_2 = slot0_1.document:Find("Arrow")
		slot8 = slot0_1.document:Find("Viewport").rect.height

		setActive(slot7_2, slot8 < slot0)

		slot9 = slot0_1.document:GetComponent(typeof(ScrollRect))

		slot9.onValueChanged:RemoveAllListeners()

		slot11 = slot3_1
		slot3_1 = slot11 or 0
		slot0_1.documentContentTF.anchoredPosition = Vector2(0, math.max(slot4 - slot8, 0) * slot3_1)
		slot9.velocity = Vector2.zero

		if slot8 < slot0 then
			onScroll(slot0_1, slot0_1.document, function (slot0)
				setActive(slot7_2, slot0.y > 0.01)
			end)
		end
	end

	if not slot5_1 then
		slot11_1 = slot1
		slot10_1.text = slot11_1

		slot12()

		return
	end

	slot13_1, slot14_1 = slot0_1.SplitRichAndLetters(slot1)
	slot15_1 = 1
	slot16_1 = 1

	slot17 = function(slot0)
		local slot1, slot2, slot3, slot4, slot5, slot9
		slot1 = ""
		slot2 = ""
		slot3 = {}
		slot4 = slot0 and 1 or slot16_1

		for slot8 = slot4, #slot14_1 do
			if slot13_1[slot15_1].start < slot14_1[slot8].start then
				break
			end

			slot9 = slot14_1[slot8]

			if slot8 == slot16_1 then
				slot16_1 = slot16_1 + 1
				slot1 = slot1 .. slot9.value
			end

			if slot0 then
				if slot9.EndTagIndex then
					slot3[#slot3 + 1] = slot9.EndTagIndex
				else
					table.remove(slot3)
				end
			end
		end

		slot5 = ""

		if slot15_1 <= #slot13_1 then
			slot5 = slot13_1[slot15_1].value
		end

		for slot9, slot10 in ipairs(slot3) do
			slot2 = slot14_1[slot10].value .. slot2
		end

		slot15_1 = slot15_1 + 1

		return slot5, slot1, slot2
	end

	slot18 = 0

	while slot9 > slot18 and slot15_1 < #slot13_1 do
		slot19, slot20, slot21 = slot17(true)
		slot10_1.text = slot11_1 .. slot20 .. slot19 .. slot21
		slot11_1 = slot7 < slot10_1.preferredWidth and slot11_1 .. "\n" .. slot20 .. slot19 or slot11_1 .. slot20 .. slot19
		slot10_1.text = slot11_1
		slot18 = slot0_0.getTextPreferredHeight(slot10_1, slot10_1.preferredWidth, slot11_1)
	end

	for slot22 = slot15_1, #slot13_1 do
		slot23, slot24 = slot17(false)
		slot11_1 = slot11_1 .. slot24 .. slot23
	end

	slot19, slot20, slot21 = slot17(true)
	slot11_1 = slot11_1 .. slot21
	slot10_1.text = slot11_1

	slot12()
end

slot0_0.SplitRichAndLetters = function(slot0)
	local slot3, slot4, slot5, slot7, slot8, slot9, slot10, slot12
	slot1 = 1
	slot2 = "<([^>]*)>"
	slot3 = {}
	slot4 = {}

	while true do
		slot5, slot6 = string.find(slot0, slot2, slot1)

		if not slot6 then
			break
		end

		slot7 = string.sub(slot0, slot5, slot6)
		slot8 = string.find(slot7, "=")
		slot9 = string.find(slot7, "/")

		if not slot9 and not slot8 then
			slot1 = slot6 + 1
		else
			table.insert(slot3, {
				value = slot7,
				start = slot5
			})

			if slot8 then
				slot4[#slot4 + 1] = #slot3
			elseif slot9 and #slot4 > 0 then
				slot3[table.remove(slot4)].EndTagIndex = #slot3
			end

			slot0 = string.sub(slot0, 1, slot5 - 1) .. string.sub(slot0, slot6 + 1, -1)
			slot1 = slot5
		end
	end

	slot5 = {}
	slot1 = 1
	slot6 = false
	slot7 = 1

	while true do
		slot8, slot9 = string.find(slot0, "[-\\xc2-\\xf4][\\x80-\\xbf]*", slot1)

		if not slot9 then
			slot5[#slot5 + 1] = {
				value = string.sub(slot0, slot7, #slot0),
				start = slot7
			}

			break
		end

		slot10 = string.sub(slot0, slot8, slot9)
		slot11 = false

		if PLATFORM_CODE == PLATFORM_US then
			slot12 = slot10 == " " or slot10 == " "

			if slot6 ~= slot12 then
				slot11 = slot8 > 1
			end

			slot6 = slot12
		else
			slot11 = slot8 > 1
		end

		if slot11 then
			slot5[#slot5 + 1] = {
				value = string.sub(slot0, slot7, slot8 - 1),
				start = slot7
			}
			slot7 = slot8
		end

		slot1 = slot9 + 1
	end

	return slot5, slot3
end

return slot0_0
