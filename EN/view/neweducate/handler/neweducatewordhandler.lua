slot0 = class("NewEducateWordHandler")

slot0.Ctor = function(slot0, slot1)
	pg.DelegateInfo.New(slot0)

	slot0._go = slot1
	slot0._tf = slot1.transform
	slot0._anim = slot0._tf:GetComponent(typeof(Animation))
	slot0.content = slot0._tf:Find("content")
	slot0.image = slot0.content:Find("Image")
	slot0.nameTF = slot0.content:Find("name_bg")
	slot0.nameText = slot0.nameTF:Find("name")
	slot0.next = slot0.content:Find("next")
	slot0.text = slot0.content:Find("Text")
	slot0.text2 = slot0.content:Find("Text2")
	slot0.resultTF = slot0.content:Find("result")
	slot0.resultTpl = slot0.content:Find("tpl")
	slot0.nextClickTF = slot0._tf:Find("click")
	slot0.speed = NewEducateConst.TYPEWRITE_SPEED
end

slot0.Play = function(slot0_1, slot1, slot2_1, slot3, slot4, slot5)
	local slot6, slot8, slot9, slot11_1
	slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED
	slot6 = pg.child2_word[slot1]

	assert(slot6, "child2_word not exist id: " .. slot1)
	slot0_1:CheckName()
	setActive(slot0_1._go, true)

	if not isActive(slot0_1._go) and slot0_1._anim then
		slot0_1._anim:Play()
	end

	slot0_1.needClick = slot5

	setActive(slot0_1.next, slot4)

	slot0_1.drops = slot3 or {}
	slot8 = slot6.char_type ~= NewEducateConst.WORD_TYPE.CHILD or slot6.char_type == NewEducateConst.WORD_TYPE.HIDE_IMAGE

	setActive(slot0_1.text, not slot8)
	setActive(slot0_1.text2, slot8)
	setActive(slot0_1.image, not slot8)

	if not slot8 then
		setImageSprite(slot0_1.image, LoadSprite("storyicon/" .. getProxy(NewEducateProxy):GetCurChar():GetPaintingName()), true)
	end

	slot9 = slot8 and slot0_1.text2
	slot9 = slot9 or slot0_1.text

	setText(slot9, string.gsub(slot6.word, "$1", slot0_1.callName))
	setActive(slot0_1.nameTF, slot6.char_type ~= NewEducateConst.WORD_TYPE.ASIDE)

	if slot6.char_type ~= NewEducateConst.WORD_TYPE.ASIDE then
		slot11_1 = ""

		if slot6.char_type == NewEducateConst.WORD_TYPE.CHILD or slot6.char_type == NewEducateConst.WORD_TYPE.HIDE_IMAGE then
			slot11_1 = slot0_1.name
		elseif slot6.char_type == NewEducateConst.WORD_TYPE.PLAYER then
			slot11_1 = slot0_1.playerName
		end

		setText(slot0_1.nameText, slot11_1)
	end

	slot11_1 = GetComponent(slot9, typeof(Typewriter))

	slot11_1.endFunc = function()
		local slot0
		setActive(slot0_1.resultTF, true)

		slot0 = {}

		for slot4_2 = 1, #slot0_1.drops do
			table.insert(slot0, function (slot0_3)
				local slot1, slot2
				slot1 = slot0_1.drops[slot4_2]
				slot2 = slot4_2 < slot0_1.resultTF.childCount and slot0_1.resultTF:GetChild(slot4_2 - 1)
				slot2 = slot2 or cloneTplTo(slot0_1.resultTpl, slot0_1.resultTF)

				if slot1.type == NewEducateConst.DROP_TYPE.BUFF then
					setActive(slot2:Find("icon"), false)
					setText(slot2:Find("name"), pg.child2_benefit_list[slot1.id].name)
					setText(slot2:Find("value"), "")
				else
					setActive(slot2:Find("icon"), true)
					NewEducateHelper.UpdateVectorItem(slot2, slot1)
				end

				setActive(slot2, true)
				slot2:GetComponent(typeof(Animation)):Play("anim_educate_attr_in")
				onDelayTick(function ()
					slot0_3()
				end, 0.033)
			end)
		end

		seriesAsync(slot0, function ()
			if not slot0_1.needClick then
				onDelayTick(function ()
					setActive(slot0_1.resultTF, false)
					eachChild(slot0_1.resultTF, function (slot0)
						setActive(slot0, false)
					end)
					existCall(slot2_1)
				end, 1)
			else
				onButton(slot0_1, slot0_1.nextClickTF, function ()
					removeOnButton(slot0_1.nextClickTF)
					existCall(slot2_1)
				end, SFX_PANEL)
			end
		end)
	end

	slot11_1:setSpeed(slot0_1.speed)
	slot11_1:Play()

	if slot0_1.speed ~= NewEducateConst.TYPEWRITE_SPEED_UP then
		onButton(slot0_1, slot0_1.nextClickTF, function ()
			removeOnButton(slot0_1.nextClickTF)

			slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED_UP

			slot11_1:setSpeed(slot0_1.speed)
		end)
	end
end

slot0.PlayWordIds = function(slot0_1, slot1_1, slot2_1)
	local slot4, slot6, slot5_1
	slot0_1:CheckName()
	setActive(slot0_1._go, true)

	if not isActive(slot0_1._go) and slot0_1._anim then
		slot0_1._anim:Play()
	end

	slot0_1.needClick = true

	setActive(slot0_1.next, false)

	slot4 = true

	setActive(slot0_1.text, not slot4)
	setActive(slot0_1.text2, slot4)
	setActive(slot0_1.image, not slot4)
	setActive(slot0_1.nameTF, false)
	setActive(slot0_1.resultTF, false)

	slot5_1 = slot4 and slot0_1.text2 or slot0_1.text
	slot6 = {}

	for slot10_1, slot11_1 in ipairs(slot1_1) do
		table.insert(slot6, function (slot0_2)
			local slot2_2
			slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED

			setText(slot5_1, string.gsub(pg.child2_word[slot11_1].word, "$1", slot0_1.callName))
			setActive(slot0_1.next, slot10_1 ~= #slot1_1)

			slot2_2 = GetComponent(slot5_1, typeof(Typewriter))

			slot2_2.endFunc = function()
				if not slot0_1.needClick then
					onDelayTick(function ()
						slot0_2()
					end, 1)
				else
					onButton(slot0_1, slot0_1.nextClickTF, function ()
						removeOnButton(slot0_1.nextClickTF)
						slot0_2()
					end, SFX_PANEL)
				end
			end

			slot2_2:setSpeed(slot0_1.speed)
			slot2_2:Play()

			if slot0_1.speed ~= NewEducateConst.TYPEWRITE_SPEED_UP then
				onButton(slot0_1, slot0_1.nextClickTF, function ()
					removeOnButton(slot0_1.nextClickTF)

					slot0_1.speed = NewEducateConst.TYPEWRITE_SPEED_UP

					slot2_2:setSpeed(slot0_1.speed)
				end)
			end
		end)
	end

	seriesAsync(slot6, function ()
		existCall(slot2_1)
	end)
end

slot0.CheckName = function(slot0)
	if not slot0.callName then
		slot0.callName = getProxy(NewEducateProxy):GetCurChar():GetCallName()
	end

	if not slot0.name then
		slot0.name = getProxy(NewEducateProxy):GetCurChar():GetName()
	end

	if not slot0.playerName then
		slot0.playerName = getProxy(PlayerProxy):getRawData():GetName()
	end
end

slot0.Reset = function(slot0)
	setActive(slot0._go, false)
	removeOnButton(slot0.nextClickTF)

	slot0.speed = NewEducateConst.TYPEWRITE_SPEED
end

slot0.UpdateCallName = function(slot0)
	slot0.callName = getProxy(NewEducateProxy):GetCurChar():GetCallName()
end

slot0.Destroy = function(slot0)
	pg.DelegateInfo.Dispose(slot0)
end

return slot0
