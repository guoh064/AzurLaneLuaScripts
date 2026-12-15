local slot0_0
slot0_0 = class("EmojiLayer", import("..base.BaseUI"))
slot0_0.PageEmojiNums = 8
slot0_0.Frequently_Used_Emoji_Num = 6
slot0_0.True_Emoji_Num_Of_Page = 15

slot0_0.getUIName = function(slot0)
	return "EmojiUI"
end

slot0_0.init = function(slot0)
	slot0.emojiGroup = slot0._tf:Find("frame/group")
	slot0.emojiType = slot0.emojiGroup:Find("type")
	slot0.emojiEvent = slot0._tf:Find("frame/bg/mask/event")
	slot0.emojiSnap = slot0._tf:Find("frame/bg/mask/event"):GetComponent("HScrollSnap")

	slot0.emojiSnap:Init()

	slot0.emojiContent = tf(slot0.emojiSnap):Find("content")
	slot0.emojiItem = tf(slot0.emojiSnap):Find("item")
	slot0.emojiDots = slot0._tf:Find("frame/dots")
	slot0.emojiIconDots = slot0._tf:Find("frame/emojiDots")
	slot0.emojiDot = tf(slot0.emojiSnap):Find("dot")

	setText(slot0.emojiEvent:Find("null_tpl/Text"), i18n("recently_sticker_placeholder"))
	setActive(slot0.emojiItem, false)
	setActive(slot0.emojiDot, false)

	slot0.emojiIconEvent = slot0._tf:Find("frame/bg/mask/emojiicon_event")
	slot0.emojiIconSnap = slot0._tf:Find("frame/bg/mask/emojiicon_event"):GetComponent("HScrollSnap")

	slot0.emojiIconSnap:Init()

	slot0.emojiIconContent = tf(slot0.emojiIconSnap):Find("content")
	slot0.emojiIconItem = tf(slot0.emojiIconSnap):Find("item_emojiicon")

	setActive(slot0.emojiIconItem, false)

	slot0.parentTr = slot0._tf.parent
	slot0.resource = slot0._tf:Find("frame/resource")
	slot0.frame = slot0._tf:Find("frame")
	slot0.frame.position = slot0.contextData.pos or Vector3(0, 0, 0)
	slot0.frame.localPosition = Vector3(slot0.frame.localPosition.x, slot0.frame.localPosition.y, 0)
	slot0.newTag = slot0._tf:Find("newtag")
	slot0.emojiProxy = getProxy(EmojiProxy)
end

slot0_0.didEnter = function(slot0_1)
	onButton(slot0_1, slot0_1._tf, function ()
		slot0_1:emit(slot0_0.ON_CLOSE)
	end, SFX_CANCEL)
	slot0_1:display()
	slot0_1:OverlayPanel(slot0_1._tf)
end

slot0_0.display = function(slot0_1)
	local slot1_1
	slot1_1 = UIItemList.New(slot0_1.emojiGroup, slot0_1.emojiType)

	slot1_1:make(function (slot0, slot1, slot2)
		if slot0 == UIItemList.EventUpdate then
			local slot3_2
			slot3_2 = ChatConst.EmojiTypes[slot1 + 1]

			slot0_1:SetTagText(slot2, slot3_2)

			if slot0_1.emojiProxy:fliteNewEmojiDataByType()[slot3_2] then
				setActive(slot2:Find("point"), true)
			else
				setActive(slot2:Find("point"), false)
			end

			onToggle(slot0_1, slot2, function (slot0)
				if slot0 then
					setActive(slot0_1.emojiDots, slot3_2 ~= ChatConst.EmojiIcon)
					setActive(slot0_1.emojiIconDots, slot3_2 == ChatConst.EmojiIcon)
					setActive(slot0_1.emojiEvent, slot3_2 ~= ChatConst.EmojiIcon)
					setActive(slot0_1.emojiIconEvent, slot3_2 == ChatConst.EmojiIcon)

					if slot3_2 ~= ChatConst.EmojiIcon then
						slot0_1:filter(slot3_2)
					elseif slot3_2 == ChatConst.EmojiIcon then
						slot0_1:emojiIconFliter()
					end

					slot1_1:align(#ChatConst.EmojiTypes)
				end
			end, SFX_PANEL)
		end
	end)
	slot1_1:align(#ChatConst.EmojiTypes)
	triggerToggle(slot0_1.emojiGroup:GetChild(0), true)
end

slot0_0.SetTagText = function(slot0, slot1, slot2)
	setText(slot1:Find("Text"), i18n("emoji_type_" .. slot2))
end

slot0_0.filter = function(slot0_1, slot1_1)
	local slot2, slot4, slot6, slot8, slot11, slot14, slot3_1
	slot2 = _.map(pg.emoji_template.all, function (slot0)
		if pg.emoji_template[slot0].achieve == 0 then
			return pg.emoji_template[slot0]
		end
	end)
	slot3_1 = slot0_1.emojiProxy:getNewEmojiIDLIst()
	slot4 = slot0_1.emojiProxy:fliteNewEmojiDataByType()

	for slot9, slot10 in pairs(slot0_1.emojiProxy:getExEmojiDataByType(slot1_1)) do
		table.insert(slot2, 1, slot10)
	end

	table.sort(slot2, function (slot0, slot1)
		if slot0.index == slot1.index then
			return slot0.id < slot1.id
		end

		return slot0.index < slot1.index
	end)

	if slot1_1 == ChatConst.EmojiCommon then
		slot8 = {}

		for slot12_1, slot13_1 in pairs(getProxy(ChatProxy):getUsedEmoji()) do
			table.insert(slot8, {
				id = slot12_1,
				count = slot13_1
			})
		end

		table.sort(slot8, function (slot0, slot1)
			if slot0.count == slot1.count then
				return slot0.id < slot1.id
			end

			return slot1.count < slot0.count
		end)

		slot2 = _.map(slot8, function (slot0)
			return pg.emoji_template[slot0.id]
		end)
	else
		slot2 = _.filter(slot2, function (slot0)
			return table.contains(slot0.type, slot1_1)
		end)
	end

	if slot4[slot1_1] then
		for slot9, slot10 in pairs(slot4[slot1_1]) do
			table.insert(slot2, 1, slot10)
		end
	end

	slot0_1.tplCaches = slot0_1.tplCaches or {}
	slot6 = math.ceil(#slot2 / slot0_0.PageEmojiNums)

	setActive(slot0_1.emojiEvent:Find("null_tpl"), slot6 == 0)

	for slot10 = slot0_1.emojiContent.childCount - 1, slot6, -1 do
		Destroy(slot0_1.emojiDots:GetChild(slot10))

		slot11 = slot0_1.emojiSnap:RemoveChild(slot10)
		slot11.transform.localScale = Vector3.one

		slot11.transform:SetParent(slot0_1._tf, false)
		setActive(slot11, false)
		slot0_1:clearItem(slot11)
		table.insert(slot0_1.tplCaches, slot11)
	end

	for slot10 = slot0_1.emojiContent.childCount + 1, slot6 do
		slot11 = nil
		slot11 = (#slot0_1.tplCaches <= 0 or table.remove(slot0_1.tplCaches)) and Instantiate(slot0_1.emojiItem)

		setActive(slot11, true)
		slot0_1.emojiSnap:AddChild(slot11)
		cloneTplTo(slot0_1.emojiDot, slot0_1.emojiDots)
	end

	if slot6 > 1 then
		slot0_1.emojiSnap:GoToScreen(0)
	end

	for slot10 = 0, slot0_1.emojiContent.childCount - 1 do
		local slot12_1, slot13_1
		slot11 = slot0_1.emojiContent:GetChild(slot10)

		slot0_1:clearItem(slot11)

		slot12_1 = _.slice(slot2, slot10 * slot0_0.PageEmojiNums + 1, slot0_0.PageEmojiNums)
		slot13_1 = GetComponent(slot11, typeof(GridLayoutGroup))
		slot14 = UIItemList.New(slot11, slot11:Find("face"))

		slot14:make(function (slot0, slot1, slot2_2)
			local slot3_2
			slot3_2 = slot12_1[slot1 + 1]

			if slot0 == UIItemList.EventUpdate then
				PoolMgr.GetInstance():GetPrefab("emoji/" .. slot3_2.pic, slot3_2.pic, true, function (slot0)
					local slot1, slot2
					if not IsNil(slot2_2) then
						slot0.name = slot3_2.pic
						slot1 = slot0:GetComponent(typeof(Image))

						if slot1 then
							slot1.preserveAspect = true
						end

						tf(slot0).sizeDelta = Vector2(slot13_1.cellSize.x, slot13_1.cellSize.y)
						tf(slot0).anchoredPosition = Vector2.zero
						slot2 = slot0:GetComponent("Animator")

						if slot2 then
							slot2.enabled = false
						end

						slot2 = slot0:GetComponent("CriManaEffectUI")

						if slot2 then
							slot2:Pause(true)
						end

						setParent(slot0, slot2_2, false)

						if table.contains(slot3_1, slot3_2.id) then
							cloneTplTo(slot0_1.newTag, slot2_2, "newtag")
							slot0_1.emojiProxy:removeNewEmojiID(slot3_2.id)
						end
					else
						PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot3_2.pic, slot3_2.pic, slot0)
					end
				end)
				onButton(slot0_1, slot2_2, function ()
					getProxy(ChatProxy):addUsedEmoji(slot3_2.id)
					slot0_1.contextData.callback(slot3_2.id)
					triggerButton(slot0_1._tf)
				end, SFX_PANEL)
			end
		end)
		slot14:align(#slot12_1)
	end
end

slot0_0.emojiIconFliter = function(slot0_1)
	local slot5, slot6, slot11, slot12, slot13, slot14, slot15, slot16, slot17, slot18, slot21, slot1_1, slot2_1
	slot1_1 = _.map(pg.emoji_small_template.all, function (slot0)
		return pg.emoji_small_template[slot0]
	end)
	slot2_1 = {}

	for slot8, slot9 in ipairs(getProxy(ChatProxy):getUsedEmojiIcon()) do
		table.insert(slot2_1, slot1_1[slot9])
	end

	slot5 = math.min(9, #slot1_1)
	slot6 = 1 + math.ceil((#slot1_1 - slot5) / slot0_0.True_Emoji_Num_Of_Page)

	for slot10 = slot0_1.emojiIconContent.childCount + 1, slot6 do
		cloneTplTo(slot0_1.emojiDot, slot0_1.emojiIconDots)
	end

	for slot10 = slot0_1.emojiIconContent.childCount + 1, slot6 do
		local slot19_1
		slot11 = Instantiate(slot0_1.emojiIconItem)
		slot12 = tf(slot11)
		slot13 = slot12:Find("TitleCommom")
		slot14 = slot12:Find("TitleAll")
		slot15 = slot12:Find("CommomIconContainer")
		slot16 = slot12:Find("AllIconContainer")
		slot17 = GetComponent(slot16, "GridLayoutGroup")

		if slot10 == 1 then
			slot19_1 = UIItemList.New(slot15, slot15:Find("Icon"))

			slot19_1:make(function (slot0, slot1, slot2_2)
				local slot3_2
				slot3_2 = slot2_1[slot1 + 1]

				if slot0 == UIItemList.EventUpdate then
					PoolMgr.GetInstance():GetPrefab("emoji/" .. slot3_2.pic, slot3_2.pic, true, function (slot0)
						if not IsNil(slot2_2) then
							slot0.name = slot3_2.pic

							setParent(slot0, slot2_2, false)
							onButton(slot0_1, slot0, function ()
								if slot0_1.contextData.emojiIconCallback then
									getProxy(ChatProxy):addUsedEmojiIcon(slot3_2.id)
									slot0_1.contextData.emojiIconCallback(slot3_2.id)
								end
							end, SFX_PANEL)
						end
					end)
				end
			end)
			slot19_1:align(#slot2_1)

			slot17.padding.left = 20
			slot21 = UIItemList.New(slot16, slot16:Find("Icon"))

			slot21:make(function (slot0, slot1, slot2_2)
				local slot3_2
				slot3_2 = slot1_1[slot1 + 1]

				if slot0 == UIItemList.EventUpdate then
					PoolMgr.GetInstance():GetPrefab("emoji/" .. slot3_2.pic, slot3_2.pic, true, function (slot0)
						if not IsNil(slot2_2) then
							slot0.name = slot3_2.pic

							setParent(slot0, slot2_2, false)
							onButton(slot0_1, slot0, function ()
								if slot0_1.contextData.emojiIconCallback then
									getProxy(ChatProxy):addUsedEmojiIcon(slot3_2.id)
									slot0_1.contextData.emojiIconCallback(slot3_2.id)
								end
							end, SFX_PANEL)
						end
					end)
				end
			end)
			slot21:align(slot5)
		else
			slot18 = slot0_0.True_Emoji_Num_Of_Page - slot0_0.Frequently_Used_Emoji_Num
			slot19_1 = _.slice(slot1_1, (slot10 - 2) * slot0_0.True_Emoji_Num_Of_Page + slot5 + 1, slot0_0.True_Emoji_Num_Of_Page)
			slot17.padding.left = 60
			slot21 = UIItemList.New(slot16, slot16:Find("Icon"))

			slot21:make(function (slot0, slot1, slot2_2)
				local slot3_2
				slot3_2 = slot19_1[slot1 + 1]

				if slot0 == UIItemList.EventUpdate then
					PoolMgr.GetInstance():GetPrefab("emoji/" .. slot3_2.pic, slot3_2.pic, true, function (slot0)
						if not IsNil(slot2_2) then
							slot0.name = slot3_2.pic

							setParent(slot0, slot2_2, false)
							onButton(slot0_1, slot0, function ()
								if slot0_1.contextData.emojiIconCallback then
									getProxy(ChatProxy):addUsedEmojiIcon(slot3_2.id)
									slot0_1.contextData.emojiIconCallback(slot3_2.id)
								end
							end, SFX_PANEL)
						end
					end)
				end
			end)
			slot21:align(#slot19_1)
		end

		setActive(slot13, slot10 == 1)
		setActive(slot14, slot10 == 1)
		setActive(slot15, slot10 == 1)
		setActive(slot11, true)
		slot0_1.emojiIconSnap:AddChild(slot11)
	end
end

slot0_0.onBackPressed = function(slot0)
	pg.CriMgr.GetInstance():PlaySoundEffect_V3(SFX_CANCEL)
	triggerButton(slot0._tf)
end

slot0_0.clearItem = function(slot0, slot1)
	eachChild(slot1, function (slot0)
		local slot1
		if slot0.childCount > 0 then
			slot1 = slot0:Find("newtag")

			if slot1 then
				Destroy(slot1)
			end

			slot2 = slot0:GetChild(0).gameObject

			PoolMgr.GetInstance():ReturnPrefab("emoji/" .. slot2.name, slot2.name, slot2)
		end
	end)
end

slot0_0.willExit = function(slot0_1)
	eachChild(slot0_1.emojiContent, function (slot0)
		slot0_1:clearItem(slot0)
	end)
	_.each(slot0_1.tplCaches, function (slot0)
		slot0_1:clearItem(slot0)
	end)

	slot0_1.tplCaches = {}

	slot0_1:UnOverlayPanel(slot0_1._tf)
end

return slot0_0
